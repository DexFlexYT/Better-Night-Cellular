// Better Night


#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:globals.glsl>

layout(location = 0) in vec3 Position;

layout(location = 0) out vec4 position;
layout(location = 1) out vec3 playerPos;

// Vanilla's sky is a flat triangle fan: centre at (0, 16, 0), rim at radius 512.
// We re-wrap it onto a sphere so it exists below the horizon too. The remap is purely
// radial: distance from the centre -> polar angle. gl_Position and `position` come from
// the SAME 3D point, so viewDir = normalize(position) in the fragment shader is exactly
// the real view direction. Nothing in the sky warps, whatever the camera does.
const float SKY_RADIUS      = 512.0;          // vanilla rim radius
const float DOME_R          = 512.0;          // sphere radius (same distance the rim used to be at)
const float DOME_THETA_MAX  = radians(120.0); // rim polar angle: 90 = horizon, 120 = 30 degrees below it.
                                              // must reach below the lowest silhouette you can ever see,
                                              // i.e. atan((highest camY - TERRAIN_REF_Y) / TERRAIN_DIST) plus a margin

void main() {
    // vanilla's second disc (y = -16, the "void" disc) goes through this program too.
    // The dome already owns everything below the horizon, so throw it out of the clip volume.
    if (Position.y < 0.0) {
        gl_Position = vec4(2.0, 2.0, 2.0, 1.0);
        position    = vec4(0.0);
        playerPos   = vec3(0.0);
        return;
    }

    float r     = length(Position.xz);
    float theta = clamp(r / SKY_RADIUS, 0.0, 1.0) * DOME_THETA_MAX;
    vec2  az    = Position.xz / max(r, 1e-4);   // (cos, sin) of azimuth; zero at the centre vertex, where sin(theta) = 0 anyway

    vec3 dome = vec3(az.x * sin(theta), cos(theta), az.y * sin(theta)) * DOME_R;

    gl_Position = ProjMat * ModelViewMat * vec4(dome, 1.0);
    position    = vec4(dome, 1.0);
    playerPos   = CameraBlockPos.xyz - CameraOffset.xyz;
}
