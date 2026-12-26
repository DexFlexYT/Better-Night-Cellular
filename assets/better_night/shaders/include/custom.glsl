
// ============================================================================
//                                  !IMPORTANT!
// ============================================================================

// Please add your custom stars and other elements in the lower section separate from
//   the defaults, so you can easily port them into a new version of the pack
//                              when one releases.


// ============================================================================
//                               YOUR CUSTOM STARS
// ============================================================================

// One line per hand-placed star, link or label. Edit this file freely: nothing else needs to change.
// The star_maker.html (open in browser) writes the lines for you: fill in the form, copy the result, paste it below.

// Every line starts with  s += ...  and keeps (dir, pixelPos, ...) as its first two arguments.

//   customStar(dir, pixelPos, azimuth, elevation, size, angle, color, multiply, name, tolerance[, textSize]);
//   customTexturedStar(dir, pixelPos, azimuth, elevation, size, angle, color, multiply, sprite, name, tolerance[, textSize]);
//   customLabel(dir, pixelPos, azimuth, elevation, size, color, name, tolerance[, textSize]);
//   customLink(dir, pixelPos, azimuth1, elevation1, azimuth2, elevation2, thickness, color);

//     azimuth    degrees around the horizon: 0 = north, 90 = east, 180 = south, 270 = west
//     elevation  degrees above the horizon (90 = straight up, negative = below the horizon)
//     size       arm length: about 3 = small, 6 = big, 16 = huge (textured: half the sprite's width)
//     angle      degrees the star is turned (it repeats every 90)
//     color      vec3(r, g, b) from 0 to 1. Multiply it (vec3(1, 0.5, 0.2)*2) to glow brighter
//     multiply   false = white core fading to the color, true = just the color
//     sprite     a SPRITE_* name from star_sprites.glsl
//     name       txt(_N,_a,_m,_e) for up to 16 letters, txt2(txt(...16 letters...), txt(...)) for up to 32, NAME_NONE for no label
//     tolerance  how easily the name shows: 1 = normal, 2 = from further away, 0.5 = you have to aim
//     textSize   optional whole number: size of the name's letters (the default is LABEL_SCALE in config.glsl)
//     thickness  link line width, about 0.1 = thin

// Turn the whole list off with CUSTOM_STARS in config.glsl.
// The star seed (STAR_SEED) does not change these, they are always where you put them.



float PI = 3.14159;


