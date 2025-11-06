#version 440

layout(location = 0) in vec2 vTexCoord;
layout(location = 0) out vec4 fragColor;

layout(binding = 0) uniform sampler2D accumulationTexture;

void main()
{
    vec4 accumulatedColor = texture(accumulationTexture, vTexCoord);
    
    // 如果累积纹理完全透明，显示背景色
    if (accumulatedColor.a < 0.001) {
        fragColor = vec4(0.5, 0.5, 0.7, 1.0); // 默认背景色
    } else {
        // 混合累积内容和背景
        vec3 backgroundColor = vec3(0.5, 0.5, 0.7);
        vec3 blendedColor = mix(backgroundColor, accumulatedColor.rgb, accumulatedColor.a);
        fragColor = vec4(blendedColor, 1.0);
    }
}