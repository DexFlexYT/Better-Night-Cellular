// ============================================================================
//  DISTANT TERRAIN
// ============================================================================
// World-space heightfield, ray marched until the first hit. Step length grows with distance and with the
// clearance under the ray, and the same noise evaluation gives the surface normal for lighting.

// hashes four lattice corners at once
vec4 hashCorners(vec2 i) {
    i = mod(i, 289.0);

    vec4 x = i.x + vec4(0.0, 1.0, 0.0, 1.0);
    vec4 y = i.y + vec4(0.0, 0.0, 1.0, 1.0);

    vec4 p = mod((x * 34.0 + 1.0) * x, 289.0) + y;
    p = mod((p * 34.0 + 1.0) * p, 289.0);

    return p * (1.0 / 288.0);
}


// value noise + analytic gradient: x = value (0..1), yz = d/dp
vec3 noiseD(vec2 p) {
    vec2 f  = fract(p);
    vec4 h  = hashCorners(floor(p));
    vec2 u  = f * f * (3.0 - 2.0 * f);
    vec2 du = 6.0 * f * (1.0 - f);

    float k1 = h.y - h.x;
    float k2 = h.z - h.x;
    float k3 = h.x - h.y - h.z + h.w;

    return vec3(h.x + k1 * u.x + k2 * u.y + k3 * u.x * u.y,
                du * vec2(k1 + k3 * u.y, k2 + k3 * u.x));
}


// returns x = world height, yz = slope (dh/dx, dh/dz).
// If the ray (at height rayY) is certainly above the land, skips the detail and returns an upper bound.
vec3 terrainHeight(vec2 xz, float t, float rayY) {
    float rise = smoothstep(TERRAIN_NEAR * 0.6, TERRAIN_RISE, t);
    float amp  = TERRAIN_AMP * rise;
    vec2  p    = xz / TERRAIN_SCALE;

    // octave 1: ridged, gives sharp crests and broad valleys
    vec3  n  = noiseD(p);
    float c  = 2.0 * n.x - 1.0;
    float r  = 1.0 - sqrt(c * c + 0.01);             // rounded abs()
    vec2  dr = -2.0 * c / sqrt(c * c + 0.01) * n.yz;
    float h  = 0.62 * r * r;
    vec2  d  = 1.24 * r * dr;

    // the remaining octaves can add at most 0.38
    float bound = TERRAIN_GROUND_Y + (h + 0.38) * amp;
    if (rayY > bound) return vec3(bound, 0.0, 0.0);

    // finer octaves: rotated, damped on steep ground, faded before they get too small for the step size
    mat2  m = mat2(1.76, 1.32, -1.32, 1.76);         // scale 2.2 + rotation
    mat2  J = m;
    vec2  q = m * p + 7.3;
    float a = 0.24;
    float cell    = TERRAIN_SCALE / 2.2;
    float spacing = t * TERRAIN_STEP;

    for (int i = 0; i < 3; i++) {
        float w = smoothstep(1.5, 3.0, cell / spacing);     // samples per noise cell

        if (w <= 0.0) {
            // add the average of what is left (relative to this octave) and stop
            h += a * (i == 0 ? 0.55 : i == 1 ? 0.41 : 0.29);
            break;
        }

        n = noiseD(q);

        if (i == 0) {                                       // second octave is ridged too: spurs and gullies
            float c2 = 2.0 * n.x - 1.0;
            float s2 = sqrt(c2 * c2 + 0.01);
            n = vec3((1.0 - s2) * (1.0 - s2), -4.0 * (1.0 - s2) * c2 / s2 * n.yz);
        }

        float damp = 1.0 / (1.0 + TERRAIN_EROSION * dot(d, d));
        h += a * mix(i == 0 ? 0.31 : 0.4, n.x * damp, w);
        d += a * w * damp * (n.yz * J);                     // n.yz * J == transpose(J) * n.yz

        q = m * q + 3.1;
        J = m * J;
        a *= 0.42;
        cell /= 2.2;
    }

    return vec3(TERRAIN_GROUND_Y + h * amp, d * (amp / TERRAIN_SCALE));
}