vec3 customStarList(vec3 dir, vec2 pixelPos) {
    vec3 s = vec3(0.0); // don't touch this

// |----------------------------------------------------------------------------|
// |                              DEFAULT ELEMENTS                              |
// V----------------------------------------------------------------------------V



    // customStar(dir, pixelPos, azimuth, elevation, size, angle, color, multiply, name, tolerance)
    s += customStar(dir, pixelPos, 0, 35, 16, 0, vec3(0.2, 0.5, 1.0)*2, false, txt(_P,_o,_l,_a,_r,_i,_s), 0.75,4); // North Star
    s += customStar(dir, pixelPos, 97.65, 7.65, 7, 0, vec3(0.792 , 0.463 , 0.086), false, txt(_4,_0,_sp,_E,_r,_i,_d,_a,_n,_i), 1.5,3); // 40 Eridani
    s += customStar(dir, pixelPos, 48, 48, 3, 48, vec3(1.000 , 0.380 , 0.588)*2, false, txt(_Y,_Z,_dash,_4,_8), 2.0); // Yuzu's Star
    s += customStar(dir, pixelPos, 49, 49, 3, 12, vec3(0.600 , 0.400 , 0.800)*2, false, txt(_A,_A,_dash,_4,_2), 2.0); // AVA's Star
    s += customStar(dir, pixelPos, -35.0, 27.0, 6, -13, vec3(0.792 , 0.463 , 0.086)*0.8, false, txt(_S,_a,_f,_f,_r,_o,_n), 1.0); // Saffron
    s += customStar(dir, pixelPos, -67.3, 31.0, 6, 13, vec3(0.200 , 0.500 , 1.000), false, txt(_t), 2.0);  // T
    s += customStar(dir, pixelPos, -66.0, 30.2, 5, 0, vec3(1.000 , 0.380 , 0.588), false, txt(_r), 2.0);   // R
    s += customStar(dir, pixelPos, -65.0, 29.0, 4, -54, vec3(1.000 , 1.000 , 1.000), false, txt(_a), 2.5); // A
    s += customStar(dir, pixelPos, -64.2, 28.0, 6, 22, vec3(1.000 , 0.380 , 0.588), false, txt(_n), 2.0);  // N
    s += customStar(dir, pixelPos, -63.7, 27.3, 5, 42, vec3(0.200 , 0.500 , 1.000), false, txt(_s), 2.5);  // S
    s += customStar(dir, pixelPos, 81.46, 21.91, 5, 0, vec3(0.282 , 0.000 , 0.455), false, txt(_M,_u,_n,_sp,_u,_n,_u), 1.0); // Mun unu
    s += customStar(dir, pixelPos, -111, 69, 5, 0, vec3(0.086 , 0.067 , 0.031)*5, false, txt(_C,_o,_r,_y,_l,_u,_s), 1.0); // Corylus
    s += customStar(dir, pixelPos, 124.35, 30.93, 4, 13, vec3(1.0 , 0.7 , 0.2), false, txt(_H,_S,_t,_a,_r), 1.0); // Hstar
    s += customStar(dir, pixelPos, 163.9, 37.1, 14.0, 15.0, vec3(0.7, 0.8, 1.00) * 3.5, false, txt(_S,_i,_r,_i,_u,_s), 1.0,3); // Sirius
    s += customStar(dir, pixelPos, 182.2, 62.4, 7.0, 30.0, vec3(1.00, 0.55, 0.45) * 1.3, false, txt(_B,_e,_t,_e,_l,_g,_e,_u,_s,_e), 1.5); // Betelgeuse
    s += customStar(dir, pixelPos, 197.2, 45.3, 7.5, 45.0, vec3(0.60, 0.74, 1.00) * 1.3, false, txt(_R,_i,_g,_e,_l), 1.5); // Rigel
    s += customStar(dir, pixelPos, 196.7, 60.2, 5.0, 10.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_B,_e,_l,_l,_a,_t,_r,_i,_x), 1.5); // Bellatrix
    s += customStar(dir, pixelPos, 188.6, 53.3, 4.5, 20.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_n,_i,_t,_a,_k), 1.5); // Alnitak
    s += customStar(dir, pixelPos, 190.8, 52.9, 5.0, 35.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_n,_i,_l,_a,_m), 1.5); // Alnilam
    s += customStar(dir, pixelPos, 193.0, 53.5, 4.5, 50.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_M,_i,_n,_t,_a,_k,_a), 1.5); // Mintaka
    s += customStar(dir, pixelPos, 185.7, 45.2, 4.5, 65.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_S,_a,_i,_p,_h), 1.5); // Saiph
    s += customStar(dir, pixelPos, 223.9, 65.2, 6.5, 25.0, vec3(1.00, 0.73, 0.45) * 1.2, false, txt(_A,_l,_d,_e,_b,_a,_r,_a,_n), 1.5); // Aldebaran
    s += customStar(dir, pixelPos, 313.6, 75.2, 7.5, 40.0, vec3(1.00, 0.91, 0.66) * 1.3, false, txt(_C,_a,_p,_e,_l,_l,_a), 1.5); // Capella
    s += customStar(dir, pixelPos, 139.0, 53.2, 7.0, 55.0, vec3(1.00, 1.00, 1.00) * 1.2, false, txt(_P,_r,_o,_c,_y,_o,_n), 1.5); // Procyon
    s += customStar(dir, pixelPos, 116.5, 72.4, 5.0, 12.0, vec3(1.00, 1.00, 1.00) * 1.1, false, txt(_C,_a,_s,_t,_o,_r), 1.5); // Castor
    s += customStar(dir, pixelPos, 119.5, 67.4, 6.0, 28.0, vec3(1.00, 0.73, 0.45) * 1.1, false, txt(_P,_o,_l,_l,_u,_x), 1.5); // Pollux
    s += customStar(dir, pixelPos, 95.0, 35.1, 5.5, 42.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_R,_e,_g,_u,_l,_u,_s), 1.5); // Regulus
    s += customStar(dir, pixelPos, 35.7, 33.2, 5.0, 18.0, vec3(1.00, 0.73, 0.45) * 1.1, false, txt(_D,_u,_b,_h,_e), 1.5); // Dubhe
    s += customStar(dir, pixelPos, 41.1, 29.6, 4.5, 33.0, vec3(1.00, 1.00, 1.00) * 1.0, false, txt(_M,_e,_r,_a,_k), 2.0); // Merak
    s += customStar(dir, pixelPos, 35.5, 15.5, 5.0, 48.0, vec3(1.00, 1.00, 1.00) * 1.1, false, txt(_A,_l,_i,_o,_t,_h), 1.5); // Alioth
    s += customStar(dir, pixelPos, 31.1, 5.8, 5.0, 63.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_k,_a,_i,_d), 1.5); // Alkaid
    s += customStar(dir, pixelPos, 327.0, 5.1, 7.5, 78.0, vec3(0.85, 0.92, 1.00) * 1.3, false, txt(_V,_e,_g,_a), 1.5); // Vega
    s += customStar(dir, pixelPos, 238.1, 36.3, 4.5, 14.0, vec3(1.00, 0.91, 0.66) * 1.1, false, txt(_T,_a,_u,_sp,_C,_e,_t,_i), 1.5); // Tau Ceti
    s += customStar(dir, pixelPos, 335.4, 68.4, 5.5, 22.0, vec3(1.00, 0.91, 0.66) * 1.2, false, txt(_M,_i,_r,_f,_a,_k), 1.5); // Mirfak
    s += customStar(dir, pixelPos, 314.1, 62.9, 4.5, 38.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_g,_o,_l), 1.5); // Algol
    s += customStar(dir, pixelPos, 264.9, 66.1, 5.0, 52.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_n,_a,_t,_h), 1.5); // Alnath
    s += customStar(dir, pixelPos, 269.6, 54.7, 4.0, 67.0, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_A,_l,_c,_y,_o,_n,_e), 1.5); // Alcyone
    s += customStar(dir, pixelPos, 351.2, 63.6, 4.5, 8.0, vec3(1.00, 1.00, 1.00) * 1.1, false, txt(_C,_a,_p,_h), 1.5); // Caph
    s += customStar(dir, pixelPos, 348.5, 57.2, 4.5, 26.0, vec3(1.00, 0.73, 0.45) * 1.1, false, txt(_S,_c,_h,_e,_d,_a,_r), 1.5); // Schedar
    s += customStar(dir, pixelPos, 314.3, 78.4, 4.5, 44.0, vec3(0.85, 0.92, 1.00) * 1.1, false, txt(_M,_e,_n,_k,_a,_l,_i,_n,_a,_n), 1.5); // Menkalinan
    s += customStar(dir, pixelPos, 164.0, 31.0, 4.5, 19.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_M,_i,_r,_z,_a,_m), 1.5); // Mirzam
    s += customStar(dir, pixelPos, 154.0, 23.5, 5.0, 34.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_d,_h,_a,_r,_a), 1.5); // Adhara
    s += customStar(dir, pixelPos, 153.4, 28.5, 4.5, 49.0, vec3(1.00, 0.91, 0.66) * 1.1, false, txt(_W,_e,_z,_e,_n), 1.5); // Wezen
    s += customStar(dir, pixelPos, 135.4, 64.0, 4.5, 61.0, vec3(0.85, 0.92, 1.00) * 1.1, false, txt(_A,_l,_h,_e,_n,_a), 1.5); // Alhena
    s += customStar(dir, pixelPos, 133.9, 36.3, 4.5, 73.0, vec3(1.00, 0.73, 0.45) * 1.1, false, txt(_A,_l,_p,_h,_a,_r,_d), 1.5); // Alphard
    s += customStar(dir, pixelPos, 77.1, 29.1, 4.5, 16.0, vec3(0.85, 0.92, 1.00) * 1.1, false, txt(_D,_e,_n,_e,_b,_o,_l,_a), 1.5); // Denebola
    s += customStar(dir, pixelPos, 33.2, 10.7, 4.5, 58.0, vec3(0.85, 0.92, 1.00) * 1.1, false, txt(_M,_i,_z,_a,_r), 1.5); // Mizar
    s += customStar(dir, pixelPos, 37.7, 21.2, 4.0, 24.0, vec3(1.00, 1.00, 1.00) * 1.0, false, txt(_M,_e,_g,_r,_e,_z), 2.0); // Megrez
    s += customStar(dir, pixelPos, 42.9, 22.7, 4.5, 41.0, vec3(1.00, 1.00, 1.00) * 1.1, false, txt(_P,_h,_e,_c,_d,_a), 2.0); // Phecda
    s += customStar(dir, pixelPos, 344.2, 51.6, 4.5, 17.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_N,_a,_v,_i), 1.5); // Navi
    s += customStar(dir, pixelPos, 339.4, 51.9, 4.5, 53.0, vec3(0.85, 0.92, 1.00) * 1.1, false, txt(_R,_u,_c,_h,_b,_a,_h), 1.5); // Ruchbah
    s += customStar(dir, pixelPos, 334.2, 47.5, 4.0, 69.0, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_S,_e,_g,_i,_n), 1.5); // Segin
    s += customStar(dir, pixelPos, 357.5, 37.2, 4.0, 15.0, vec3(1.00, 1.00, 1.00) * 1.0, false, txt(_Y,_i,_l,_d,_u,_n), 2.0); // Yildun
    s += customStar(dir, pixelPos, 354.5, 38.6, 4.0, 32.0, vec3(1.00, 0.91, 0.66) * 1.0, false, txt(_E,_p,_s,_i,_l,_o,_n,_sp,_U,_M,_i), 2.0); // Epsilon UMi
    s += customStar(dir, pixelPos, 351.0, 37.5, 4.0, 47.0, vec3(0.85, 0.92, 1.00) * 1.0, false, txt(_Z,_e,_t,_a,_sp,_U,_M,_i), 2.0); // Zeta UMi
    s += customStar(dir, pixelPos, 348.5, 34.2, 4.0, 61.0, vec3(1.00, 1.00, 1.00) * 1.0, false, txt(_E,_t,_a,_sp,_U,_M,_i), 2.0); // Eta UMi
    s += customStar(dir, pixelPos, 343.5, 35.5, 4.5, 54.0, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_P,_h,_e,_r,_k,_a,_d), 2.0); // Pherkad
    s += customStar(dir, pixelPos, 344.5, 40.5, 5.0, 19.0, vec3(1.00, 0.73, 0.45) * 1.2, false, txt(_K,_o,_c,_h,_a,_b), 2.0); // Kochab
    s += customTexturedStar(dir, pixelPos, 32.0, 47.0, 1, 0, vec3(1.0 , 0.0 , 0.0)*.1, true, SPRITE_AMOGUS, txt(_A,_m,_o,_g,_u,_s,_dot), 1.0); // Amongus
    vec3 southStarColor = mix(vec3(0.827 , 0.639 , 1.000),vec3(0.553 , 0.627 , 0.969),abs(fract(GameTime*500)*2-1)); // Southstar
    s += customStar(dir, pixelPos, 180, 33.5, 12, 0, southStarColor,false, txt(_S,_o,_u,_t,_h,_s,_t,_a,_r), 1.1,3); // Southstar
    s += customStar(dir, pixelPos, -85.5, 16.1, 4, 0, vec3(1,0.25,0.2),false, txt(_A,_r,_S,_i), 1.1); // YT ArSi
    s += customStar(dir, pixelPos, 60.93, 18.83, 3, 35, vec3(0, 1, 0.2)*0.5, false, txt(_D,_e,_a,_t,_h,_sp,_S,_t,_a,_r), 1.3, 1); // Death Star
    s += customStar(dir, pixelPos, 185.98, 34.65, 3, -12, vec3(0.302, 0.106, 0.008)*3, false, txt(_C,_r,_y,_l), 2); // Cryl
    s += customStar(dir, pixelPos, 121.1, 48.08, 4, 34, vec3(1, 0.761, 0.522), false, txt(_S,_i,_g,_n,_u,_s), 1.5); // Signus
    s += customStar(dir, pixelPos, 230.47, 35.08, 3, 14, vec3(0.522, 1, 0.537), false, txt(_K,_o,_i,_s,_h,_i), 1.5); // Koishi
    s += customStar(dir, pixelPos, 231.67, 35.05, 3, -14, vec3(1, 0.522, 0.714), false, txt(_S,_a,_t,_o,_r,_i), 1.5); // Satori
    s += customTexturedStar(dir, pixelPos, 48.5, 48.5, 2, 30, vec3(0.1 , 0.0 , 0.0), true, SPRITE_HEART, NAME_NONE, 1.0);
    s += customTexturedStar(dir, pixelPos, 328.99, 6.58, 2, 5, vec3(0.1 , 0.0 , 0.0), true, SPRITE_HEART, NAME_NONE, 1.0);
    s += customTexturedStar(dir, pixelPos, 12.5, 87.5, 0.1 , 0, vec3(0.106 , 0.055 , 0.286)*.6, true, SPRITE_EYE, NAME_NONE, 1.0);
    s += customStar(dir, pixelPos, 201.9, 32.5, 3.5, 14, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_J,_a,_b,_b,_a,_h), 1.5); // Jabbah
    s += customStar(dir, pixelPos, 203.5, 31.6, 5.0, 12, vec3(0.60, 0.74, 1.00) * 1.2, false, txt(_G,_r,_a,_f,_f,_i,_a,_s), 1.5); // Graffias
    s += customStar(dir, pixelPos, 202.8, 30.9, 3.5, 31, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_O,_m,_e,_g,_a,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Omega Scorpii
    s += customStar(dir, pixelPos, 203.6, 28.6, 5.0, 27, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_D,_s,_c,_h,_u,_b,_b,_a), 1.5); // Dschubba
    s += customStar(dir, pixelPos, 202.6, 25.2, 4.5, 41, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_P,_i,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Pi Scorpii
    s += customStar(dir, pixelPos, 201.9, 22.1, 3.5, 60, vec3(0.60, 0.74, 1.00) * 1.0, false, txt(_R,_h,_o,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Rho Scorpii
    s += customStar(dir, pixelPos, 197.5, 27.3, 4.5, 53, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_A,_l,_sp,_N,_i,_y,_a,_t), 1.5); // Al Niyat
    s += customStar(dir, pixelPos, 195.2, 26.9, 7.5, 18, vec3(1.00, 0.45, 0.30) * 1.6, false, txt(_A,_n,_t,_a,_r,_e,_s), 1.5); // Antares
    s += customStar(dir, pixelPos, 193.2, 25.5, 4.5, 64, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_T,_a,_u,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Tau Scorpii
    s += customStar(dir, pixelPos, 188.8, 20.1, 5.5, 19, vec3(1.00, 0.73, 0.45) * 1.2, false, txt(_E,_p,_s,_i,_l,_o,_n,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Epsilon Scorpii
    s += customStar(dir, pixelPos, 187.8, 16.4, 4.5, 72, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_M,_u,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Mu Scorpii
    s += customStar(dir, pixelPos, 186.7, 12.2, 4.0, 36, vec3(1.00, 0.65, 0.40) * 1.1, false, txt(_Z,_e,_t,_a,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Zeta Scorpii
    s += customStar(dir, pixelPos, 183.3, 11.7, 4.0, 49, vec3(1.00, 0.91, 0.66) * 1.1, false, txt(_E,_t,_a,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Eta Scorpii
    s += customStar(dir, pixelPos, 178.6, 12.0, 6.0, 22, vec3(1.00, 0.91, 0.66) * 1.2, false, txt(_S,_a,_r,_g,_a,_s), 1.5); // Sargas
    s += customStar(dir, pixelPos, 176.5, 14.8, 4.5, 8, vec3(1.00, 0.91, 0.66) * 1.1, false, txt(_I,_o,_t,_a,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // Iota Scorpii
    s += customStar(dir, pixelPos, 177.5, 15.9, 5.0, 45, vec3(0.60, 0.74, 1.00) * 1.2, false, txt(_G,_i,_r,_t,_a,_b), 1.5); // Girtab
    s += customStar(dir, pixelPos, 179.8, 17.7, 5.0, 58, vec3(0.60, 0.74, 1.00) * 1.1, false, txt(_L,_e,_s,_a,_t,_h), 1.5); // Lesath
    s += customStar(dir, pixelPos, 179.2, 17.9, 6.0, 38, vec3(0.60, 0.74, 1.00) * 1.3, false, txt(_S,_h,_a,_u,_l,_a), 1.5); // Shaula
    s += customStar(dir, pixelPos, 175.8, 17.8, 4.0, 27, vec3(1.00, 0.73, 0.45) * 1.0, false, txt(_G,_sp,_S,_c,_o,_r,_p,_i,_i), 1.5); // G Scorpii
    vec3 luchaosColor = mix(vec3(0.0 , 0.0 , 1.000),vec3(1.0 , 0.0 , 0.0),abs(fract(GameTime*500)*2-1));
    s += customStar(dir, pixelPos, 164.08, 18.11, 3.5, 15, luchaosColor, false, txt(_L,_u,_c,_h,_a,_o,_s), 1); // Luchaos
    s += customStar(dir, pixelPos, -57, 76, 1.5, -7, vec3(0.522, 0.165, 0.812), false, txt(_R,_l,_a,_r,_f,_l,_y), 2, 1); // Rlarfly
    s += customStar(dir, pixelPos, 15.5, 19, 2, 15, vec3(1, 0.651, 0.302), false, txt(_S,_o,_l), 2, 1); // Sol
    s += customStar(dir, pixelPos, 243.32, 23.33, 3, 15, vec3(0.361, 1, 0.38), false, txt(_E,_m,_e,_r,_a,_l,_d), 1.25); // Emerald
    s += customStar(dir, pixelPos, 345.33, 15.92, 5, -2, vec3(0, 0.749, 1)*3, false, txt(_K,_n,_o,_x), 1); // Knox
    vec2 binaryOrbit1 = vec2( sin(GameTime*800)*1.5 , cos(GameTime*800) )*0.5; 
    vec2 binaryOrbit2 = vec2( sin(GameTime*800+PI)*1.5 , cos(GameTime*800+PI) )*0.5; 
    s += customStar(dir, pixelPos, 106.53+binaryOrbit1.x, 49.51+binaryOrbit1.y, 2, 35, vec3(1, 0.741, 0.18), false, txt(_T,_a,_t,_o,_o,_sp,_I), 3.5, 1); // Tatoo I
    s += customStar(dir, pixelPos, 106.53+binaryOrbit2.x, 49.51+binaryOrbit2.y, 2.2, -35, vec3(1, 0.741, 0.18), false, txt(_T,_a,_t,_o,_o,_sp,_I,_I), 3.5, 1); // Tatoo II
    s += customStar(dir, pixelPos, 70.5, 28, 9, 0, vec3(0.569, 0.478, 1)*1.5, false, txt(_A,_u,_r,_e,_l,_i,_t,_h), 1); // Aurelith
    s += customStar(dir, pixelPos, 175, 7, 4, 24, vec3(0.086, 0.89, 0.651)*2, false, txt(_G,_a,_t,_e,_w,_a,_y), 1.5); // Gateway
    vec3 copperStarColor = mix(vec3(0.867, 0.467, 0.294),vec3(0.353, 0.667, 0.573),clamp( abs(fract(GameTime*80)*2-1)*6-2.5 ,0,1));
    s += customStar(dir, pixelPos, 250.9, 5.71, 4, 35, copperStarColor, false, txt(_C,_o,_p,_p,_e,_r,_sp,_S,_t,_a,_r), 1.5); // Copper Star
    float technoBloodFactor = (valueNoise(vec2(GameTime*6000))>0.8)?1:0;
    s += customStar(dir, pixelPos, 280.49, 13.34, 6, 45, mix(vec3(0.941, 0.498, 0.541)*2,vec3(1.0, 0.0, 0.0)*2,technoBloodFactor), (technoBloodFactor==1.0), (technoBloodFactor==1.0)?txt(_B,_l,_o,_o,_d,_sp,_G,_o,_d):txt(_T,_e,_c,_h,_n,_o), 2.5); // Techno / Blood God
    s += customTexturedStar(dir, pixelPos, 280.49, 13.6, 1.5, 0, vec3(1.000 , 0.584 , 0.000)*3, false, SPRITE_CROWN, NAME_NONE, 0); // Technos Crown
    float storm58Angle = fract(GameTime*120)*90;
    s += customTexturedStar(dir, pixelPos, 196.24, 53.69, 0.15, storm58Angle, vec3(1, 0.629, 0.141), true, SPRITE_DOT, txt(_S,_T,_O,_R,_M,_sp,_5,_8), 16, 1); // STORM 58
    s += customStar(dir, pixelPos, 240.64, 31.25, 0.75, 13.13, vec3(0.569, 0.122, 0.012)*1.5, true, txt(_W,_I,_S,_E,_sp,_0,_8,_5,_5,_dash,_0,_7,_1,_4), 8,1); // WISE 0855-0714
    s += customStar(dir, pixelPos, 170.59+binaryOrbit1.x*0.5, 13.53+binaryOrbit1.y*0.75, 1, 35.4, vec3(0.745, 0.212, 0.035), false, txt(_L,_u,_h,_m,_a,_n,_sp,_1,_6,_sp,_A), 3.3, 1); // Luhman 16 A
    s += customStar(dir, pixelPos, 170.59+binaryOrbit2.x*0.5, 13.53+binaryOrbit2.y*0.75, 0.831, 29.4, vec3(0.745, 0.212, 0.035), false, txt(_L,_u,_h,_m,_a,_n,_sp,_1,_6,_sp,_B), 3.7, 1); // Luhman 16 B
    s += customStar(dir, pixelPos, 270, 15.5, 10, 8, vec3(0, 0.749, 1)*2, false, txt(_F,_o,_r,_e,_v,_e,_r), 1, 2); // Forever
    s += customStar(dir, pixelPos, 119.69, 21.2, 4, 21, vec3(0.035, 0.839, 0.02)*2, false, txt(_R,_o,_r,_o,_n,_o,_a,_sp,_Z,_o,_r,_o), 1); // Roronoa Zoro
    s += customStar(dir, pixelPos, 186.17, 6.03, 3.5, 76, vec3(0.698, 1, 1)*1.5, false, txt(_C,_e,_l,_e,_s,_t,_e), 1); // Celeste

    s +=     customStar(dir, pixelPos, 70.48, 19.89, 7, 0, vec3(1.0, 0.0, 0.1)*3, false, txt(_S,_u,_p,_e,_r,_sp,_V,_a,_e,_r,_i,_x,_sp,_A), 1.50); // Super Vaerix A
    s +=     customStar(dir, pixelPos, 73.48, 17.01, 6, 0, vec3(1.0, 1.0, 1.0)  , false, txt(_S,_u,_p,_e,_r,_sp,_V,_a,_e,_r,_i,_x,_sp,_B), 1.75); // Super Vaerix B
    s +=     customStar(dir, pixelPos, 67.48, 17.01, 6, 0, vec3(0.1, 1.0, 0.0)*2, false, txt(_S,_u,_p,_e,_r,_sp,_V,_a,_e,_r,_i,_x,_sp,_C), 1.75); // Super Vaerix C
    s += 0.5*customStar(dir, pixelPos, 70.48, 14.13, 6, 0, vec3(1.0, 1.0, 1.0)  , false, txt(_S,_u,_p,_e,_r,_sp,_V,_a,_e,_r,_i,_x,_sp,_D), 1.75); // Super Vaerix D

    s += customStar(dir, pixelPos, 333.99, 29.69, 9, 30, vec3(0, 0.443, 0.553), false, txt(_E,_c,_h,_o), 1.5); // Echo

    float[34] sosPattern = float[34](1,0,1,0,1,0,0,0,1,1,1,0,1,1,1,0,1,1,1,0,0,0,1,0,1,0,1,0,0,0,0,0,0,0);
    int sosTime = int(GameTime*8000)%34;
    float SOS = sosPattern[sosTime]+0.1;
    s += customTexturedStar(dir, pixelPos, 21.54, 19.97, 1, 0-fract(GameTime*60)*90, vec3(1, 0.1, 0)*SOS, true, SPRITE_DOT, txt(_L,_o,_s,_t,_sp,_S,_p,_a,_c,_e,_s,_h,_i,_p), 8); // Lost Spaceship

    s += customStar(dir, pixelPos, 109.58, 17.81, 3, 13, vec3(0.463, 0.898, 0.769)*1.5, false, txt(_A,_e,_t,_h,_e,_r,_a), 2); // Aethera

    s += customStar(dir, pixelPos, 223.45, 21.47, 7, -62, vec3(0.812, 0.137, 0.094)*2, false, txt(_V,_e,_s,_p,_e,_r), 1); // Vesper
    s += customStar(dir, pixelPos, 218.5, 21.62, 4, 74, vec3(1, 0.733, 0)*3, false, txt(_A,_s,_t,_r,_e,_a), 1.5); // Astrea
    s += customStar(dir, pixelPos, 329.43, 6.58, 3, 0, vec3(0.651, 1, 0)*2, false, txt(_T,_h,_e,_sp,_S,_c,_a,_r,_f), 1.5); // The Scarf
    s += customStar(dir, pixelPos, 328.54, 6.58, 3, 21, vec3(0.733, 0.239, 1)*2, false, txt(_K,_y,_l,_o,_w,_o,_o), 1.5); // Kylowoo
    s += customStar(dir, pixelPos, 195.98, 15.45, 5, 2, vec3(0.165, 0.392, 0.914)*1.5, false, txt(_W,_a,_r,_r,_i,_o,_r), 2); // Warrior
    s += customStar(dir, pixelPos, 8.8, 21.53, 6, 63, vec3(0.624, 0.102, 1)*2, false, txt(_G,_y,_x,_l), 1.5); // Gyxl
    s += customStar(dir, pixelPos, 26.44, 13.25, 13, 21, vec3(0.392, 0.431, 1), false, txt(_C,_i,_t,_u,_n), 0.75); // Citun
    s += customStar(dir, pixelPos, 94.31, 13.91, 5, 21, vec3(1, 0.38, 0.596), false, txt(_J,_K,_dash,_1), 1.25); // JK-1
    s += customStar(dir, pixelPos, 310.76, 13.21, 3, 37, vec3(0.133, 0.502, 0.627), false, txt(_E,_s,_t,_e,_l,_a), 1.5); // Estela
    s += customStar(dir, pixelPos, 333.06+binaryOrbit1.x, 17.14+binaryOrbit1.y, 3, 37, vec3(0.647, 0.11, 0.188)*3, false, txt(_C,_a,_r,_m,_e,_s,_i), 1.5); // Carmesi
    s += customStar(dir, pixelPos, 333.06+binaryOrbit2.x, 17.14+binaryOrbit2.y, 3, 37, vec3(0.937, 0.749, 0.016)*2, false, txt(_O,_r,_o), 1.5); // Oro
    s += customStar(dir, pixelPos, 324.25, 39.32, 4, 68, vec3(1, 0, 1)*1.5, false, txt(_P,_P,_1,_dash,_E,_S,_dash,_R,_star), 2.0); // PP1-ES-R*
    s += customStar(dir, pixelPos, 302.5, 36.52425, 3, 2, vec3(0.502, 0.808, 1)*5, false, txt(_P,_e,_p,_p,_e,_r,_w,_i,_n,_t,_e,_r), 2.0); // Pepperwinter
    s += 0.25*customStar(dir, pixelPos, 302.5, 36.52425, 8, 2, vec3(0.502, 0.808, 1), true, NAME_NONE, 0); // Pepperwinter
    // Amphoreus

    vec2 AnaxagorasPos = vec2(323.92, 44.67);
    vec2 CastoricePos = vec2(327.0, 45.18);
    vec2 CyrenePos = vec2(325.8, 46.06);
    vec2 DanHengPos = vec2(320.62, 46.39);
    vec2 CipherPos = vec2(328.9, 48.05);
    vec2 AglaeaPos = vec2(320.94, 45.15);
    vec2 EvernightPos = vec2(322.16, 44.27);
    vec2 HysilensPos = vec2(321.5, 47.47);
    vec2 CerydraPos = vec2(323.09, 47.98);
    vec2 HyacinePos = vec2(330.64, 47.23);
    vec2 MydeimosPos = vec2(328.76, 44.57);
    vec2 PhainonPos = vec2(324.42, 47.39);
    vec2 TribbiePos = vec2(327.34, 47.45);
    vec2 TrailblazerPos = vec2(330.47, 45.75);

    vec3 CipherColor = mix(vec3(0.000, 0.000, 1.000),vec3(0.459 , 0.820 , 1.000),abs(fract(GameTime*300)*2-1));
    float HyacinePhase = fract(GameTime*150)*7.0;
    float HyacineBlend = fract(HyacinePhase);
    vec3 HyacineColor = HyacinePhase < 1.0 ? mix(vec3(1.000, 0.000, 0.000), vec3(1.000, 0.500, 0.000), HyacineBlend) :
                        HyacinePhase < 2.0 ? mix(vec3(1.000, 0.500, 0.000), vec3(1.000, 1.000, 0.000), HyacineBlend) :
                        HyacinePhase < 3.0 ? mix(vec3(1.000, 1.000, 0.000), vec3(0.000, 1.000, 0.000), HyacineBlend) :
                        HyacinePhase < 4.0 ? mix(vec3(0.000, 1.000, 0.000), vec3(0.000, 0.000, 1.000), HyacineBlend) :
                        HyacinePhase < 5.0 ? mix(vec3(0.000, 0.000, 1.000), vec3(0.290, 0.000, 0.510), HyacineBlend) :
                        HyacinePhase < 6.0 ? mix(vec3(0.290, 0.000, 0.510), vec3(0.560, 0.000, 1.000), HyacineBlend) :
                                             mix(vec3(0.560, 0.000, 1.000), vec3(1.000, 0.000, 0.000), HyacineBlend);

    s += customStar(dir, pixelPos, AnaxagorasPos.x, AnaxagorasPos.y  , 3, 0, vec3(0.180, 1.000, 0.235)  , false, txt(_A,_n,_a,_x,_a,_g,_o,_r,_a,_s)   , 2.5, 2); // Anaxagoras
    s += customStar(dir, pixelPos, CastoricePos.x, CastoricePos.y    , 3, 0, vec3(0.733, 0.239, 1.000)  , false, txt(_C,_a,_s,_t,_o,_r,_i,_c,_e)      , 2.5, 2); // Castorice
    s += customStar(dir, pixelPos, CyrenePos.x, CyrenePos.y          , 3, 0, vec3(1.000, 0.478, 0.686)  , false, txt(_C,_y,_r,_e,_n,_e)               , 2.5, 2); // Cyrene
    s += customStar(dir, pixelPos, DanHengPos.x, DanHengPos.y        , 3, 0, vec3(0.000, 0.541, 0.090)*2, false, txt(_D,_a,_n,_sp,_H,_e,_n,_g)        , 2.5, 2); // Dan Heng
    s += customStar(dir, pixelPos, CipherPos.x, CipherPos.y          , 3, 0, CipherColor                , false, txt(_C,_i,_p,_h,_e,_r)               , 2.5, 2); // Cipher
    s += customStar(dir, pixelPos, AglaeaPos.x, AglaeaPos.y          , 3, 0, vec3(1.000, 0.725, 0.000)  , false, txt(_A,_g,_l,_a,_e,_a)               , 2.5, 2); // Aglaea
    s += customStar(dir, pixelPos, EvernightPos.x, EvernightPos.y    , 3, 0, vec3(1.000, 0.000, 0.051)  , false, txt(_E,_v,_e,_r,_n,_i,_g,_h,_t)      , 2.5, 2); // Evernight
    s += customStar(dir, pixelPos, HysilensPos.x, HysilensPos.y      , 3, 0, vec3(0.071, 0.388, 0.631)  , false, txt(_H,_y,_s,_i,_l,_e,_n,_s)         , 2.5, 2); // Hysilens
    s += customStar(dir, pixelPos, CerydraPos.x, CerydraPos.y        , 3, 0, vec3(0.478, 0.827, 1.000)  , false, txt(_C,_e,_r,_y,_d,_r,_a)            , 2.5, 2); // Cerydra
    s += customStar(dir, pixelPos, HyacinePos.x, HyacinePos.y        , 3, 0, HyacineColor*1.5           , false, txt(_H,_y,_a,_c,_i,_n,_e)            , 2.5, 2); // Hyacine
    s += customStar(dir, pixelPos, MydeimosPos.x, MydeimosPos.y      , 3, 0, vec3(0.722, 0.000, 0.000)  , false, txt(_M,_y,_d,_e,_i,_m,_o,_s)         , 2.5, 2); // Mydeimos
    s += customStar(dir, pixelPos, PhainonPos.x, PhainonPos.y        , 3, 0, vec3(0.867, 0.467, 0.012)  , false, txt(_P,_h,_a,_i,_n,_o,_n)            , 2.5, 2); // Phainon
    s += customStar(dir, pixelPos, TribbiePos.x, TribbiePos.y        , 3, 0, vec3(0.600, 0.098, 0.020)  , false, txt(_T,_r,_i,_b,_b,_i,_e)            , 2.5, 2); // Tribbie
    s += customStar(dir, pixelPos, TrailblazerPos.x, TrailblazerPos.y, 3, 0, vec3(1.000, 0.835, 0.000)  , false, txt(_T,_r,_a,_i,_l,_b,_l,_a,_z,_e,_r), 2.5, 2); // Trailblazer

    s += customLink(dir, pixelPos, CyrenePos.x, CyrenePos.y, AnaxagorasPos.x, AnaxagorasPos.y,        0.3, vec3(0.2));
    s += customLink(dir, pixelPos, AnaxagorasPos.x, AnaxagorasPos.y, EvernightPos.x, EvernightPos.y,  0.3, vec3(0.2));
    s += customLink(dir, pixelPos, EvernightPos.x, EvernightPos.y, AglaeaPos.x, AglaeaPos.y,          0.3, vec3(0.2));
    s += customLink(dir, pixelPos, AglaeaPos.x, AglaeaPos.y, DanHengPos.x, DanHengPos.y,              0.3, vec3(0.2));
    s += customLink(dir, pixelPos, DanHengPos.x, DanHengPos.y, HysilensPos.x, HysilensPos.y,          0.3, vec3(0.2));
    s += customLink(dir, pixelPos, HysilensPos.x, HysilensPos.y, CerydraPos.x, CerydraPos.y,          0.3, vec3(0.2));
    s += customLink(dir, pixelPos, CerydraPos.x, CerydraPos.y, PhainonPos.x, PhainonPos.y,            0.3, vec3(0.2));
    s += customLink(dir, pixelPos, PhainonPos.x, PhainonPos.y, CyrenePos.x, CyrenePos.y,              0.3, vec3(0.2));
    s += customLink(dir, pixelPos, CyrenePos.x, CyrenePos.y, CastoricePos.x, CastoricePos.y,          0.3, vec3(0.2));
    s += customLink(dir, pixelPos, CastoricePos.x, CastoricePos.y, MydeimosPos.x, MydeimosPos.y,      0.3, vec3(0.2));
    s += customLink(dir, pixelPos, MydeimosPos.x, MydeimosPos.y, TrailblazerPos.x, TrailblazerPos.y,  0.3, vec3(0.2));
    s += customLink(dir, pixelPos, TrailblazerPos.x, TrailblazerPos.y, HyacinePos.x, HyacinePos.y,    0.3, vec3(0.2));
    s += customLink(dir, pixelPos, HyacinePos.x, HyacinePos.y, CipherPos.x, CipherPos.y,              0.3, vec3(0.2));
    s += customLink(dir, pixelPos, CipherPos.x, CipherPos.y, TribbiePos.x, TribbiePos.y,              0.3, vec3(0.2));
    s += customLink(dir, pixelPos, TribbiePos.x, TribbiePos.y, CyrenePos.x, CyrenePos.y,              0.3, vec3(0.2));

    // ===== LINKS: (azimuth1, elevation1, azimuth2, elevation2, thickness, color) =====
    s += customLink(dir, pixelPos, 49, 49, 48, 48, 0.1, vec3(1.0));
    s += customLink(dir, pixelPos, -67.3, 31.0, -66.0, 30.2, 0.1, vec3(1));
    s += customLink(dir, pixelPos, -66.0, 30.2, -65.0, 29.0, 0.1, vec3(1));
    s += customLink(dir, pixelPos, -65.0, 29.0, -64.2, 28.0, 0.1, vec3(1));
    s += customLink(dir, pixelPos, -64.2, 28.0, -63.7, 27.3, 0.1, vec3(1));
    s += customLink(dir, pixelPos, 182.2, 62.4, 196.7, 60.2, 0.2, vec3(0.2)); // Betelgeuse - Bellatrix
    s += customLink(dir, pixelPos, 182.2, 62.4, 188.6, 53.3, 0.2, vec3(0.2)); // Betelgeuse - Alnitak
    s += customLink(dir, pixelPos, 196.7, 60.2, 193.0, 53.5, 0.2, vec3(0.2)); // Bellatrix - Mintaka
    s += customLink(dir, pixelPos, 188.6, 53.3, 190.8, 52.9, 0.2, vec3(0.2)); // Alnitak - Alnilam
    s += customLink(dir, pixelPos, 190.8, 52.9, 193.0, 53.5, 0.2, vec3(0.2)); // Alnilam - Mintaka
    s += customLink(dir, pixelPos, 188.6, 53.3, 185.7, 45.2, 0.2, vec3(0.2)); // Alnitak - Saiph
    s += customLink(dir, pixelPos, 193.0, 53.5, 197.2, 45.3, 0.2, vec3(0.2)); // Mintaka - Rigel
    s += customLink(dir, pixelPos, 185.7, 45.2, 197.2, 45.3, 0.2, vec3(0.2)); // Saiph - Rigel
    s += customLink(dir, pixelPos, 41.1, 29.6, 35.7, 33.2, 0.2, vec3(0.2)); // Merak - Dubhe
    s += customLink(dir, pixelPos, 35.7, 33.2, 37.7, 21.2, 0.2, vec3(0.2)); // Dubhe - Megrez
    s += customLink(dir, pixelPos, 37.7, 21.2, 42.9, 22.7, 0.2, vec3(0.2)); // Megrez - Phecda
    s += customLink(dir, pixelPos, 42.9, 22.7, 41.1, 29.6, 0.2, vec3(0.2)); // Phecda - Merak
    s += customLink(dir, pixelPos, 37.7, 21.2, 35.5, 15.5, 0.2, vec3(0.2)); // Megrez - Alioth
    s += customLink(dir, pixelPos, 35.5, 15.5, 33.2, 10.7, 0.2, vec3(0.2)); // Alioth - Mizar
    s += customLink(dir, pixelPos, 33.2, 10.7, 31.1, 5.8, 0.2, vec3(0.2)); // Mizar - Alkaid
    s += customLink(dir, pixelPos, 0.0, 35.0, 357.5, 37.2, 0.2, vec3(0.2)); // Polaris - Yildun
    s += customLink(dir, pixelPos, 357.5, 37.2, 354.5, 38.6, 0.2, vec3(0.2)); // Yildun - Epsilon UMi
    s += customLink(dir, pixelPos, 354.5, 38.6, 351.0, 37.5, 0.2, vec3(0.2)); // Epsilon UMi - Zeta UMi
    s += customLink(dir, pixelPos, 351.0, 37.5, 348.5, 34.2, 0.2, vec3(0.2)); // Zeta UMi - Eta UMi
    s += customLink(dir, pixelPos, 348.5, 34.2, 343.5, 35.5, 0.2, vec3(0.2)); // Eta UMi - Pherkad
    s += customLink(dir, pixelPos, 343.5, 35.5, 344.5, 40.5, 0.2, vec3(0.2)); // Pherkad - Kochab
    s += customLink(dir, pixelPos, 344.5, 40.5, 351.0, 37.5, 0.2, vec3(0.2)); // Kochab - Zeta UMi
    s += customLink(dir, pixelPos, 351.2, 63.6, 348.5, 57.2, 0.2, vec3(0.2)); // Caph - Schedar
    s += customLink(dir, pixelPos, 348.5, 57.2, 344.2, 51.6, 0.2, vec3(0.2)); // Schedar - Navi
    s += customLink(dir, pixelPos, 344.2, 51.6, 339.4, 51.9, 0.2, vec3(0.2)); // Navi - Ruchbah
    s += customLink(dir, pixelPos, 339.4, 51.9, 334.2, 47.5, 0.2, vec3(0.2)); // Ruchbah - Segin
    s += customLink(dir, pixelPos, 164.0, 31.0, 163.9, 37.1, 0.2, vec3(0.2)); // Mirzam - Sirius
    s += customLink(dir, pixelPos, 163.9, 37.1, 153.4, 28.5, 0.2, vec3(0.2)); // Sirius - Wezen
    s += customLink(dir, pixelPos, 153.4, 28.5, 154.0, 23.5, 0.2, vec3(0.2)); // Wezen - Adhara
    s += customLink(dir, pixelPos, 116.5, 72.4, 119.5, 67.4, 0.2, vec3(0.2)); // Castor - Pollux
    s += customLink(dir, pixelPos, 119.5, 67.4, 135.4, 64.0, 0.2, vec3(0.2)); // Pollux - Alhena
    s += customLink(dir, pixelPos, 313.6, 75.2, 314.3, 78.4, 0.2, vec3(0.2)); // Capella - Menkalinan
    s += customLink(dir, pixelPos, 314.3, 78.4, 264.9, 66.1, 0.2, vec3(0.2)); // Menkalinan - Alnath
    s += customLink(dir, pixelPos, 223.9, 65.2, 264.9, 66.1, 0.2, vec3(0.2)); // Aldebaran - Alnath
    s += customLink(dir, pixelPos, 223.9, 65.2, 269.6, 54.7, 0.2, vec3(0.2)); // Aldebaran - Alcyone
    s += customLink(dir, pixelPos, 335.4, 68.4, 314.1, 62.9, 0.2, vec3(0.2)); // Mirfak - Algol
    s += customLink(dir, pixelPos, 95.0, 35.1, 77.1, 29.1, 0.2, vec3(0.2)); // Regulus - Denebola
    s += customLink(dir, pixelPos, 201.9, 32.5, 203.5, 31.6, 0.2, vec3(0.2)); // Jabbah - Graffias
    s += customLink(dir, pixelPos, 203.5, 31.6, 203.6, 28.6, 0.2, vec3(0.2)); // Graffias - Dschubba
    s += customLink(dir, pixelPos, 203.6, 28.6, 202.6, 25.2, 0.2, vec3(0.2)); // Dschubba - Pi Scorpii
    s += customLink(dir, pixelPos, 202.6, 25.2, 201.9, 22.1, 0.2, vec3(0.2)); // Pi Scorpii - Rho Scorpii
    s += customLink(dir, pixelPos, 203.6, 28.6, 197.5, 27.3, 0.2, vec3(0.2)); // Dschubba - Al Niyat
    s += customLink(dir, pixelPos, 197.5, 27.3, 195.2, 26.9, 0.2, vec3(0.2)); // Al Niyat - Antares
    s += customLink(dir, pixelPos, 195.2, 26.9, 193.2, 25.5, 0.2, vec3(0.2)); // Antares - Tau Scorpii
    s += customLink(dir, pixelPos, 193.2, 25.5, 188.8, 20.1, 0.2, vec3(0.2)); // Tau Scorpii - Epsilon Scorpii
    s += customLink(dir, pixelPos, 188.8, 20.1, 187.8, 16.4, 0.2, vec3(0.2)); // Epsilon Scorpii - Mu Scorpii
    s += customLink(dir, pixelPos, 187.8, 16.4, 186.7, 12.2, 0.2, vec3(0.2)); // Mu Scorpii - Zeta Scorpii
    s += customLink(dir, pixelPos, 186.7, 12.2, 183.3, 11.7, 0.2, vec3(0.2)); // Zeta Scorpii - Eta Scorpii
    s += customLink(dir, pixelPos, 183.3, 11.7, 178.6, 12.0, 0.2, vec3(0.2)); // Eta Scorpii - Sargas
    s += customLink(dir, pixelPos, 178.6, 12.0, 176.5, 14.8, 0.2, vec3(0.2)); // Sargas - Iota Scorpii
    s += customLink(dir, pixelPos, 176.5, 14.8, 177.5, 15.9, 0.2, vec3(0.2)); // Iota Scorpii - Girtab
    s += customLink(dir, pixelPos, 177.5, 15.9, 179.2, 17.9, 0.2, vec3(0.2)); // Girtab - Shaula
    s += customLink(dir, pixelPos, 179.2, 17.9, 179.8, 17.7, 0.2, vec3(0.2)); // Shaula - Lesath
    s += customLink(dir, pixelPos, -57, 76, 313.6, 75.2, 0.15, vec3(0.15)); // Rlarfly - Capella
    s += customLink(dir, pixelPos, 329.43, 6.58, 328.54, 6.58, 0.2, vec3(0.2)); // The Scarf - Kylowoo
    s += customLink(dir, pixelPos, 333.06+binaryOrbit1.x, 17.14+binaryOrbit1.y, 333.06+binaryOrbit2.x, 17.14+binaryOrbit2.y, 0.2, vec3(0.2)); // Carmesi  - Oro


    s += customLink(dir, pixelPos, 106.53+binaryOrbit1.x, 49.51+binaryOrbit1.y, 106.53+binaryOrbit2.x, 49.51+binaryOrbit2.y, 0.2, vec3(1, 0.914, 0.678)*0.2); // Tatoo I - Tatoo II

    s += customLink(dir, pixelPos, 170.59+binaryOrbit1.x*0.5, 13.53+binaryOrbit1.y*0.75, 170.59+binaryOrbit2.x*0.5, 13.53+binaryOrbit2.y*0.75, 0.2, vec3(1, 0.75, 0.6)*0.2); // Luhman 16 A - Luhman 16 B

    s += customLink(dir, pixelPos, 70.48, 19.89, 73.48, 17.01, 0.2, vec3(0.2)); // Super Vaerix A - Super Vaerix B
    s += customLink(dir, pixelPos, 73.48, 17.01, 70.48, 14.13, 0.2, vec3(0.2)); // Super Vaerix B - Super Vaerix C
    s += customLink(dir, pixelPos, 70.48, 14.13, 67.48, 17.01, 0.2, vec3(0.2)); // Super Vaerix C - Super Vaerix D
    s += customLink(dir, pixelPos, 67.48, 17.01, 70.48, 19.89, 0.2, vec3(0.2)); // Super Vaerix D - Super Vaerix A

    s += customLink(dir, pixelPos, 223.45, 21.47, 218.5, 21.62, 0.2, vec3(0.2)); // Vesper - Astrea



// |----------------------------------------------------------------------------|
// |                            YOUR CUSTOM ELEMENTS                            |
// V----------------------------------------------------------------------------V


















    return s; // don't touch this either
}