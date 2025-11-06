#version 440

layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 mvpMatrix;
    vec4 materialColor;
    float opacity;
    float penWidth;
    float padding[2];
} ubuf;

void main()
{
    fragColor = vec4(ubuf.materialColor.rgb, ubuf.materialColor.a * ubuf.opacity);
}
