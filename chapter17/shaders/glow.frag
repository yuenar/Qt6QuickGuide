#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float glowRadius;
    vec3 glowColor;
    float glowIntensity;
};

layout(binding = 1) uniform sampler2D source;

void main() {
    vec2 coord = qt_TexCoord0;
    vec4 tex = texture(source, coord);

    // 计算发光效果
    float glow = 0.0;
    float samples = 16.0;

    for (float i = 0.0; i < samples; i++) {
        float angle = i * 6.28318 / samples;
        vec2 offset = vec2(cos(angle), sin(angle)) * glowRadius;
        glow += texture(source, coord + offset).a;
    }

    glow /= samples;
    glow *= glowIntensity;

    // 混合原始纹理和发光效果
    vec3 finalColor = tex.rgb + glowColor * glow;
    fragColor = vec4(finalColor, tex.a) * qt_Opacity;
}
