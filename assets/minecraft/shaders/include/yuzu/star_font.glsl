// Full printable-ASCII font (8 px tall). No baking step: text is written directly where it's used:
//     txt(_V,_e,_g,_a)          -> "Vega"       (up to 16 characters; longer: txt2(), see below)
//     txt(_T,_a,_u,_sp,_C,_e,_t,_i)
// Letters and digits are _A, _a, _0 ... ; punctuation has names (_sp, _dot, _dash, _apos, ...), see the list below.

const int FONT_HEIGHT = 8;
const int TEXT_MAX    = 32;
// a name is up to 32 characters: two groups of 16, packed 4 characters per uint
struct Name { uvec4 a; uvec4 b; };
const Name NAME_NONE = Name(uvec4(0u), uvec4(0u));   // no label

// character codes (ASCII)
const int _sp = 32, _excl = 33, _quote = 34, _hash = 35, _dollar = 36, _pct = 37, _amp = 38, _apos = 39;
const int _lparen = 40, _rparen = 41, _star = 42, _plus = 43, _comma = 44, _dash = 45, _dot = 46, _slash = 47;
const int _0 = 48, _1 = 49, _2 = 50, _3 = 51, _4 = 52, _5 = 53, _6 = 54, _7 = 55;
const int _8 = 56, _9 = 57, _colon = 58, _semi = 59, _lt = 60, _eq = 61, _gt = 62, _q_mark = 63;
const int _at = 64, _A = 65, _B = 66, _C = 67, _D = 68, _E = 69, _F = 70, _G = 71;
const int _H = 72, _I = 73, _J = 74, _K = 75, _L = 76, _M = 77, _N = 78, _O = 79;
const int _P = 80, _Q = 81, _R = 82, _S = 83, _T = 84, _U = 85, _V = 86, _W = 87;
const int _X = 88, _Y = 89, _Z = 90, _lbrack = 91, _bslash = 92, _rbrack = 93, _caret = 94, _under = 95;
const int _tick = 96, _a = 97, _b = 98, _c = 99, _d = 100, _e = 101, _f = 102, _g = 103;
const int _h = 104, _i = 105, _j = 106, _k = 107, _l = 108, _m = 109, _n = 110, _o = 111;
const int _p = 112, _q = 113, _r = 114, _s = 115, _t = 116, _u = 117, _v = 118, _w = 119;
const int _x = 120, _y = 121, _z = 122, _lbrace = 123, _pipe = 124, _rbrace = 125, _tilde = 126;

// packs characters into 4 uints, first character in the lowest byte, 0 = end
Name txt(int c0) { return Name(uvec4(uint(c0), 0u, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1) { return Name(uvec4(uint(c0) | uint(c1) << 8, 0u, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16, 0u, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, 0u, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4), 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, 0u, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8), 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10, int c11) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16 | uint(c11) << 24, 0u), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10, int c11, int c12) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16 | uint(c11) << 24, uint(c12)), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10, int c11, int c12, int c13) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16 | uint(c11) << 24, uint(c12) | uint(c13) << 8), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10, int c11, int c12, int c13, int c14) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16 | uint(c11) << 24, uint(c12) | uint(c13) << 8 | uint(c14) << 16), uvec4(0u)); }
Name txt(int c0, int c1, int c2, int c3, int c4, int c5, int c6, int c7, int c8, int c9, int c10, int c11, int c12, int c13, int c14, int c15) { return Name(uvec4(uint(c0) | uint(c1) << 8 | uint(c2) << 16 | uint(c3) << 24, uint(c4) | uint(c5) << 8 | uint(c6) << 16 | uint(c7) << 24, uint(c8) | uint(c9) << 8 | uint(c10) << 16 | uint(c11) << 24, uint(c12) | uint(c13) << 8 | uint(c14) << 16 | uint(c15) << 24), uvec4(0u)); }

// names longer than 16 characters: txt2(txt(...16 characters...), txt(...the rest...))
// the FIRST part must be exactly 16 characters (pad with _sp if needed), or the text stops there
Name txt2(Name first, Name second) { return Name(first.a, second.a); }

// glyph widths in texels, ASCII 32..126
const int FONT_WIDTH[95] = int[95](3, 1, 3, 5, 5, 5, 5, 1, 4, 4, 5, 5, 1, 5, 1, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 1, 1, 4, 5, 4, 5, 6, 5, 5, 5, 5, 5, 5, 5, 5, 3, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 3, 5, 3, 5, 5, 2, 5, 5, 5, 5, 5, 4, 5, 5, 1, 5, 4, 2, 5, 5, 5, 5, 5, 5, 5, 3, 5, 5, 5, 5, 5, 5, 4, 1, 4, 6);