// x = hit distance (-1 = miss), yzw = (height, dh/dx, dh/dz) at the hit
vec4 marchTerrain(vec3 cam, vec2 dir, float slope) {
    float top = TERRAIN_GROUND_Y + TERRAIN_AMP;
    float t0  = TERRAIN_NEAR * 0.6;                 // land is still flat here
    float t1  = TERRAIN_FAR;

    if (cam.y > top) {
        if (slope >= 0.0) return vec4(-1.0);
        t0 = max(t0, (top - cam.y) / slope);        // jump straight to the top of the mountains
    } else if (slope > 0.0) {
        t1 = min(t1, (top - cam.y) / slope);        // ray leaves the mountains here
    }

    float t = t0, prevT = t0, prevGap = 0.0;
    float oldT = t0, oldGap = 0.0;                  // two samples back

    for (int i = 0; i < TERRAIN_MAXSTEPS; i++) {
        if (t > t1) break;

        float rayY = cam.y + slope * t;
        vec3  s    = terrainHeight(cam.xz + dir * t, t, rayY);
        float gap  = rayY - s.x;

        if (gap < 0.0) {
            if (i == 0) return vec4(t, s);

            // one secant refinement removes the stair-stepping / swimming
            float tm = mix(prevT, t, prevGap / (prevGap - gap));
            float ym = cam.y + slope * tm;
            vec3  sm = terrainHeight(cam.xz + dir * tm, tm, -1e5);
            float gm = ym - sm.x;
            float th = gm < 0.0 ? mix(prevT, tm, prevGap / (prevGap - gm))
                                : mix(tm, t, gm / (gm - gap));
            return vec4(th, sm);
        }

        // the ray nearly touched a crest between samples: fit a parabola and probe its lowest point
        if (i > 1 && prevGap < oldGap && prevGap < gap && prevGap < prevT * 0.012) {
            float d0 = (prevGap - oldGap) / (prevT - oldT);
            float d1 = (gap - prevGap) / (t - prevT);
            float k  = (d1 - d0) / (t - oldT);
            float tv = clamp(0.5 * (oldT + prevT - d0 / k), oldT, t);
            vec3  sv = terrainHeight(cam.xz + dir * tv, tv, -1e5);
            if (cam.y + slope * tv < sv.x) return vec4(tv, sv);
        }

        oldT    = prevT;
        oldGap  = prevGap;
        prevT   = t;
        prevGap = gap;

        t += max(t * TERRAIN_STEP, gap * TERRAIN_CLEAR / (1.0 + max(-slope, 0.0)));
    }

    return vec4(-1.0);
}


// rgb = terrain colour, a = 1 if this pixel is terrain
vec4 terrain(vec3 viewDir, float azimuth, float nightMask) {
    float slope = viewDir.y * inversesqrt(max(1.0 - viewDir.y * viewDir.y, 1e-8));   // tan(elevation)

    float climb = (playerPos.y - TERRAIN_REF_Y) * TERRAIN_PARALLAX_Y;
    if (climb > 0.0) climb = TERRAIN_CLIMB_MAX * (1.0 - exp(-climb / TERRAIN_CLIMB_MAX));

    vec3 cam = vec3(playerPos.x * TERRAIN_PARALLAX,
                    TERRAIN_REF_Y + climb,
                    playerPos.z * TERRAIN_PARALLAX);

    // above the tallest possible peak: nothing to do
    if (slope > max(TERRAIN_GROUND_Y + TERRAIN_AMP - cam.y, 0.0) / (TERRAIN_NEAR * 0.6)) return vec4(0.0);

    float az = TERRAIN_BLOCKS > 0.0
             ? floor(azimuth / 6.2831853 * TERRAIN_BLOCKS) / TERRAIN_BLOCKS * 6.2831853
             : azimuth;
    vec4 hit = marchTerrain(cam, vec2(cos(az), sin(az)), slope);

    if (hit.x < 0.0) {
        // far below the horizon there is always land, even past TERRAIN_FAR
        vec3 farColor = mix(FogColor.rgb, ColorModulator.rgb, TERRAIN_HAZE_MAX);
        return slope < (TERRAIN_GROUND_Y - cam.y) / TERRAIN_FAR ? vec4(farColor, 1.0) : vec4(0.0);
    }

    vec3  normal = normalize(vec3(-hit.z, 1.0, -hit.w));
    float light  = smoothstep(-0.15, 0.85, dot(normal, normalize(TERRAIN_LIGHT_DIR)));
    vec3  col    = FogColor.rgb * mix(TERRAIN_SHADE, TERRAIN_LIT, light)
                 + TERRAIN_MOONLIGHT * light * light * nightMask;

    float haze = 1.0 - exp(-max(hit.x - TERRAIN_NEAR, 0.0) * TERRAIN_HAZE);
    float low  = 1.0 - clamp((hit.y - TERRAIN_GROUND_Y) / (TERRAIN_AMP * 0.45), 0.0, 1.0);
    haze += (1.0 - haze) * TERRAIN_MIST * low * low;

    col = mix(col, ColorModulator.rgb, min(haze, TERRAIN_HAZE_MAX));
    return vec4(col, 1.0);
}
