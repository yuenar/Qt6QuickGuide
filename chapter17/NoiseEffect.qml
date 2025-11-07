import QtQuick
import QtQuick.Controls

Item {
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        Text {
            text: "噪声扰动效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 原始图像
            Rectangle {
                width: 300
                height: 200
                color: "lightblue"
                
                Text {
                    anchors.centerIn: parent
                    text: "原始图像"
                    font.pixelSize: 24
                    color: "darkblue"
                }
            }
            
            // 噪声效果
            Item {
                width: 300
                height: 200
                
                // 源图像，启用 layer 以便作为纹理使用
                Rectangle {
                    id: noiseSource
                    anchors.fill: parent
                    color: "lightblue"
                    layer.enabled: true
                    layer.smooth: true
                    
                    Text {
                        anchors.centerIn: parent
                        text: "噪声效果"
                        font.pixelSize: 24
                        color: "darkblue"
                    }
                }
                
                // 应用着色器效果
                ShaderEffect {
                    anchors.fill: parent
                    property variant source: noiseSource
                    property real time: 0
                    property real noiseScale: noiseScaleSlider.value
                    
                    fragmentShader: "qrc:/qt/qml/ShaderEffects/noise.frag.qsb"
                    
                    NumberAnimation on time {
                        running: animationCheckBox.checked
                        loops: Animation.Infinite
                        from: 0
                        to: 10
                        duration: 5000
                    }
                }
            }
        }
        
        // 控制参数
        Column {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter
            
            Row {
                spacing: 20
                
                Text { 
                    text: "噪声强度:" 
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: noiseScaleSlider
                    from: 1
                    to: 50
                    value: 10
                    stepSize: 0.5
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: noiseScaleSlider.value.toFixed(1)
                    anchors.verticalCenter: parent.verticalCenter
                    width: 40
                }
            }
            
            Row {
                spacing: 20
                anchors.horizontalCenter: parent.horizontalCenter
                
                CheckBox {
                    id: animationCheckBox
                    text: "动画效果"
                    checked: true
                }
                
                Button {
                    text: "重置"
                    onClicked: {
                        noiseScaleSlider.value = 10
                        animationCheckBox.checked = true
                    }
                }
            }
        }
        
        // 效果说明
        Text {
            text: "噪声强度越大，扰动效果越明显"
            font.pixelSize: 12
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}