// glyph bitmaps, one byte per row (bit x = column x), 4 rows per uint, 2 uints per glyph
const uint FONT_BITS[190] = uint[190](
    0x00000000u, 0x00000000u, 0x01010101u, 0x00010001u, 0x00000505u, 0x00000000u, 0x0A1F0A0Au, 0x000A0A1Fu,
    0x0E011E04u, 0x00040F10u, 0x04080911u, 0x00111202u, 0x16040A04u, 0x0016090Du, 0x00000101u, 0x00000000u,
    0x0101020Cu, 0x000C0201u, 0x08080403u, 0x00030408u, 0x09060900u, 0x00000000u, 0x1F040400u, 0x00000404u,
    0x00000000u, 0x01010100u, 0x1F000000u, 0x00000000u, 0x00000000u, 0x00010000u, 0x04080810u, 0x00010202u,
    0x1519110Eu, 0x000E1113u, 0x04040604u, 0x001F0404u, 0x0C10110Eu, 0x001F1102u, 0x0C10110Eu, 0x000E1110u,
    0x11121418u, 0x0010101Fu, 0x100F011Fu, 0x000E1110u, 0x0F01020Cu, 0x000E1111u, 0x0810111Fu, 0x00040404u,
    0x0E11110Eu, 0x000E1111u, 0x1E11110Eu, 0x00060810u, 0x00010100u, 0x00010100u, 0x00010100u, 0x01010100u,
    0x01020408u, 0x00080402u, 0x001F0000u, 0x00001F00u, 0x08040201u, 0x00010204u, 0x0810110Eu, 0x00040004u,
    0x2D2D211Eu, 0x001E013Du, 0x111F110Eu, 0x00111111u, 0x110F110Fu, 0x000F1111u, 0x0101110Eu, 0x000E1101u,
    0x1111110Fu, 0x000F1111u, 0x0107011Fu, 0x001F0101u, 0x0107011Fu, 0x00010101u, 0x1119011Eu, 0x000E1111u,
    0x111F1111u, 0x00111111u, 0x02020207u, 0x00070202u, 0x10101010u, 0x000E1110u, 0x09070911u, 0x00111111u,
    0x01010101u, 0x001F0101u, 0x11151B11u, 0x00111111u, 0x19151311u, 0x00111111u, 0x1111110Eu, 0x000E1111u,
    0x010F110Fu, 0x00010101u, 0x1111110Eu, 0x00160911u, 0x110F110Fu, 0x00111111u, 0x100E011Eu, 0x000E1110u,
    0x0404041Fu, 0x00040404u, 0x11111111u, 0x000E1111u, 0x11111111u, 0x00040A0Au, 0x11111111u, 0x00111B15u,
    0x0A040A11u, 0x00111111u, 0x04040A11u, 0x00040404u, 0x0408101Fu, 0x001F0102u, 0x01010107u, 0x00070101u,
    0x04020201u, 0x00100808u, 0x04040407u, 0x00070404u, 0x00110A04u, 0x00000000u, 0x00000000u, 0x1F000000u,
    0x00000201u, 0x00000000u, 0x100E0000u, 0x001E111Eu, 0x130D0101u, 0x000F1111u, 0x110E0000u, 0x000E1101u,
    0x19161010u, 0x001E1111u, 0x110E0000u, 0x001E011Fu, 0x020F020Cu, 0x00020202u, 0x111E0000u, 0x0F101E11u,
    0x130D0101u, 0x00111111u, 0x01010001u, 0x00010101u, 0x10100010u, 0x0E111110u, 0x05090101u, 0x00090503u,
    0x01010101u, 0x00020101u, 0x150B0000u, 0x00111115u, 0x110F0000u, 0x00111111u, 0x110E0000u, 0x000E1111u,
    0x130D0000u, 0x01010F11u, 0x19160000u, 0x10101E11u, 0x130D0000u, 0x00010101u, 0x011E0000u, 0x000F100Eu,
    0x02070202u, 0x00040202u, 0x11110000u, 0x001E1111u, 0x11110000u, 0x00040A11u, 0x11110000u, 0x001E1515u,
    0x0A110000u, 0x00110A04u, 0x11110000u, 0x0F101E11u, 0x081F0000u, 0x001F0204u, 0x0102020Cu, 0x000C0202u,
    0x00010101u, 0x00010101u, 0x08040403u, 0x00030404u, 0x00001926u, 0x00000000u
);

// glyph index of character `i` of a text, -1 at the end
int nameGlyph(Name name, int i) {
    uint w = i < 16 ? name.a[(i >> 2) & 3] : name.b[(i >> 2) & 3];
    uint c = (w >> uint((i & 3) * 8)) & 255u;
    return c == 0u ? -1 : int(c) - 32;
}

bool fontPixel(int glyph, ivec2 t) {
    uint w = FONT_BITS[glyph * 2 + (t.y >> 2)];
    return ((w >> uint((t.y & 3) * 8 + t.x)) & 1u) != 0u;
}

// number of characters, without a loop
int wordLength(uint w) {
    return w == 0u ? 0 : w < 0x100u ? 1 : w < 0x10000u ? 2 : w < 0x1000000u ? 3 : 4;
}
int textLength(Name name) {
    return wordLength(name.a.x) + wordLength(name.a.y) + wordLength(name.a.z) + wordLength(name.a.w)
         + wordLength(name.b.x) + wordLength(name.b.y) + wordLength(name.b.z) + wordLength(name.b.w);
}