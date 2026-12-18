// ============================================================================
//  SHOOTING STARS
// ============================================================================
// Every streak is drawn in screen space on its own pixel grid: anchored on the head and rotated so one axis runs
// along the tail. The tail is a straight row of art pixels, so posterizing its alpha can't break it into stair-steps.
// The head is the same four-point shape the stars use, with its arms lined up to the direction of travel.
// Needs stars.glsl included first.

// The settings for the streaks (how often, how fast, tail length, colors...) are in config.glsl.
#include <better_night:config.glsl>

// ---------- internals ----------
const float SS_PROBE = 0.05;                        // how far behind the head to look to find the tail's screen direction
const float SS_FLARE_NOISE = 1.5;                   // the flare is multiplied by up to this much by the noise (see 0.5 + noise below)
const float SS_REACH = max(SS_HEAD_MAX * 3.0 + 0.01, SS_TAIL_FLARE * SS_FLARE_NOISE / SS_CELL);    // cheap cull: how far from its path a pixel can still be touched, in cell units (must cover the flare)


// where a direction lands on screen (pixels from the center). false if it's near or behind the camera plane
bool projectDir(vec3 dir, out vec2 p) {
    vec4 clip = ProjMat * ModelViewMat * vec4(dir * 512.0, 1.0);
    p = clip.xy / clip.w * ScreenSize * 0.5;
    return clip.w > 50.0;
}


// like posterize() in stars.glsl, but with its own number of steps so the head and tail can differ
float posterizeN(float a, float levels) {
    return (STAR_PIXEL_ART && levels > 0.0) ? floor(a * levels + 0.5) / levels : a;
}


// puts a screen pixel on one streak's private pixel grid: anchored on the head, x runs back along the tail, y across.
// returns the center of the art pixel it falls in
vec2 streakPixel(vec2 pixelPos, vec2 headPos, vec2 tailDir, float cell) {
    vec2 across = vec2(-tailDir.y, tailDir.x);

    if (!STAR_PIXEL_ART) {
        vec2 o = pixelPos - headPos;
        return vec2(dot(o, tailDir), dot(o, across));
    }

    // pin the head so art pixel edges land on screen pixel edges (same trick as the stars)
    vec2 halfSize = ScreenSize * 0.5;
    vec2 anchor   = floor(headPos + halfSize - 0.5 * cell + 0.5) + 0.5 * cell - halfSize;

    vec2 o = pixelPos - anchor;
    vec2 q = vec2(dot(o, tailDir), dot(o, across));
    return floor(q / cell + 0.5) * cell;
}


