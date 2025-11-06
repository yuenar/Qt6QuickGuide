import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "模糊效果示例"
    
    // 背景图片
    Image {
        id: backgroundImage
        source: "background.jpg"
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        visible: false
    }
    
    // 标题
    Text {
        text: "模糊效果示例"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "white"
        style: Text.Outline
        styleColor: "black"
    }
    
    // 控制面板
    Column {
        anchors.right: parent.right
        anchors.rightMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        // 模糊半径控制
        Row {
            spacing: 10
            
            Text {
                text: "模糊半径:"
                color: "white"
                font.pixelSize: 14
            }
            
            Slider {
                id: blurRadiusSlider
                from: 0
                to: 10
                value: 5
                width: 150
                
                onValueChanged: {
                    blurEffect.blurRadius = value
                }
            }
            
            Text {
                text: Math.round(blurRadiusSlider.value)
                color: "white"
                font.pixelSize: 14
                width: 30
            }
        }
        
        // 模糊类型选择
        Column {
            spacing: 10
            
            Text {
                text: "模糊类型:"
                color: "white"
                font.pixelSize: 14
            }
            
            RadioButton {
                text: "简单模糊"
                checked: true
                color: "white"
                onCheckedChanged: {
                    if (checked) {
                        blurEffect.fragmentShader = simpleBlurShader
                    }
                }
            }
            
            RadioButton {
                text: "高斯模糊"
                color: "white"
                onCheckedChanged: {
                    if (checked) {
                        blurEffect.fragmentShader = gaussianBlurShader
                    }
                }
            }
        }
        
        // 应用/重置按钮
        Row {
            spacing: 10
            
            Button {
                text: "应用"
                onClicked: console.log("应用模糊效果")
            }
            
            Button {
                text: "重置"
                onClicked: {
                    blurRadiusSlider.value = 5
                    blurEffect.blurRadius = 5
                }
            }
        }
    }
    
    // 模糊效果展示区域
    Rectangle {
        id: blurContainer
        width: 500
        height: 350
        anchors.centerIn: parent
        anchors.leftMargin: 30
        
        // 背景图片
        Image {
            id: sourceImage
            source: "background.jpg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectFill
            visible: false
        }
        
        // 模糊着色器
        ShaderEffect {
            id: blurEffect
            anchors.fill: parent
            
            property variant source: sourceImage
            property real blurRadius: 5.0
            
            // 简单模糊着色器
            property string simpleBlurShader: "
                varying highp vec2 qt_TexCoord0;
                uniform sampler2D source;
                uniform lowp float qt_Opacity;
                uniform highp float blurRadius;
                
                void main() {
                    highp vec2 uv = qt_TexCoord0;
                    lowp vec4 color = vec4(0.0);
                    
                    // 简单的 box blur (9 个采样点)
                    highp float offset = blurRadius / 1000.0;
                    
                    color += texture2D(source, uv + vec2(-offset, -offset));
                    color += texture2D(source, uv + vec2(0.0, -offset));
                    color += texture2D(source, uv + vec2(offset, -offset));
                    color += texture2D(source, uv + vec2(-offset, 0.0));
                    color += texture2D(source, uv);
                    color += texture2D(source, uv + vec2(offset, 0.0));
                    color += texture2D(source, uv + vec2(-offset, offset));
                    color += texture2D(source, uv + vec2(0.0, offset));
                    color += texture2D(source, uv + vec2(offset, offset));
                    
                    color /= 9.0;
                    
                    gl_FragColor = color * qt_Opacity;
                }
            "
            
            // 高斯模糊着色器
            property string gaussianBlurShader: "
                varying highp vec2 qt_TexCoord0;
                uniform sampler2D source;
                uniform lowp float qt_Opacity;
                uniform highp float blurRadius;
                
                void main() {
                    highp vec2 uv = qt_TexCoord0;
                    lowp vec4 color = vec4(0.0);
                    
                    // 5x5 高斯模糊核
                    highp float weights[25] = float[25](
                        0.00390625, 0.015625, 0.0234375, 0.015625, 0.00390625,
                        0.015625, 0.0625, 0.09375, 0.0625, 0.015625,
                        0.0234375, 0.09375, 0.140625, 0.09375, 0.0234375,
                        0.015625, 0.0625, 0.09375, 0.0625, 0.015625,
                        0.00390625, 0.015625, 0.0234375, 0.015625, 0.00390625
                    );
                    
                    highp float offset = blurRadius / 1000.0;
                    int index = 0;
                    
                    for (int i = -2; i <= 2; i++) {
                        for (int j = -2; j <= 2; j++) {
                            color += texture2D(source, uv + vec2(float(i), float(j)) * offset) * weights[index];
                            index++;
                        }
                    }
                    
                    gl_FragColor = color * qt_Opacity;
                }
            "
            
            // 默认使用简单模糊
            fragmentShader: simpleBlurShader
        }
        
        // 原始图片对比
        Rectangle {
            width: 150
            height: 100
            color: "transparent"
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.margins: 10
            
            Image {
                anchors.fill: parent
                source: "background.jpg"
                fillMode: Image.PreserveAspectFill
            }
            
            Text {
                text: "原始图片"
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 5
                color: "white"
                font.pixelSize: 12
                style: Text.Outline
                styleColor: "black"
            }
        }
    }
    
    // 说明文字
    Text {
        text: "使用模糊效果创建毛玻璃、景深等视觉效果"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        color: "white"
        font.pixelSize: 14
        style: Text.Outline
        styleColor: "black"
    }
}