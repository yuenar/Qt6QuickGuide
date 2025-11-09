/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   模糊效果示例
 * 文件名:     BlurEffect.qml
 * 模块功能:  
 *             - 演示不同类型的模糊效果（简单模糊、高斯模糊）
 *             - 提供交互式控制面板调整模糊参数
 *             - 展示模糊效果在UI设计中的应用
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      模糊效果演示应用，展示毛玻璃、景深等视觉效果的实现
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 1200
    height: 600
    title: "模糊效果示例"

    property string currentShader: "simple"    // 当前模糊类型
    property real progress: 0.5                // 进度值

    // 背景渐变：深色主题背景
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: "#2E3440"    // 深灰色顶部
            }
            GradientStop {
                position: 1.0
                color: "#3B4252"    // 深灰色底部
            }
        }
    }

    // 标题文字
    Text {
        text: "模糊效果演示"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "white"
        style: Text.Outline      // 文字描边效果
        styleColor: "black"
    }

    // 主要展示区域：模糊效果的演示容器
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

        // 源图像：使用渐变代替图片作为模糊源
        Rectangle {
            id: sourceImage
            anchors.fill: parent
            visible: false

            // 彩色渐变背景
            gradient: Gradient {
                GradientStop {
                    position: 0.0
                    color: "#FF6B6B"    // 红色
                }
                GradientStop {
                    position: 0.3
                    color: "#4ECDC4"    // 青色
                }
                GradientStop {
                    position: 0.6
                    color: "#45B7D1"    // 蓝色
                }
                GradientStop {
                    position: 1.0
                    color: "#96CEB4"    // 绿色
                }
            }

            // 添加装饰元素：随机分布的圆形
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

        // 模糊效果展示：根据不同类型显示不同的模糊效果
        Item {
            id: blurEffect
            anchors.fill: parent

            property real blurRadius: 5.0              // 模糊半径
            property string currentShader: "simple"    // 当前模糊类型

            // 简单模糊效果：通过缩放和透明度模拟
            Item {
                anchors.fill: parent
                visible: blurEffect.currentShader === "simple"

                // 背景层：通过缩放模拟模糊效果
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
                    // 缩放变换：根据模糊半径调整缩放比例
                    transform: Scale {
                        xScale: 1 + blurEffect.blurRadius * 0.02
                        yScale: 1 + blurEffect.blurRadius * 0.02
                        origin.x: width / 2
                        origin.y: height / 2
                    }
                }

                // 前景层：主要的可见内容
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

                    // 装饰元素：简单模糊风格的圆形元素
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

                // 简单模糊覆盖层：增加模糊的视觉效果
                Rectangle {
                    anchors.fill: parent
                    color: "white"
                    opacity: blurEffect.blurRadius * 0.04
                }
            }

            // 高斯模糊效果：更高质量的模糊实现
            Item {
                anchors.fill: parent
                visible: blurEffect.currentShader === "gaussian"

                // 多层模糊：通过多个层次模拟高斯效果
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
                        // 渐进式缩放：每层都有不同的缩放比例
                        transform: Scale {
                            xScale: 1 + blurEffect.blurRadius * 0.005 * (index + 1)
                            yScale: 1 + blurEffect.blurRadius * 0.005 * (index + 1)
                            origin.x: width / 2
                            origin.y: height / 2
                        }
                    }
                }

                // 高斯前景层：主要的可见内容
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

                    // 装饰元素：高斯模糊风格的旋转圆形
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

                            // 添加旋转效果：增强高斯模糊的视觉特征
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
                    color: "#E8F4FD"    // 淡蓝色覆盖
                    opacity: blurEffect.blurRadius * 0.03
                }
            }
        }

        // 原始图像对比：显示未模糊的原始效果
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

                // 小装饰元素：原始图像的装饰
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

    // 控制面板：提供模糊参数的交互式调整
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

        // 模糊半径控制：调整模糊强度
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
                value: 5        // 默认模糊半径
                width: 200

                // 实时更新模糊效果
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

        // 模糊类型选择：不同的模糊算法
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

        // 操作按钮：应用和重置功能
        Row {
            spacing: 10

            Button {
                text: "应用"
                onClicked: console.log("应用模糊效果")
            }

            Button {
                text: "重置"
                onClicked: {
                    // 重置模糊半径到默认值
                    blurRadiusSlider.value = 5
                }
            }
        }
    }

    // 说明文字：介绍模糊效果的用途和特点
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
