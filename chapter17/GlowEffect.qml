import QtQuick
import QtQuick.Controls

Item {
    Column {
        anchors.centerIn: parent
        spacing: 30

        Text {
            text: "发光效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter

            // 原始图像
            Rectangle {
                width: 150
                height: 150
                color: "transparent"

                Rectangle {
                    width: 80
                    height: 80
                    anchors.centerIn: parent
                    color: "blue"
                    radius: 40

                    Text {
                        anchors.centerIn: parent
                        text: "原始"
                        color: "white"
                        font.bold: true
                    }
                }
            }

            // 发光效果
            Item {
                width: 150
                height: 150

                // 源图像，启用 layer 以便作为纹理使用
                Rectangle {
                    id: glowSource
                    width: 80
                    height: 80
                    anchors.centerIn: parent
                    color: "blue"
                    radius: 40
                    layer.enabled: true
                    layer.smooth: true

                    Text {
                        anchors.centerIn: parent
                        text: "发光"
                        color: "white"
                        font.bold: true
                    }
                }

                // 应用着色器效果
                ShaderEffect {
                    anchors.centerIn: parent
                    width: 120
                    height: 120

                    property variant source: glowSource
                    property real glowRadius: radiusSlider.value
                    property vector3d glowColor: Qt.vector3d(
                                                     colorSlider.value,
                                                     1.0 - colorSlider.value,
                                                     0.5)
                    property real glowIntensity: intensitySlider.value

                    fragmentShader: "qrc:/qt/qml/ShaderEffects/glow.frag.qsb"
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
                    text: "发光半径:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: radiusSlider
                    from: 0.001
                    to: 0.02
                    value: 0.005
                    stepSize: 0.001
                }
                Text {
                    text: radiusSlider.value.toFixed(3)
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Row {
                spacing: 20
                Text {
                    text: "发光强度:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: intensitySlider
                    from: 0
                    to: 2
                    value: 1
                    stepSize: 0.1
                }
                Text {
                    text: intensitySlider.value.toFixed(1)
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Row {
                spacing: 20
                Text {
                    text: "颜色变化:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: colorSlider
                    from: 0
                    to: 1
                    value: 0.5
                    stepSize: 0.1
                }
                Rectangle {
                    width: 30
                    height: 20
                    color: Qt.rgba(colorSlider.value,
                                   1.0 - colorSlider.value, 0.5, 1)
                    border.color: "gray"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
}
