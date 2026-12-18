// ============================================================================
//  NOISE
// ============================================================================

// integer hash, gives the same result on every GPU
float hash1(vec2 p) {
    // snap to 1/16 so tiny float rounding differences don't change the input
    uvec2 q = uvec2(ivec2(floor(p * 16.0 + 0.5)));
    q *= uvec2(1597334673u, 3812015801u);

    uint n = (q.x ^ q.y) * 1597334673u;
    return float(n >> 8u) * (1.0 / 16777216.0);
}


// single-octave bilinear value noise
float valueNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);

    float a = hash1(i);
    float b = hash1(i + vec2(1.0, 0.0));
    float c = hash1(i + vec2(0.0, 1.0));
    float d = hash1(i + vec2(1.0, 1.0));

    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}


// value noise that repeats every `period` cells along x (period must be a whole number)
float valueNoiseTile(vec2 p, float period) {
    vec2 i = floor(p);
    vec2 f = fract(p);

    float x0 = mod(i.x, period);
    float x1 = mod(i.x + 1.0, period);

    float a = hash1(vec2(x0, i.y));
    float b = hash1(vec2(x1, i.y));
    float c = hash1(vec2(x0, i.y + 1.0));
    float d = hash1(vec2(x1, i.y + 1.0));

    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}
