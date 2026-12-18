// ============================================================================
//  AURORA
// ============================================================================

// The settings for the aurora (speed, brightness, shape, height...) are in config.glsl.
#include <better_night:config.glsl>


// returns the aurora color, auroraMask = how strong the aurora is at this pixel
vec3 aurora(vec3 viewDir, float azimuth, out float auroraMask) {

    // ---------- aurora: shape ----------
    float t = GameTime * AURORA_SPEED;

    vec2 auroraUV = vec2(azimuth, viewDir.y) * (AURORA_COLS / 6.2831853);
    if (AURORA_PIX > 0.0) auroraUV = floor(auroraUV * AURORA_PIX) / AURORA_PIX;

    float wobble  = valueNoiseTile(vec2(auroraUV.x * (AURORA_WOBBLE_COLS / AURORA_COLS) * 3.0, 0.5), AURORA_WOBBLE_COLS);
    float auroraY = AURORA_Y + (wobble - 0.5) * 2.0 * AURORA_WOBBLE_AMP;

    float auroraDist = viewDir.y - auroraY;
    if (AURORA_PIX > 0.0) auroraDist = floor(auroraDist * (AURORA_PIX * 4.0)) / (AURORA_PIX * 4.0);
    auroraMask = exp(-auroraDist * auroraDist * AURORA_SHARPNESS);
    if (auroraMask < 0.001) return vec3(0.0);


    // ---------- aurora: texture ----------
    // domain warp (each term repeats around the circle, so the seam stays closed)
    vec2 warp = vec2(valueNoiseTile(auroraUV * 2.0 + vec2(-t * 2.0, 0.0), AURORA_COLS * 2.0),
                     valueNoiseTile(auroraUV * 2.0 + vec2( t * 2.0, 5.0), AURORA_COLS * 2.0)) - 0.5;
    auroraUV += warp * AURORA_WARP;

    float auroraTex = valueNoiseTile(auroraUV       + vec2(t * 2.0,       0.0), AURORA_COLS)       / 2.0
                    + valueNoiseTile(auroraUV * 3.0 + vec2(t * 2.0 / 1.3, 7.0), AURORA_COLS * 3.0) / 2.0
                    + valueNoiseTile(auroraUV * 9.0 + vec2(t * 2.0 * 2.0, 3.0), AURORA_COLS * 9.0) / 9.0;

    auroraMask *= pow(auroraTex, 2.0);


    // ---------- aurora: color (shifts as you travel) ----------
    vec2 colorPos = playerPos.xz / 1024.0;

    vec3 auroraCol1 = vec3(valueNoise(colorPos),
                           valueNoise(colorPos + 3552.0),
                           valueNoise(colorPos - 2851.0));

    vec3 auroraCol2 = vec3(valueNoise(colorPos + 712.0),
                           valueNoise(colorPos - 3552.0),
                           valueNoise(colorPos + 2851.0));

    return mix(auroraCol1, auroraCol2, auroraTex) * auroraMask * AURORA_BRIGHTNESS;
}