#ifndef YUZU_CONFIG_GLSL
#define YUZU_CONFIG_GLSL

// ============================================================================
//  CONFIG
// ============================================================================
// Everything you are likely to want to change lives in this file.
// The values below are the pack's defaults. Reload resources after a change (F3 + T)


// ============================================================================
//  QUICK SETTINGS
// ============================================================================

// ---------- star seed ----------
// Your own night sky. The random stars, the faint dust and shooting stars are all generated from this number,
// so everyone using the same seed sees exactly the same sky, and a different seed gives a completely different one.
const int STAR_SEED = 0; // Signed Integer!

// ---------- toggles ----------
const bool CUSTOM_STARS = true;    // toggles all custom defined elements from custom.glsl
const bool STAR_LABELS  = true;    // toggles the labels shown when you look at stars
const bool TERRAIN_ENABLED = true; // toggles distant terrain that replaces vanilla fog


// ============================================================================
//  STARS
// ============================================================================

// ---------- star name labels ----------
// A custom star with a name shows it next to the star while the crosshair (screen center) is on it.
const float LABEL_HOVER_PX = 6.0;    // crosshair this close to a star counts as looking at it, big stars reach further
const float LABEL_FADE_PX  = 64.0;    // the label fades out over this much extra distance

const float LABEL_MIN_PX   = 16.0;    // the star's arm length on screen must reach this before its name shows
const float LABEL_MIN_FADE = 64.0;     // the label fades in over this many extra pixels of arm length

const int   LABEL_SCALE    = 2;       // screen pixels per font texel (whole number, at PIXEL_REF_HEIGHT; rounds to a whole number on other window sizes)
const float LABEL_GAP_PX   = 6.0;     // space between the star's edge and the text
const vec3  LABEL_COLOR    = vec3(1.0);

// each letter drifts around on its own, in whole font texels so it stays pixel art
const float LABEL_WOBBLE_SPEED  = 500.0;   // Unsigned Integer! How fast letters drift.
const float LABEL_WOBBLE_AMP    = 0.0;     // how far letters drift once the label is fully visible
const float LABEL_SCATTER_AMP   = 16.0;     // how far they're scattered when the label is just barely visible
const float LABEL_WOBBLE_SPREAD = 1.0;     // noise distance between neighbouring letters: higher = neighbours move more independently
const float LABEL_WOBBLE_Y_ROW  = 37.0;   // do not touch unless you know what you're doing
const float LABEL_SHIMMER_AMOUNT   = 1.35;   // letter color brightness multiplier
const float LABEL_SHIMMER_CONTRAST = 1.5;   // stretches the noise

// ---------- screen size ----------
// do not touch unless you know what you're doing
const float PIXEL_REF_HEIGHT = 1080.0;

// ---------- pixel art ----------
const bool  STAR_PIXEL_ART    = true;  // false = no pixelization or quantization, the stars look a little more realistic
const float STAR_ART_ARM_MIN  = 4.0;   // pixels along one arm, counted in the star's OWN pixels: fewest...
const float STAR_ART_ARM_MAX  = 12.0;   // ...and most (random per star). Fewer = chunkier pixels
const float STAR_ART_MIN_PX   = 1.0;   // an art pixel is never smaller than this many screen pixels (raise for chunkier stars overall)
const bool  STAR_ART_WHOLE_PX = true;  // round art pixel size to whole screen pixels (crisp edges when a star isn't rotated)
const float STAR_ART_LEVELS   = 3.0;   // brightness steps per star, hand-shaded look (0 = smooth)
const float DUST_PIXEL_PX = 2.0;   // screen pixels per dust pixel (whole number; 2 = chunkier dust)

// ---------- how small stars behave ----------
const float STAR_MIN_PX   = 0.8;     // smallest radius a star is ever drawn at, in screen pixels
const float TEXTURED_STAR_MIN_CELL = 0.5;   // smallest sprite texel, in pixels at PIXEL_REF_HEIGHT. Below this the star fades instead of shrinking
const float STAR_FADE_POW = 1.5;     // how fast stars below that fade: higher = emptier sky when zoomed out

// ---------- bright stars ----------
const float STAR_CELLS    = 28.0;    // cells per radian: higher = more stars
const float STAR_CHANCE   = 1.0;     // fraction of cells with a star
const float STAR_SIZE_MIN = 0.0005;  // arm length in radians
const float STAR_SIZE_MAX = 0.005;
const float STAR_SIZE_POW = 1.0;     // higher = big stars are rarer

