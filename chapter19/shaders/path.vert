#version 440

layout(location = 0) in vec2 position;

layout(std140, binding = 0) uniform buf {
    mat4 mvpMatrix;
    vec4 materialColor;
    float opacity;
    float penWidth;
    float padding[2];
} ubuf;

void main()
{
    gl_Position = ubuf.mvpMatrix * vec4(position, 0.0, 1.0);
}
