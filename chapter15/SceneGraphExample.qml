/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   场景图机制演示页面
 * 文件名:     SceneGraphExample.qml
 * 模块功能:  
 * 			- 演示自定义场景图节点
 * 			- 展示GPU直接渲染优势
 * 			- 提供颜色控制交互
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      展示Qt Quick场景图的高性能渲染机制
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick 
import QtQuick.Controls 
import SceneGraphExample 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 800
    height: 600
    visible: true
    title: "第15章：场景图机制演示"

    Column {
        // 主布局容器，居中显示
        anchors.centerIn: parent
        spacing: 20

        Text {
            // 标题文本
            text: "自定义场景图节点演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        FastRect {
            id: fastRect
            
            // 自定义高性能矩形组件
            width: 200
            height: 100
            color: "red"
            
            SequentialAnimation {
                id: colorAnimation
                
                // 颜色循环动画
                running: true
                loops: Animation.Infinite
                
                // 红 -> 蓝 -> 绿 -> 红的颜色循环
                ColorAnimation { target: fastRect; property: "color"; to: "blue"; duration: 1000 }
                ColorAnimation { target: fastRect; property: "color"; to: "green"; duration: 1000 }
                ColorAnimation { target: fastRect; property: "color"; to: "red"; duration: 1000 }
            }
            
            RotationAnimation on rotation {
                // 旋转动画
                running: true
                loops: Animation.Infinite
                from: 0
                to: 360
                duration: 3000
            }
        }

        Row {
            // 颜色控制按钮组
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            
            Button {
                // 红色按钮
                text: "红色"
                onClicked: {
                    colorAnimation.stop()
                    fastRect.color = "red"
                }
            }
            
            Button {
                // 蓝色按钮
                text: "蓝色"
                onClicked: {
                    colorAnimation.stop()
                    fastRect.color = "blue"
                }
            }
            
            Button {
                // 绿色按钮
                text: "绿色"
                onClicked: {
                    colorAnimation.stop()
                    fastRect.color = "green"
                }
            }
        }

        Row {
            // 动画控制按钮组
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            
            Button {
                // 启动动画按钮
                text: "启动动画"
                onClicked: colorAnimation.start()
            }
            
            Button {
                // 停止动画按钮
                text: "停止动画"
                onClicked: colorAnimation.stop()
            }
        }

        Text {
            // 说明文本
            text: "场景图节点直接操作GPU，性能更高"
            font.pixelSize: 14
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}