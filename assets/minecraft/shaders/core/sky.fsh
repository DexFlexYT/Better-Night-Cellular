// Better Night


#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:globals.glsl>

layout(location = 0) in vec4 position;
layout(location = 1) in vec3 playerPos;

layout(location = 0) out vec4 fragColor;

#include <better_night:config.glsl>

#include <minecraft:yuzu/noise.glsl>
#include <minecraft:yuzu/terrain.glsl>
#include <minecraft:yuzu/aurora.glsl>
#include <minecraft:yuzu/stars.glsl>
#include <minecraft:yuzu/shooting_stars.glsl>



// ============================================================================
//  SKY GEOMETRY
// ============================================================================

const float DISC_HEIGHT  = 16.0;    // vanilla sky disc height
const float DISC_RADIUS  = 512.0;   // vanilla sky disc rim radius
// (HORIZON_HAZE and the ATMOS_FADE_* settings are in config.glsl)



// ============================================================================
//  MAIN
// ============================================================================

void main() {

    // ---------- view direction ----------
    vec3  viewDir = normalize(position.xyz);
    float polar   = acos(clamp(viewDir.y, -1.0, 1.0)) / 3.14159265;
    float azimuth = atan(viewDir.z, viewDir.x);

    float luma      = dot(ColorModulator.rgb, vec3(0.299, 0.587, 0.114));
    float nightMask = 1.0 - smoothstep(0.02, 0.10, luma);


    // ---------- horizon haze ----------
    // Vanilla fog/haze used the vertex distances of the flat disc (y = 16, radius 512). The mesh is a dome now,
    // so rebuild those distances from the view ray instead: same numbers on the old disc, clamped to the rim (512)
    // at and below the horizon. The haze stays glued to the real horizon and never moves with the camera.
    float yc = max(viewDir.y, 0.0);
    float sphericalDist   = min(DISC_HEIGHT / max(yc, 1e-4), DISC_RADIUS);
    float cylindricalDist = max(sphericalDist * sqrt(1.0 - yc * yc), DISC_HEIGHT);

    // scale the haze distances: 0 distance = no fog from apply_fog, no star/aurora fade, no final fog mix
    sphericalDist   *= HORIZON_HAZE;
    cylindricalDist *= HORIZON_HAZE;

    float hazeMix = pow(clamp(cylindricalDist / 512.0, 0.0, 1.0), 1.3) * 0.5;


    // measured before the terrain early return, so it stays valid along mountain edges
    float pixel = length(fwidth(viewDir));


    // ---------- terrain first: pixels it covers skip all the sky work ----------
    vec4 land = TERRAIN_ENABLED ? terrain(viewDir, azimuth, nightMask) : vec4(0.0);
    if (land.a >= 1.0) {
        fragColor = mix(vec4(land.rgb, ColorModulator.a), FogColor, hazeMix);
        return;
    }


    // ---------- backdrop ----------
    fragColor = apply_fog(ColorModulator, sphericalDist, cylindricalDist, 0.0, FogSkyEnd, FogSkyEnd, FogSkyEnd, FogColor);

    float atmos = pow(1.0 - smoothstep(ATMOS_FADE_START, ATMOS_FADE_END, viewDir.y), ATMOS_FADE_CURVE);
    fragColor.rgb *= mix(1.0, atmos, nightMask);

    if (nightMask < 0.001) {
        fragColor.a += 1.0;                       // the streak line below always added this, keep it identical
        fragColor = mix(fragColor, FogColor, hazeMix);
        return;
    }
    
    // ---------- aurora and stars ----------
    float auroraMask;
    vec3  auroraCol = aurora(viewDir, azimuth, auroraMask);
    vec3  stars     = starField(viewDir, pixel);


    // ---------- combine ----------
    float fogMask = 1.0 - pow(clamp(cylindricalDist / 320.0, 0.0, 1.0), 1.3);

    vec3 sky = auroraCol * mix(1.0, fogMask, AURORA_HAZE)
             + stars * 0.5 * fogMask;          // halved to cancel the * 2.0 below, so colors don't wash out
    fragColor += vec4(sky * nightMask, 0.0) * 2.0;


    // ---------- shooting stars (straight lines, pixelated on the star grid) ----------
    vec3 streaks = shootingStars(viewDir, screenPos(viewDir));
    fragColor += vec4(streaks * nightMask * fogMask, 1.0);


    fragColor = mix(fragColor, FogColor, hazeMix);
}