vec3 shootingStars(vec3 d, vec2 pixelPos) {
    float T      = GameTime * SS_SPEED;
    float ppr    = pixelsPerRadian();
    float tailMaxPx = SS_TAIL_RAD * ppr;

    // 1. find the cell: rows of constant elevation, fewer cells per row toward the zenith so cells stay ~equal size
    float el   = asin(clamp(d.y, -1.0, 1.0));
    float row  = floor(el / SS_CELL);
    float elC  = (row + 0.5) * SS_CELL;
    float cnt  = max(1.0, floor(6.2831853 * cos(elC) / SS_CELL + 0.5));
    float az   = atan(d.z, d.x) + 3.14159265;                    // 0..2pi
    float col  = min(floor(az / 6.2831853 * cnt), cnt - 1.0);
    float azC  = (col + 0.5) / cnt * 6.2831853 - 3.14159265;
    ivec3 cell = ivec3(int(col), int(row), 0);

    // 2. flat (gnomonic) coords around the cell center: great circles are exact straight lines here
    vec3 c     = vec3(cos(elC) * cos(azC), sin(elC), cos(elC) * sin(azC));
    vec3 east  = vec3(-sin(azC), 0.0, cos(azC));
    vec3 north = cross(east, c);
    vec2 g     = vec2(dot(d, east), dot(d, north)) / (dot(d, c) * SS_CELL);

    // 3. soft window so streaks never run into a cell edge
    float win = 1.0 - smoothstep(0.22, 0.40, length(g));
    if (win <= 0.0) return vec3(0.0);

    // 4. slots: each is an independent timer; everything about a streak is re-rolled every time it fires
    float id0 = cellRand(cell, 5).x;
    vec3  acc = vec3(0.0);

    for (int i = 0; i < SS_SLOTS; i++) {
        float id     = fract(id0 + float(i) * 0.61803399);
        float period = SS_MIN_PERIOD + id * SS_PERIOD_RANGE;
        float phase  = T / period + id * 10.0;
        float local  = fract(phase);
        if (local > SS_LIFE) continue;

        ivec3 sid = ivec3(cell.xy, i + 1);
        int   cyc = int(floor(phase));
        vec3  r1  = cellRand(sid, cyc * 2);          // x = fires, y = heading, z = sideways offset
        if (r1.x < 1.0 - SS_CHANCE) continue;
        vec3  r2  = cellRand(sid, cyc * 2 + 1);      // x = hue, y = size, z = how coarse its pixels are

        // path in the flat plane: heading (never upward) and sideways offset
        float ang = r1.y * 6.2831853;
        float ca = cos(ang), sa = sin(ang);
        if (sa * north.y > 0.0) { ca = -ca; sa = -sa; }
        vec2  tv  = vec2(ca, sa);                    // along travel
        vec2  pv  = vec2(-sa, ca);                   // across
        float off = (r1.z - 0.5) * 0.6;

        float prog = local / SS_LIFE;
        float hx   = mix(-0.5, 0.5, prog);           // head crosses the whole cell

        // cheap cull before any projection: pixels nowhere near this path, or well ahead of the head
        vec2 gr = vec2(dot(g, tv), dot(g, pv));
        if (abs(gr.y - off) > SS_REACH || hx - gr.x < -SS_REACH) continue;

        // head and a probe point just behind it, on screen. A great circle is a straight line on screen,
        // so these two points give the tail's exact direction for every pixel of this streak
        vec2 gH = tv * hx + pv * off;
        vec2 gP = gH - tv * SS_PROBE;
        vec3 headDir  = normalize(c + SS_CELL * (gH.x * east + gH.y * north));
        vec3 probeDir = normalize(c + SS_CELL * (gP.x * east + gP.y * north));

        vec2 hp, pp;
        if (!projectDir(headDir, hp) || !projectDir(probeDir, pp)) continue;

        vec2  tailDir = normalize(pp - hp);
        float armPx   = max(mix(SS_HEAD_MIN, SS_HEAD_MAX, r2.y) * ppr, 3.0);

        // the tail starts at length 0 and keeps stretching until the streak is gone, so it is still growing while it fades out
        float tailPx = max(tailMaxPx * pow(prog, SS_TAIL_GROW_POW), 0.001);

        vec2 o = pixelPos - hp;
        float reachPx = tailPx + armPx + SS_TAIL_FLARE * SS_FLARE_NOISE * ppr;   // the plume sticks out sideways past the tail's length
        if (dot(o, o) > reachPx * reachPx) continue;

        // this streak's own pixel grid
        float cellPx = artCell(armPx, r2.z);
        vec2  q      = streakPixel(pixelPos, hp, tailDir, cellPx);
        vec2  a      = abs(q);

        // head: the same four-point shape as the stars, arms along and across the direction of travel
        float head = posterizeN(1.0 - smoothstep(0.35, 1.0, sqrt(a.x / armPx) + sqrt(a.y / armPx)), SS_HEAD_LEVELS);

        // tail: a row of art pixels running straight back from the head, stepping down in brightness
        float along = pow(clamp(1.0 - q.x / tailPx, 0.0, 1.0), SS_TAIL_FALLOFF) * step(0.0, q.x);
        // spread is 0 at the head and eases up to full over the first SS_TAIL_TAPER of the (current) tail length
        float taper  = smoothstep(0.0, max(SS_TAIL_TAPER, 1e-4), q.x / tailPx);
        // noise pinned to the sky, not the screen or the star: gr is this pixel's position in the flat sky plane, lined up with
        // the streak's path (x along, y across), in radians. It doesn't depend on the head or on zoom, so the gas stays where
        // the star left it and keeps its angular size. Snapped to a fixed angular grid for the pixelated look, and offset per
        // streak so no two plumes look alike
        vec2  skyPx  = floor(gr * SS_TAIL_NOISE_RES + 0.5) / SS_TAIL_NOISE_RES;
        float n      = valueNoise(skyPx * SS_TAIL_NOISE_FREQ + r2.xy * 100.0);
        // flare: the plume radius grows toward the tail's end (0 at the head, SS_TAIL_FLARE at the tip), ragged by the noise.
        // Measured in radians so it looks the same at any zoom, then converted to art pixels (rows works in art pixels)
        float along01 = clamp(q.x / tailPx, 0.0, 1.0);
        float flare   = SS_TAIL_FLARE * ppr * pow(along01, SS_TAIL_FLARE_POW) * (0.5 + n) / cellPx;
        float spread  = SS_TAIL_SPREAD * (n+0.2) * 8.0 * taper + flare;
        float rows    = 1.0 - smoothstep(0.5, 0.5 + spread + 1e-4, a.y / cellPx);   // 1e-4: smoothstep needs edge1 > edge0
        // the number of brightness steps grows with the tail (steps stay about the same size on screen instead of
        // spreading apart). Fractional on purpose so the steps slide smoothly instead of popping; clamped so the
        // brightest step never goes past 1
        float levels = SS_TAIL_LEVELS > 0.0 ? max(SS_TAIL_LEVELS_MIN, SS_TAIL_LEVELS * tailPx / tailMaxPx) : 0.0;
        float tail   = min(posterizeN(along * rows, levels), 1.0);

        vec3 tint = 0.5 + 0.5 * cos(6.2831853 * (r2.x + vec3(0.0, 0.33, 0.67)));
        tint = mix(vec3(1.0), tint, SS_COLOR_AMOUNT);

        float fade = sin(prog * 3.14159265);
        acc += max(shade(tint, tail) * SS_TAIL_GAIN, shade(tint, head) * SS_HEAD_GAIN) * fade;
    }

    return acc * win;
}