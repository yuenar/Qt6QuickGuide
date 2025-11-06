varying highp vec2 qt_TexCoord0;
uniform sampler2D qt_Texture0;
uniform lowp float qt_Opacity;
uniform highp float time;
uniform highp float noiseScale;

// 简单的噪声函数
highp float random(highp vec2 st) {
    return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

highp float noise(highp vec2 st) {
    highp vec2 i = floor(st);
    highp vec2 f = fract(st);
    
    highp float a = random(i);
    highp float b = random(i + vec2(1.0, 0.0));
    highp float c = random(i + vec2(0.0, 1.0));
    highp float d = random(i + vec2(1.0, 1.0));
    
    highp vec2 u = f * f * (3.0 - 2.0 * f);
    
    return mix(a, b, u.x) + (c - a) * u.y * (1.0 - u.x) + (d - b) * u.x * u.y;
}

void main() {
    highp vec2 coord = qt_TexCoord0;
    
    // 添加噪声扰动
    highp float n = noise(coord * noiseScale + time);
    coord += n * 0.1;
    
    lowp vec4 tex = texture2D(qt_Texture0, coord);
    
    // 添加噪声颜色效果
    highp vec3 noiseColor = vec3(n);
    tex.rgb = mix(tex.rgb, noiseColor, 0.3);
    
    gl_FragColor = tex * qt_Opacity;
}