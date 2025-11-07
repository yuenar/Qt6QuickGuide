import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 1200
    height: 600
    title: "模糊效果示例"

    property string currentShader: "simple"
    property real progress: 0.5

    // 背景渐变
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: "#2E3440"
            }
            GradientStop {
                position: 1.0
                color: "#3B4252"
            }
        }
    }

    // 标题
    Text {
        text: "模糊效果演示"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "white"
        style: Text.Outline
        styleColor: "black"
    }

    // 主要展示区域
    Rectangle {
        id: blurContainer
        width: 600
        height: 400
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 20
        color: "transparent"
        border.color: "#4C566A"
        border.width: 2
        radius: 10

        // 源图像 - 使用渐变代替图片
        Rectangle {
            id: sourceImage
            anchors.fill: parent
            visible: false

            gradient: Gradient {
                GradientStop {
                    position: 0.0
                    color: "#FF6B6B"
                }
                GradientStop {
                    position: 0.3
                    color: "#4ECDC4"
                }
                GradientStop {
                    position: 0.6
                    color: "#45B7D1"
                }
                GradientStop {
                    position: 1.0
                    color: "#96CEB4"
                }
            }

            // 添加一些装饰元素
            Repeater {
                model: 20
                Rectangle {
                    width: 20 + Math.random() * 40
                    height: width
                    radius: width / 2
                    color: Qt.rgba(Math.random(), Math.random(),
                                   Math.random(), 0.3)
                    x: Math.random() * parent.width
                    y: Math.random() * parent.height
                }
            }
        }

        // 模糊效果展示 - 根据不同类型显示不同效果
        Item {
            id: blurEffect
            anchors.fill: parent

            property real blurRadius: 5.0
            property string currentShader: "simple"

            // 简单模糊效果
            Item {
                anchors.fill: parent
                visible: blurEffect.currentShader === "simple"

                // 背景层 - 简单缩放模糊
                Rectangle {
                    anchors.fill: parent
                    gradient: Gradient {
                        GradientStop {
                            position: 0.0
                            color: "#FF6B6B"
                        }
                        GradientStop {
                            position: 0.3
                            color: "#4ECDC4"
                        }
                        GradientStop {
                            position: 0.6
                            color: "#45B7D1"
                        }
                        GradientStop {
                            position: 1.0
                            color: "#96CEB4"
                        }
                    }
                    opacity: 0.6
                    transform: Scale {
                        xScale: 1 + blurEffect.blurRadius * 0.02
                        yScale: 1 + blurEffect.blurRadius * 0.02
                        origin.x: width / 2
                        origin.y: height / 2
                    }
                }

                // 前景层
                Rectangle {
                    anchors.fill: parent
                    gradient: Gradient {
                        GradientStop {
                            position: 0.0
                            color: "#FF6B6B"
                        }
                        GradientStop {
                            position: 0.3
                            color: "#4ECDC4"
                        }
                        GradientStop {
                            position: 0.6
                            color: "#45B7D1"
                        }
                        GradientStop {
                            position: 1.0
                            color: "#96CEB4"
                        }
                    }
                    opacity: 1.0 - blurEffect.blurRadius * 0.08

                    // 装饰元素 - 简单模糊
                    Repeater {
                        model: 15
                        Rectangle {
                            width: 25 + index * 3
                            height: width
                            radius: width / 2
                            color: Qt.rgba(0.8, 0.4 + index * 0.03, 0.6,
                                           0.4 - blurEffect.blurRadius * 0.03)
                            x: (index * 41) % parent.width
                            y: (index * 29) % parent.height
                            opacity: 1.0 - blurEffect.blurRadius * 0.06
                        }
                    }
                }

                // 简单模糊覆盖层
                Rectangle {
                    anchors.fill: parent
                    color: "white"
                    opacity: blurEffect.blurRadius * 0.04
                }
            }

            // 高斯模糊效果
            Item {
                anchors.fill: parent
                visible: blurEffect.currentShader === "gaussian"

                // 多层模糊模拟高斯效果
                Repeater {
                    model: 5
                    Rectangle {
                        anchors.fill: parent
                        gradient: Gradient {
                            GradientStop {
                                position: 0.0
                                color: "#FF6B6B"
                            }
                            GradientStop {
                                position: 0.3
                                color: "#4ECDC4"
                            }
                            GradientStop {
                                position: 0.6
                                color: "#45B7D1"
                            }
                            GradientStop {
                                position: 1.0
                                color: "#96CEB4"
                            }
                        }
                        opacity: 0.15 - index * 0.02
                        transform: Scale {
                            xScale: 1 + blurEffect.blurRadius * 0.005 * (index + 1)
                            yScale: 1 + blurEffect.blurRadius * 0.005 * (index + 1)
                            origin.x: width / 2
                            origin.y: height / 2
                        }
                    }
                }

                // 高斯前景层
                Rectangle {
                    anchors.fill: parent
                    gradient: Gradient {
                        GradientStop {
                            position: 0.0
                            color: "#FF6B6B"
                        }
                        GradientStop {
                            position: 0.3
                            color: "#4ECDC4"
                        }
                        GradientStop {
                            position: 0.6
                            color: "#45B7D1"
                        }
                        GradientStop {
                            position: 1.0
                            color: "#96CEB4"
                        }
                    }
                    opacity: 1.0 - blurEffect.blurRadius * 0.12

                    // 装饰元素 - 高斯模糊风格
                    Repeater {
                        model: 25
                        Rectangle {
                            width: 15 + index * 1.5
                            height: width
                            radius: width / 2
                            color: Qt.rgba(0.3 + index * 0.02, 0.7,
                                           0.4 + index * 0.01,
                                           0.3 - blurEffect.blurRadius * 0.02)
                            x: (index * 31 + 50) % parent.width
                            y: (index * 19 + 30) % parent.height
                            opacity: 0.8 - blurEffect.blurRadius * 0.05

                            // 添加轻微的旋转效果
                            transform: Rotation {
                                angle: index * 15
                                origin.x: width / 2
                                origin.y: height / 2
                            }
                        }
                    }
                }

                // 高斯模糊特有的柔和覆盖层
                Rectangle {
                    anchors.fill: parent
                    color: "#E8F4FD"
                    opacity: blurEffect.blurRadius * 0.03
                }
            }
        }

        // 原始图像对比
        Rectangle {
            width: 150
            height: 100
            color: "transparent"
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.margins: 10

            Rectangle {
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop {
                        position: 0.0
                        color: "#FF6B6B"
                    }
                    GradientStop {
                        position: 0.3
                        color: "#4ECDC4"
                    }
                    GradientStop {
                        position: 0.6
                        color: "#45B7D1"
                    }
                    GradientStop {
                        position: 1.0
                        color: "#96CEB4"
                    }
                }

                // 小装饰元素
                Repeater {
                    model: 5
                    Rectangle {
                        width: 10 + Math.random() * 20
                        height: width
                        radius: width / 2
                        color: Qt.rgba(Math.random(), Math.random(),
                                       Math.random(), 0.3)
                        x: Math.random() * parent.width
                        y: Math.random() * parent.height
                    }
                }
            }

            Text {
                text: "原始图像"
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

    // 控制面板
    Column {
        anchors.right: parent.right
        anchors.rightMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20

        Text {
            text: "模糊控制"
            font.pixelSize: 18
            font.bold: true
            color: "white"
        }

        // 模糊半径控制
        Column {
            spacing: 10

            Text {
                text: "模糊半径:"
                color: "white"
                font.pixelSize: 14
            }

            Slider {
                id: blurRadiusSlider
                from: 0
                to: 20
                value: 5
                width: 200

                onValueChanged: {
                    blurEffect.blurRadius = value
                }
            }

            Text {
                text: Math.round(blurRadiusSlider.value)
                color: "white"
                font.pixelSize: 14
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
                text: "简单模糊 (Box Blur)"
                checked: true
                onCheckedChanged: {
                    if (checked) {
                        blurEffect.currentShader = "simple"
                        console.log("切换到简单模糊")
                    }
                }
            }

            RadioButton {
                text: "高斯模糊 (Gaussian)"
                onCheckedChanged: {
                    if (checked) {
                        blurEffect.currentShader = "gaussian"
                        console.log("切换到高斯模糊")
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
                }
            }
        }
    }

    // 说明文字
    Column {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 5

        Text {
            text: "使用模糊效果创建毛玻璃、景深等视觉效果"
            anchors.horizontalCenter: parent.horizontalCenter
            color: "white"
            font.pixelSize: 14
            style: Text.Outline
            styleColor: "black"
        }

        Text {
            text: "• 简单模糊：快速但边缘较硬  • 高斯模糊：质量更高，边缘更柔和"
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#B0BEC5"
            font.pixelSize: 12
            style: Text.Outline
            styleColor: "black"
        }
    }
}
