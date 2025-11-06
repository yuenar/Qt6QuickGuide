varying highp vec2 qt_TexCoord0;
uniform sampler2D qt_Texture0;
uniform lowp float qt_Opacity;
uniform highp float glowRadius;
uniform highp vec3 glowColor;
uniform highp float glowIntensity;

void main() {
    highp vec2 coord = qt_TexCoord0;
    lowp vec4 tex = texture2D(qt_Texture0, coord);
    
    // 计算发光效果
    highp float glow = 0.0;
    highp float samples = 16.0;
    
    for (highp float i = 0.0; i < samples; i++) {
        highp float angle = i * 6.28318 / samples;
        highp vec2 offset = vec2(cos(angle), sin(angle)) * glowRadius;
        glow += texture2D(qt_Texture0, coord + offset).a;
    }
    
    glow /= samples;
    glow *= glowIntensity;
    
    // 混合原始纹理和发光效果
    highp vec3 finalColor = tex.rgb + glowColor * glow;
    gl_FragColor = vec4(finalColor, tex.a) * qt_Opacity;
}