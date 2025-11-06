import QtQuick 
import QtQuick.Controls 
import QtQuick.Layouts 

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第17章：ShaderEffect演示"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "自定义着色器效果演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        TabBar {
            id: tabBar
            Layout.fillWidth: true
            
            TabButton { text: "波浪效果" }
            TabButton { text: "发光效果" }
            TabButton { text: "噪声效果" }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: tabBar.currentIndex

            // 波浪效果
            WaveEffect {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }

            // 发光效果
            GlowEffect {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }

            // 噪声效果
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                Column {
                    anchors.centerIn: parent
                    spacing: 30
                    
                    Text {
                        text: "噪声扰动效果"
                        font.pixelSize: 20
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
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
                        
                        ShaderEffect {
                            anchors.fill: parent
                            property real time: 0
                            property real noiseScale: 10.0
                            
                            fragmentShader: "qrc:/qt/qml/Chapter17/Shaders/shaders/noise.frag"
                            
                            NumberAnimation on time {
                                running: true
                                loops: Animation.Infinite
                                from: 0
                                to: 10
                                duration: 5000
                            }
                        }
                    }
                    
                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 20
                        
                        Text { text: "噪声强度:" }
                        Slider {
                            from: 1
                            to: 50
                            value: 10
                            onValueChanged: {
                                // 更新噪声参数
                            }
                        }
                    }
                }
            }
        }

        Text {
            text: "着色器技术：\n" +
                  "• 使用GLSL编写自定义片段着色器\n" +
                  "• 实现复杂的视觉效果\n" +
                  "• GPU加速，性能优异\n" +
                  "• 支持实时参数调整"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}