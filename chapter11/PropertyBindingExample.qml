/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   属性绑定机制示例
 * 文件名:     PropertyBindingExample.qml
 * 模块功能:  
 * 			- 演示简单属性绑定的工作原理
 * 			- 展示属性绑定的自动更新机制
 * 			- 演示通过交互控制属性绑定
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示属性绑定的基本概念
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    title: "属性绑定机制"
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 主控方块 - 作为绑定源
        Rectangle {
            id: master
            width: 200
            height: 100
            color: "#2196F3"
            
            Text {
                text: "主控方块\n宽度: " + master.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        // 跟随方块 - 绑定到主控方块的宽度
        Rectangle {
            id: slave
            // 属性绑定 - 自动跟随master的宽度变化
            width: master.width
            height: 100
            color: "#4CAF50"
            
            Text {
                text: "跟随方块\n宽度: " + slave.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        // 控制滑块 - 用于动态改变主控方块的宽度
        Row {
            spacing: 15
            
            Text {
                text: "调整宽度:"
                anchors.verticalCenter: parent.verticalCenter
            }
            
            // 滑块轨道
            Rectangle {
                width: 300
                height: 40
                color: "#f0f0f0"
                radius: 20
                
                // 滑块手柄
                Rectangle {
                    id: slider
                    width: 40
                    height: 40
                    radius: 20
                    color: "#FF9800"
                    x: 0
                    
                    // 滑块位置变化时更新主控方块宽度
                    onXChanged: {
                        var minWidth = 100
                        var maxWidth = 400
                        var ratio = x / (parent.width - width)
                        // 根据滑块位置计算并设置master宽度
                        master.width = minWidth + ratio * (maxWidth - minWidth)
                    }
                    
                    // 鼠标拖拽区域
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent        // 拖拽目标为滑块
                        drag.axis: Drag.XAxis      // 只允许水平拖拽
                        drag.minimumX: 0           // 最小X位置
                        drag.maximumX: parent.parent.width - parent.width  // 最大X位置
                    }
                }
            }
        }
    }
}