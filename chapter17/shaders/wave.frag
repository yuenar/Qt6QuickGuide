varying highp vec2 qt_TexCoord0;
uniform sampler2D qt_Texture0;
uniform lowp float qt_Opacity;
uniform highp float time;
uniform highp float amplitude;
uniform highp float frequency;

void main() {
    highp vec2 coord = qt_TexCoord0;
    
    // 创建波浪效果
    coord.x += sin(coord.y * frequency + time) * amplitude;
    
    lowp vec4 tex = texture2D(qt_Texture0, coord);
    gl_FragColor = tex * qt_Opacity;
}