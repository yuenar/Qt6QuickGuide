/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   3D变换示例
 * 文件名:     Transform3D.qml
 * 模块功能:  
 *             - 演示Qt Quick中的3D变换功能
 *             - 实现立方体的多轴旋转动画
 *             - 提供交互式的旋转控制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      3D变换演示应用，展示Qt Quick的3D变换能力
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
    title: "3D变换示例"
    
    // 主背景
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        // 3D对象容器：居中显示立方体
        Item {
            anchors.centerIn: parent
            width: 200
            height: 200
            
            // 3D立方体：应用多重旋转变换
            Rectangle {
                id: cube
                anchors.fill: parent
                color: "#4CAF50"
                border.color: "#2E7D32"
                border.width: 2
                
                // 3D变换：X轴和Y轴旋转
                transform: [
                    Rotation {
                        id: rotationX
                        axis { x: 1; y: 0; z: 0 }    // X轴旋转
                        angle: 0
                    },
                    Rotation {
                        id: rotationY
                        axis { x: 0; y: 1; z: 0 }    // Y轴旋转
                        angle: 0
                    }
                ]
                
                // 立方体标签
                Text {
                    anchors.centerIn: parent
                    text: "3D立方体"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                // 自动旋转动画：同时进行X轴和Y轴旋转
                SequentialAnimation on transform {
                    running: true
                    loops: Animation.Infinite
                    
                    // 并行动画：同时执行多个旋转
                    ParallelAnimation {
                        // X轴旋转动画
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 0
                            to: 360
                            duration: 3000        // 3秒完成一圈
                        }
                        // Y轴旋转动画
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 0
                            to: 360
                            duration: 2000        // 2秒完成一圈
                        }
                    }
                }
            }
        }
        
        // 控制面板：右侧的旋转控制器
        Column {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            spacing: 10
            
            // 控制面板标题
            Text {
                text: "3D变换控制"
                font.pixelSize: 18
                font.bold: true
            }
            
            // X轴旋转滑块：手动控制X轴旋转角度
            Slider {
                id: xRotationSlider
                width: 200
                from: 0
                to: 360
                value: 0
                onValueChanged: rotationX.angle = value
            }
            
            // X轴旋转角度显示
            Text {
                text: "X轴旋转: " + Math.round(xRotationSlider.value) + "°"
            }
            
            // Y轴旋转滑块：手动控制Y轴旋转角度
            Slider {
                id: yRotationSlider
                width: 200
                from: 0
                to: 360
                value: 0
                onValueChanged: rotationY.angle = value
            }
            
            // Y轴旋转角度显示
            Text {
                text: "Y轴旋转: " + Math.round(yRotationSlider.value) + "°"
            }
        }
    }
}