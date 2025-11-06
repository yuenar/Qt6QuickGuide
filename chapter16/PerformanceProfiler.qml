import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PerformanceProfiler 1.0

ApplicationWindow {
    id: window
    width: 1000
    height: 700
    visible: true
    title: "第16章：性能分析工具"

    PerformanceMonitor {
        id: monitor
        monitoring: true
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "性能监控面板"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 20
            
            Switch {
                text: "启用监控"
                checked: monitor.monitoring
                onCheckedChanged: monitor.monitoring = checked
            }
            
            Button {
                text: "重置统计"
                onClicked: monitor.resetStats()
            }
        }

        GridLayout {
            columns: 2
            columnSpacing: 40
            rowSpacing: 20
            Layout.fillWidth: true

            // FPS监控
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        text: "FPS"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: monitor.fps.toString()
                        font.pixelSize: 36
                        color: monitor.fps > 50 ? "green" : monitor.fps > 30 ? "orange" : "red"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        width: 120
                        from: 0
                        to: 60
                        value: monitor.fps
                    }
                }
            }

            // CPU使用率
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        text: "CPU使用率"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: monitor.cpuUsage.toFixed(1) + "%"
                        font.pixelSize: 24
                        color: monitor.cpuUsage > 80 ? "red" : monitor.cpuUsage > 60 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        width: 120
                        from: 0
                        to: 100
                        value: monitor.cpuUsage
                    }
                }
            }

            // 内存使用
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        text: "内存使用"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: monitor.memoryUsage.toFixed(1) + " MB"
                        font.pixelSize: 20
                        color: monitor.memoryUsage > 200 ? "red" : monitor.memoryUsage > 100 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        width: 120
                        from: 0
                        to: 500
                        value: monitor.memoryUsage
                    }
                }
            }

            // 对象数量
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 150
                border.color: "lightgray"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.centerIn: parent
                    spacing: 10
                    
                    Text {
                        text: "对象数量"
                        font.pixelSize: 18
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: monitor.objectCount.toString()
                        font.pixelSize: 24
                        color: monitor.objectCount > 500 ? "red" : monitor.objectCount > 300 ? "orange" : "green"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    ProgressBar {
                        width: 120
                        from: 0
                        to: 1000
                        value: monitor.objectCount
                    }
                }
            }
        }

        Text {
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
