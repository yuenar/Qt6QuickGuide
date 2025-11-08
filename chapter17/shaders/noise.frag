#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
    float noiseScale;
};

layout(binding = 1) uniform sampler2D source;

// 简单的噪声函数
float random(vec2 st) {
    return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

float noise(vec2 st) {
    vec2 i = floor(st);
    vec2 f = fract(st);

    float a = random(i);
    float b = random(i + vec2(1.0, 0.0));
    float c = random(i + vec2(0.0, 1.0));
    float d = random(i + vec2(1.0, 1.0));

    vec2 u = f * f * (3.0 - 2.0 * f);

    return mix(a, b, u.x) + (c - a) * u.y * (1.0 - u.x) + (d - b) * u.x * u.y;
}

void main() {
    vec2 coord = qt_TexCoord0;

    // 添加噪声扰动
    float n = noise(coord * noiseScale + time);
    coord += n * 0.1;

    vec4 tex = texture(source, coord);

    // 添加噪声颜色效果
    vec3 noiseColor = vec3(n);
    tex.rgb = mix(tex.rgb, noiseColor, 0.3);

    fragColor = tex * qt_Opacity;
}
