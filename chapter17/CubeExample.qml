/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   3D立方体示例
 * 文件名:     CubeExample.qml
 * 模块功能:  
 *             - 演示3D立方体的创建和旋转动画
 *             - 展示3D变换的基本应用
 *             - 实现立方体的阴影效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      3D立方体旋转动画演示，展示Qt Quick中3D变换的基本用法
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
    title: "立方体示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        // 立方体容器
        Item {
            anchors.centerIn: parent
            width: 300
            height: 300
            
            // 3D立方体：通过旋转变换模拟3D效果
            Rectangle {
                id: cube
                anchors.centerIn: parent
                width: 150
                height: 150
                color: "#4CAF50"        // 绿色立方体
                border.color: "#2E7D32"
                border.width: 3
                
                // 3D变换：X轴和Y轴旋转
                transform: [
                    Rotation {
                        id: rotationX
                        axis { x: 1; y: 0; z: 0 }    // X轴旋转
                        angle: 30
                        origin.x: cube.width / 2
                        origin.y: cube.height / 2
                    },
                    Rotation {
                        id: rotationY
                        axis { x: 0; y: 1; z: 0 }    // Y轴旋转
                        angle: 45
                        origin.x: cube.width / 2
                        origin.y: cube.height / 2
                    }
                ]
                
                Text {
                    anchors.centerIn: parent
                    text: "3D立方体"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                // 阴影效果：模拟立方体在地面的投影
                Rectangle {
                    anchors.top: parent.bottom
                    anchors.left: parent.left
                    anchors.leftMargin: 20
                    anchors.topMargin: 10
                    width: parent.width
                    height: parent.height
                    color: "#80000000"      // 半透明黑色阴影
                    opacity: 0.3
                    // 90度X轴旋转模拟地面投影
                    transform: [
                        Rotation {
                            axis { x: 1; y: 0; z: 0 }
                            angle: 90
                        }
                    ]
                }
                
                // 连续旋转动画：创建3D旋转效果
                SequentialAnimation on transform {
                    running: true
                    loops: Animation.Infinite
                    
                    // 第一阶段：向前倾斜并旋转
                    ParallelAnimation {
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 30
                            to: 60
                            duration: 2000
                        }
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 45
                            to: 405        // 完整旋转一圈
                            duration: 4000
                        }
                    }
                    
                    // 第二阶段：回到初始角度
                    ParallelAnimation {
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 60
                            to: 30
                            duration: 2000
                        }
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 405
                            to: 45
                            duration: 4000
                        }
                    }
                }
            }
        }
        
        // 底部说明文字
        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.margins: 20
            text: "3D立方体旋转动画示例"
            font.pixelSize: 18
            color: "#666"
        }
    }
}