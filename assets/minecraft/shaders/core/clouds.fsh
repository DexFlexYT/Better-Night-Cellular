#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:oit.glsl>
#include <minecraft:globals.glsl>
#include <better_night:config.glsl>

layout(location = 0) in float vertexDistance;
layout(location = 1) in vec4 vertexColor;
layout(location = 2) in vec3 fragPos;
layout(location = 3) in vec3 worldPos;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    #endif
    return color;
}

float hash1(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float valueNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    float a = hash1(i);
    float b = hash1(i + vec2(1.0, 0.0));
    float c = hash1(i + vec2(0.0, 1.0));
    float d = hash1(i + vec2(1.0, 1.0));
    vec2 u = f*f*(3.0-2.0*f);
    return mix(mix(a,b,u.x), mix(c,d,u.x), u.y);
}

const float SPEED = 0.2;

void main() {
    vec4 color = vertexColor;
    #ifndef OIT_DEPTH_BOUNDS
    color.a *= 1.0f - linear_fog_value(vertexDistance, 0, FogCloudsEnd);
    #endif

    vec3 pos = worldPos;

    pos = floor(pos/24)*24;
    if (CLOUD_NOISE>0.0) {
        float nO = valueNoise(pos.xz/64+vec2(SPEED*GameTime*800,0)+12)*0.5+valueNoise(pos.xz/128-vec2(SPEED*GameTime*600,0)+157)*0.5;
        float n = valueNoise(pos.xz/64+vec2(SPEED*GameTime*800,0)-nO*2);
        color.a *= mix(1.0 , n , CLOUD_NOISE);
    }

    color.a *= mix( 1.0 , pow(1-clamp(fragPos.y/32,0,1),2) ,CLOUD_FADE);
    color.a*= CLOUD_AMP;

    // color.a = clamp(color.a,0.025,1);

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
