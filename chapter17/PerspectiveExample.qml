/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   透视变换示例
 * 文件名:     PerspectiveExample.qml
 * 模块功能:  
 *             - 演示透视变换的实现方法
 *             - 提供旋转角度和缩放比例的交互控制
 *             - 展示透视效果的动画演示
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      透视变换演示，展示Qt Quick的透视效果实现
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "透视变换示例"
    
    // 主背景
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 50
            
            // 透视变换演示区域
            Item {
                width: 400
                height: 200
                
                // 透视矩形：应用透视变换的主要元素
                Rectangle {
                    id: perspectiveRect
                    anchors.centerIn: parent
                    width: 200
                    height: 100
                    color: "#FF5722"
                    border.color: "#D84315"
                    border.width: 2
                    
                    // 透视变换组合：旋转+缩放模拟透视效果
                    transform: [
                        // X轴旋转：创建透视的倾斜效果
                        Rotation {
                            id: perspectiveRotation
                            axis { x: 1; y: 0; z: 0 }
                            angle: 45
                            origin.x: perspectiveRect.width / 2
                            origin.y: perspectiveRect.height / 2
                        },
                        // Y轴缩放：增强透视的深度感
                        Scale {
                            id: perspectiveScale
                            xScale: 1.0
                            yScale: 0.7
                            origin.x: perspectiveRect.width / 2
                            origin.y: perspectiveRect.height / 2
                        }
                    ]
                    
                    // 矩形标签
                    Text {
                        anchors.centerIn: parent
                        text: "透视效果"
                        color: "white"
                        font.pixelSize: 16
                        font.bold: true
                    }
                    
                    // 透视动画：自动演示透视变换效果
                    SequentialAnimation on transform {
                        running: true
                        loops: Animation.Infinite
                        
                        // 第一阶段：向前倾斜并拉伸
                        ParallelAnimation {
                            NumberAnimation {
                                target: perspectiveRotation
                                property: "angle"
                                from: 45
                                to: -45
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                            NumberAnimation {
                                target: perspectiveScale
                                property: "yScale"
                                from: 0.7
                                to: 1.2
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                        }
                        
                        // 第二阶段：向后倾斜并压缩
                        ParallelAnimation {
                            NumberAnimation {
                                target: perspectiveRotation
                                property: "angle"
                                from: -45
                                to: 45
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                            NumberAnimation {
                                target: perspectiveScale
                                property: "yScale"
                                from: 1.2
                                to: 0.7
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                        }
                    }
                }
            }
            
            // 交互控制面板：手动调节透视参数
            Rectangle {
                width: 400
                height: 150
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    // 控制面板标题
                    Text {
                        text: "透视变换控制"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    // 控制滑块区域
                    Row {
                        spacing: 20
                        
                        // 旋转角度控制
                        Column {
                            spacing: 5
                            Text {
                                text: "旋转角度: " + Math.round(rotationSlider.value) + "°"
                                font.pixelSize: 12
                            }
                            // 旋转角度滑块：控制X轴旋转
                            Slider {
                                id: rotationSlider
                                width: 150
                                from: -90
                                to: 90
                                value: 45
                                onValueChanged: perspectiveRotation.angle = value
                            }
                        }
                        
                        // Y轴缩放控制
                        Column {
                            spacing: 5
                            Text {
                                text: "Y轴缩放: " + scaleSlider.value.toFixed(2)
                                font.pixelSize: 12
                            }
                            // 缩放比例滑块：控制Y轴缩放
                            Slider {
                                id: scaleSlider
                                width: 150
                                from: 0.3
                                to: 1.5
                                value: 0.7
                                onValueChanged: perspectiveScale.yScale = value
                            }
                        }
                    }
                }
            }
        }
    }
}