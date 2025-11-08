#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
    float amplitude;
    float frequency;
};

layout(binding = 1) uniform sampler2D source;

void main() {
    vec2 coord = qt_TexCoord0;

    // 创建波浪效果
    coord.x += sin(coord.y * frequency + time) * amplitude;

    vec4 tex = texture(source, coord);
    fragColor = tex * qt_Opacity;
}