// ---------- faint background stars ----------
const float DUST_CELLS    = 64.0;   // cells per radian: higher = more stars
const float DUST_CHANCE   = 1.0;     // fraction of cells with a star
const float DUST_SIZE_MIN = 0.00001;  // radius in radians
const float DUST_SIZE_MAX = 0.00035;
const float DUST_SIZE_POW = 1.0;     // higher = big ones are rarer

// ---------- constellations ----------  (const is short for constant, not constellation)
const float CONST_CHANCE   = 0.0;     // fraction of sky patches with a constellation (only custom constellations are on by default)
const float CONST_CELLS    = 10.0;     // whole number: higher = smaller constellations, and more of them
const float CONST_STEP_MIN = 0.12;    // distance between linked stars, as a fraction of the patch
const float CONST_STEP_MAX = 0.5;
const float CONST_BRANCH   = 0.25;    // chance a star forks off an earlier one instead of the last one
const float CONST_SIZE_MIN = 0.001;   // arm length in radians
const float CONST_SIZE_MAX = 0.005;
const float LINK_GAIN      = 0.02;    // line brightness (0 = no lines)
const int CONST_MAX_STARS = 6;


const float LINK_MIN_PX      = 1.0;
const float LINK_END_GAP_PX  = 23.0;   // lines stop this far short of the stars at their ends (0 = run right into them)
const float LINK_END_FADE_PX = 24.0;   // ...fading out over this distance



// ============================================================================
//  AURORA
// ============================================================================

// ---------- aurora ----------
const float AURORA_SPEED       = 100.0;
const float AURORA_COLS        = 16.0;   // whole number: base noise cells around the full circle
const float AURORA_PIX         = 32.0;   // whole number: pixels per base cell (0 = no pixelation)
const float AURORA_WARP        = 1.0;    // domain warp strength (0 = off)
const float AURORA_BRIGHTNESS  = 0.2;
const float AURORA_SHARPNESS   = 48.0;   // lower = wider band, higher = thinner
const float AURORA_Y           = 0.4;    // height of the band center (viewDir.y units)
const float AURORA_WOBBLE_AMP  = 0.25;   // max shift of the band center (viewDir.y units)
const float AURORA_WOBBLE_COLS = 6.0;    // whole number: wobble features around the full circle
const float AURORA_HAZE        = 0.0;    // 0 = aurora ignores the horizon haze, 1 = hazed out exactly like the stars

// ============================================================================
//  CLOUDS
// ============================================================================

const float CLOUD_AMP   = 0.25;   // how opaque the clouds are
const float CLOUD_FADE   = 1.0;   // how intense the "Story Mode Clouds" effect is
const float CLOUD_NOISE = 0.5;      // how intense the scrolling noise pattern on the clouds is


// ============================================================================
//  DISTANT TERRAIN
// ============================================================================

const float TERRAIN_BLOCKS   = 1024.0;   // columns around the full circle (0 = smooth)
const float TERRAIN_PARALLAX = 1.0;      // horizontal parallax (1 = real scale)

// altitude: the terrain camera follows you at first, then levels off, so mountains never flatten out
const float TERRAIN_PARALLAX_Y = 2.0;    // vertical parallax near TERRAIN_REF_Y
const float TERRAIN_REF_Y      = 128.0;
const float TERRAIN_CLIMB_MAX  = 70.0;   // the terrain camera never rises more than this above REF_Y

// shape
const float TERRAIN_GROUND_Y = -64.0;    // lowest valley floor
const float TERRAIN_AMP      = 128.0;    // tallest possible peak above that
const float TERRAIN_SCALE    = 240.0;    // size in blocks of one mountain
const float TERRAIN_EROSION  = 0.0;      // higher = smoother slopes, detail gathers on ridges and flats

// marching (quality / cost)
const float TERRAIN_NEAR     = 1024.0;
const float TERRAIN_RISE     = 640.0;    // land reaches full height at this distance (avoids a wall up close)
const float TERRAIN_FAR      = 3000.0;
const float TERRAIN_STEP     = 0.022;    // smallest step as a fraction of distance. Lower = steadier, slower
const float TERRAIN_CLEAR    = 0.2;      // how boldly to skip empty space. Higher = faster, may clip thin peaks
const int   TERRAIN_MAXSTEPS = 64;       // safety cap, only skimming rays get close

