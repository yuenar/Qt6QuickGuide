#version 440

layout(location = 0) in vec3 v_color;
layout(location = 0) out vec4 fragColor;

void main()
{
    // 半透明输出用于累积效果
    fragColor = vec4(v_color, 0.6);
}