/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   任务视图组件
 * 文件名:     TaskView.qml
 * 模块功能:
 *             - 显示单个任务的状态和进度
 *             - 提供任务的开始和停止控制
 *             - 实现进度条的动态更新
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      任务视图组件，用于异步编程示例中的任务管理
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Item {
    id: root
    width: 400
    height: 80
    
    // 公共属性：任务的基本信息
    property alias taskName: nameText.text      // 任务名称
    property alias taskStatus: statusText.text  // 任务状态
    property alias taskProgress: progressBar.value // 任务进度
    
    // 信号：任务状态变化通知
    signal taskStarted()    // 任务开始信号
    signal taskStopped()    // 任务停止信号
    
    // 任务卡片：显示任务信息的容器
    Rectangle {
        anchors.fill: parent
        color: "#f9f9f9"
        border.color: "#e0e0e0"
        border.width: 1
        radius: 8
        
        // 左侧信息区域：任务名称、状态和进度
        Row {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 15
            spacing: 20
            
            // 任务名称显示
            Text {
                id: nameText
                text: "任务名称"
                font.pixelSize: 14
                font.bold: true
                width: 120
                anchors.verticalCenter: parent.verticalCenter
            }
            
            // 任务状态标签：根据状态显示不同颜色
            Rectangle {
                width: 80
                height: 24
                radius: 12
                // 状态颜色映射：不同状态对应不同颜色
                color: {
                    switch(statusText.text) {
                    case "等待中": return "#FFC107"    // 黄色
                    case "执行中": return "#2196F3"    // 蓝色
                    case "完成": return "#4CAF50"      // 绿色
                    case "失败": return "#F44336"      // 红色
                    default: return "#9E9E9E"          // 灰色
                    }
                }
                
                Text {
                    id: statusText
                    text: "等待中"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 12
                    font.bold: true
                }
            }
            
            // 进度条：显示任务执行进度
            Rectangle {
                id: progressBarContainer
                width: 120
                height: 8
                anchors.verticalCenter: parent.verticalCenter
                color: "#e0e0e0"
                radius: 4
                
                Rectangle {
                    id: progressFill
                    width: (progressBar.value / 100) * parent.width
                    height: parent.height
                    radius: 4
                    // 进度颜色：完成时绿色，进行中蓝色，未开始灰色
                    color: {
                        if (progressBar.value === 100) return "#4CAF50"      // 完成：绿色
                        else if (progressBar.value > 0) return "#2196F3"     // 进行中：蓝色
                        else return "#e0e0e0"                                // 未开始：灰色
                    }
                    
                    Behavior on width {
                        NumberAnimation { duration: 200 }
                    }
                }
                
                // 隐藏的ProgressBar用于数据绑定
                ProgressBar {
                    id: progressBar
                    visible: false
                    from: 0
                    to: 100
                    value: 0
                }
            }
            
            // 进度百分比文字：显示具体的进度数值
            Text {
                text: Math.round(progressBar.value) + "%"
                font.pixelSize: 12
                color: "#666"
                width: 40
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        // 右侧操作按钮：任务控制功能
        Row {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 15
            spacing: 10

            // 开始按钮：启动任务执行
            Button {
                text: "开始"
                width: 50
                height: 30
                enabled: statusText.text === "等待中"    // 只有等待中的任务可以开始
                onClicked: {
                    root.taskStarted()  // 发送任务开始信号
                }
            }

            // 停止按钮：停止任务执行
            Button {
                text: "停止"
                width: 50
                height: 30
                enabled: statusText.text === "执行中"    // 只有执行中的任务可以停止
                onClicked: {
                    root.taskStopped()  // 发送任务停止信号
                }
            }
        }
    }


    // 注意：任务执行逻辑现在由父组件AsyncExample.qml管理
    // 这里不再需要startTask函数，因为任务控制通过信号机制实现
}
