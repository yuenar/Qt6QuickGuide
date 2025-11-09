/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   波浪扭曲效果
 * 文件名:     WaveEffect.qml
 * 模块功能:  
 *             - 实现基于着色器的波浪扭曲效果
 *             - 提供振幅和频率的实时调节
 *             - 展示动态波浪动画
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      波浪效果演示，展示Qt Quick着色器的图像扭曲能力
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Item {
    // 主布局：垂直排列的效果展示
    Column {
        anchors.centerIn: parent
        spacing: 30

        // 标题文字
        Text {
            text: "波浪扭曲效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }

        // 对比展示：原始图像与波浪效果
        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter

            // 原始图像：作为对比参考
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

            // 波浪效果：应用着色器的图像扭曲
            Item {
                width: 200
                height: 150

                // 源图像：启用layer以便作为着色器纹理
                Rectangle {
                    id: waveSource
                    anchors.fill: parent
                    color: "lightcoral"
                    layer.enabled: true        // 启用图层渲染
                    layer.smooth: true         // 平滑渲染

                    Text {
                        anchors.centerIn: parent
                        text: "波浪效果"
                        font.pixelSize: 18
                        color: "white"
                    }
                }

                // 着色器效果：应用波浪扭曲
                ShaderEffect {
                    anchors.fill: parent
                    property variant source: waveSource            // 源纹理
                    property real time: 0                          // 时间参数（用于动画）
                    property real amplitude: amplitudeSlider.value // 波浪振幅
                    property real frequency: frequencySlider.value // 波浪频率

                    fragmentShader: "qrc:/qt/qml/ShaderEffects/wave.frag.qsb"

                    // 时间动画：驱动波浪的动态变化
                    NumberAnimation on time {
                        running: true
                        loops: Animation.Infinite
                        from: 0
                        to: 6.28                // 一个完整的波长周期
                        duration: 3000
                    }
                }
            }
        }

        // 控制面板：调节波浪效果参数
        Column {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            // 振幅控制：调节波浪的强度
            Row {
                spacing: 20
                Text {
                    text: "振幅:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                // 振幅滑块：控制波浪扭曲的强度
                Slider {
                    id: amplitudeSlider
                    from: 0
                    to: 0.1
                    value: 0.02
                    stepSize: 0.001
                }
                // 振幅数值显示
                Text {
                    text: amplitudeSlider.value.toFixed(3)
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            // 频率控制：调节波浪的密度
            Row {
                spacing: 20
                Text {
                    text: "频率:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                // 频率滑块：控制波浪的密集程度
                Slider {
                    id: frequencySlider
                    from: 1
                    to: 20
                    value: 10
                    stepSize: 0.5
                }
                // 频率数值显示
                Text {
                    text: frequencySlider.value.toFixed(1)
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
}
