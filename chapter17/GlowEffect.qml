/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   发光效果示例
 * 文件名:     GlowEffect.qml
 * 模块功能:  
 *             - 演示着色器发光效果的实现
 *             - 提供发光参数的实时调整
 *             - 对比原始图像和发光效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      发光效果演示，展示ShaderEffect的高级应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Item {
    Column {
        anchors.centerIn: parent
        spacing: 30

        // 标题
        Text {
            text: "发光效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }

        // 效果对比展示区域
        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter

            // 原始图像：未应用发光效果的对照组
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

            // 发光效果：应用着色器发光效果
            Item {
                width: 150
                height: 150

                // 源图像：启用layer以便作为着色器纹理使用
                Rectangle {
                    id: glowSource
                    width: 80
                    height: 80
                    anchors.centerIn: parent
                    color: "blue"
                    radius: 40
                    layer.enabled: true     // 启用图层渲染
                    layer.smooth: true      // 启用平滑渲染

                    Text {
                        anchors.centerIn: parent
                        text: "发光"
                        color: "white"
                        font.bold: true
                    }
                }

                // 着色器效果：应用发光着色器
                ShaderEffect {
                    anchors.centerIn: parent
                    width: 120
                    height: 120

                    property variant source: glowSource                    // 源纹理
                    property real glowRadius: radiusSlider.value          // 发光半径
                    property vector3d glowColor: Qt.vector3d(             // 发光颜色
                                                     colorSlider.value,
                                                     1.0 - colorSlider.value,
                                                     0.5)
                    property real glowIntensity: intensitySlider.value    // 发光强度

                    fragmentShader: "qrc:/qt/qml/ShaderEffects/glow.frag.qsb"
                }
            }
        }

        // 控制参数：提供发光效果的实时调整
        Column {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            // 发光半径控制
            Row {
                spacing: 20
                Text {
                    text: "发光半径:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: radiusSlider
                    from: 0.001         // 最小半径
                    to: 0.02            // 最大半径
                    value: 0.005        // 默认半径
                    stepSize: 0.001     // 步长
                }
                Text {
                    text: radiusSlider.value.toFixed(3)
             anchors.verticalCenter: parent.verticalCenter
                }
            }

            // 发光强度控制
            Row {
                spacing: 20
                Text {
                    text: "发光强度:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: intensitySlider
                    from: 0             // 最小强度
                    to: 2               // 最大强度
                    value: 1            // 默认强度
                    stepSize: 0.1       // 步长
                }
                Text {
                    text: intensitySlider.value.toFixed(1)
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            // 发光颜色控制
            Row {
                spacing: 20
                Text {
                    text: "颜色变化:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Slider {
                    id: colorSlider
                    from: 0             // 红色主导
                    to: 1               // 绿色主导
                    value: 0.5          // 默认混合
                    stepSize: 0.1       // 步长
                }
                // 颜色预览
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
