#version 440

layout(location = 0) in vec2 position;
layout(location = 1) in vec3 color;

layout(std140, binding = 0) uniform buf {
    mat4 mvp;
} ubuf;

layout(location = 0) out vec3 v_color;

void main()
{
    gl_Position = ubuf.mvp * vec4(position, 0.0, 1.0);
    v_color = color;
}