// look
const vec3  TERRAIN_LIGHT_DIR = vec3(0.7, 1.0, 0.35);   // moon / key light direction
const float TERRAIN_SHADE     = 1.0;                   // brightness of slopes facing away
const float TERRAIN_LIT       = 1.0;                   // brightness of slopes facing the light
const vec3  TERRAIN_MOONLIGHT = vec3(0.0);             // extra glow on lit slopes at night
const float TERRAIN_HAZE      = 0.001;                 // distance haze density
const float TERRAIN_HAZE_MAX  = 1.0;
const float TERRAIN_MIST      = 0.9;                   // mist pooling in valleys (0 = off)


// ============================================================================
//  HORIZON AND SKY BRIGHTNESS
// ============================================================================

const float HORIZON_HAZE = 0.0;     // 0 = no horizon fog at all, 1 = vanilla-style haze

const float ATMOS_FADE_START = 0.3;    // viewDir.y where the fade begins (0 = horizon)
const float ATMOS_FADE_END   = 0.95;   // viewDir.y where the backdrop is fully black (0.95 is about 72° up)
const float ATMOS_FADE_CURVE = 1.0;    // above 1 = keeps its color longer near the horizon, then drops faster


// ============================================================================
//  SHOOTING STARS
// ============================================================================

// ---------- timing ----------
const float SS_SPEED        = 2000.0;
const float SS_CHANCE       = 0.01;
const float SS_MIN_PERIOD   = 5.0;
const float SS_PERIOD_RANGE = 3.0;
const float SS_LIFE         = 0.5;    // fraction of the period the streak is visible (lower = faster)
const int   SS_SLOTS        = 12;      // streak slots per cell
const float SS_CELL         = 5.0;     // cell size in radians. A streak lives inside one cell: bigger = longer paths, fewer cells

// ---------- look ----------
const float SS_COLOR_AMOUNT = 1.0;    // 0 = all white, 1 = fully saturated random hues
const float SS_HEAD_MIN     = 0.015;   // head arm length in radians (random per streak, like the stars)
const float SS_HEAD_MAX     = 0.03;
const float SS_HEAD_GAIN    = 1.0;
const float SS_TAIL_GAIN    = 1.0;
const float SS_TAIL_RAD     = 3.2;     // FULL tail length in radians (reached at the very end of the streak's life); drawn at this length on screen wherever the streak is
const float SS_TAIL_FALLOFF = 3.0;     // higher = tail fades faster toward its end
const float SS_TAIL_SPREAD  = 0.5;     // 0.5 = tail is exactly one art pixel wide, 1.0+ = softer halo rows
const float SS_TAIL_GROW_POW = 1.0;    // tail growth: 1 = steady stretch from 0 to full over the life, <1 = shoots out fast then slows, >1 = slow start
const float SS_TAIL_TAPER   = 0.05;    // fraction of the tail length over which the spread eases from 0 (at the head) to full. ~0 = no taper
const float SS_TAIL_FLARE   = 0.15;    // how far the tail spreads sideways at its very end, in radians (the gas/flame plume radius). 0 = no flare
const float SS_TAIL_FLARE_POW = 2.0;   // how late the flare kicks in: 1 = cone, 2+ = stays thin then billows out near the end
const float SS_TAIL_NOISE_RES  = 256.0;              // pixelation of the tail noise, in blocks per radian. Pinned to the sky, so the blocks grow/shrink on screen with zoom
const vec2  SS_TAIL_NOISE_FREQ = vec2(12.0, 40.0);   // noise features per radian: x = along the path, y = across it. Lower = bigger blobs (lower x than y = streaky gas)
const float SS_HEAD_LEVELS  = 3.0;    // brightness steps for the head (0 = smooth)
const float SS_TAIL_LEVELS  = 24.0;     // brightness steps the tail has at FULL length (0 = smooth). The shorter the tail, the fewer steps it has, so steps keep a similar size as it grows. More = smoother gradient
const float SS_TAIL_LEVELS_MIN = 1.0;   // steps a brand new (tiny) tail starts with. Must be at least 1

#endif