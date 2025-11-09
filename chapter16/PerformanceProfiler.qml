/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   性能分析工具页面
 * 文件名:     PerformanceProfiler.qml
 * 模块功能:  
 * 			- 实时监控应用性能指标
 * 			- 显示FPS、CPU、内存使用情况
 * 			- 提供性能优化建议
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      提供全面的性能监控和分析功能
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PerformanceProfiler 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 1000
    height: 700
    visible: true
    title: "第16章：性能分析工具"

    PerformanceMonitor {
        id: monitor
        
        // 性能监控器，默认启用监控
        monitoring: true
    }

    ColumnLayout {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            // 标题文本
            text: "性能监控面板"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            // 控制面板
            Layout.fillWidth: true
            spacing: 20
            
            Switch {
                // 监控开关
                text: "启用监控"
                checked: monitor.monitoring
                onCheckedChanged: monitor.monitoring = checked
            }
            
            Button {
                // 重置统计按钮
                text: "重置统计"
                onClicked: monitor.resetStats()
            }
        }

        GridLayout {
            // 性能指标显示网格
            columns: 2
            columnSpacing: 40
            rowSpacing: 20
            Layout.fillWidth: true

            Rectangle {
                // FPS监控卡片
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    // FPS显示内容
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        // FPS标签
                        text: "FPS"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        // FPS数值，根据值动态着色
                        text: monitor.fps.toString()
                        font.pixelSize: 36
                        color: monitor.fps > 50 ? "green" : monitor.fps > 30 ? "orange" : "red"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        // FPS进度条
                        width: 120
                        from: 0
                        to: 60
                        value: monitor.fps
                    }
                }
            }

            Rectangle {
                // CPU使用率监控卡片
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    // CPU使用率显示内容
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        // CPU使用率标签
                        text: "CPU使用率"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        // CPU使用率数值，根据值动态着色
                        text: monitor.cpuUsage.toFixed(1) + "%"
                        font.pixelSize: 24
                        color: monitor.cpuUsage > 80 ? "red" : monitor.cpuUsage > 60 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        // CPU使用率进度条
                        width: 120
                        from: 0
                        to: 100
                        value: monitor.cpuUsage
                    }
                }
            }

            Rectangle {
                // 内存使用监控卡片
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    // 内存使用显示内容
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        // 内存使用标签
                        text: "内存使用"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        // 内存使用数值，根据值动态着色
                        text: monitor.memoryUsage.toFixed(1) + " MB"
                        font.pixelSize: 20
                        color: monitor.memoryUsage > 200 ? "red" : monitor.memoryUsage > 100 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        // 内存使用进度条
                        width: 120
                        from: 0
                        to: 500
                        value: monitor.memoryUsage
                    }
                }
            }

            Rectangle {
                // 对象数量监控卡片
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    // 对象数量显示内容
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        // 对象数量标签
                        text: "对象数量"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        // 对象数量数值，根据值动态着色
                        text: monitor.objectCount.toString()
                        font.pixelSize: 24
                        color: monitor.objectCount > 500 ? "red" : monitor.objectCount > 300 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        // 对象数量进度条
                        width: 120
                        from: 0
                        to: 1000
                        value: monitor.objectCount
                    }
                }
            }
        }

        Text {
            // 性能优化建议
            text: "性能优化建议：\n" +
                  "• FPS低于30时检查渲染复杂度\n" +
                  "• CPU使用率过高时优化算法和绑定\n" +
                  "• 内存使用持续增长可能存在内存泄漏\n" +
                  "• 对象数量过多时考虑对象池模式"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
