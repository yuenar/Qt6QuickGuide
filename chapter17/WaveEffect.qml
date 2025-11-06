import QtQuick
import QtQuick.Controls

Item {
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        Text {
            text: "波浪扭曲效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 原始图像
            Rectangle {
                width: 200
                height: 150
                color: "lightcoral"
                
                Text {
                    anchors.centerIn: parent
                    text: "原始图像"
                    font.pixelSize: 18
                    color: "white"
                }
            }
            
            // 波浪效果
            Rectangle {
                width: 200
                height: 150
                color: "lightcoral"
                
                Text {
                    anchors.centerIn: parent
                    text: "波浪效果"
                    font.pixelSize: 18
                    color: "white"
                }
                
                ShaderEffect {
                    anchors.fill: parent
                    property real time: 0
                    property real amplitude: amplitudeSlider.value
                    property real frequency: frequencySlider.value
                    
                    fragmentShader: "qrc:/qt/qml/Chapter17/Shaders/shaders/wave.frag"
                    
                    NumberAnimation on time {
                        running: true
                        loops: Animation.Infinite
                        from: 0
                        to: 6.28
                        duration: 3000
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
                Text { text: "振幅:"; anchors.verticalCenter: parent.verticalCenter }
                Slider {
                    id: amplitudeSlider
                    from: 0
                    to: 0.1
                    value: 0.02
                    stepSize: 0.001
                }
                Text { text: amplitudeSlider.value.toFixed(3); anchors.verticalCenter: parent.verticalCenter }
            }
            
            Row {
                spacing: 20
                Text { text: "频率:"; anchors.verticalCenter: parent.verticalCenter }
                Slider {
                    id: frequencySlider
                    from: 1
                    to: 20
                    value: 10
                    stepSize: 0.5
                }
                Text { text: frequencySlider.value.toFixed(1); anchors.verticalCenter: parent.verticalCenter }
            }
        }
    }
}