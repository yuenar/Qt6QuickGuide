/**************************************************************************
 * Copyright(C), 2025, BNE
 * 模块名称:   Grid网格布局示例
 * 文件名:     GridExample.qml
 * 模块功能:  
 *          - 展示Grid布局的基本用法
 *          - 演示不同列数和间距
 *          - 展示图标网格和动态网格
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Qt Quick布局教程第4章示例
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-06
 *    修改内容: 初版,创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: root
    
    // 窗口属性
    width: 900
    height: 800
    visible: true
    title: qsTr("Grid 网格布局示例")
    color: "#f5f5f5"
    
    Flickable {
        anchors.fill: parent
        contentHeight: mainColumn.height + 60
        
        Column {
            id: mainColumn
            
            anchors {
                left: parent.left
                right: parent.right
                margins: 30
            }
            
            spacing: 40
            
            // 标题
            Text {
                text: qsTr("Grid 网格布局示例")
                font {
                    pixelSize: 28
                    bold: true
                }
                color: "#333"
            }
            
            // 1. 基本网格(4列)
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("1. 基本网格布局 (4列)")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 4
                    spacing: 10
                    
                    Repeater {
                        model: 12
                        
                        Rectangle {
                            width: 70
                            height: 70
                            radius: 5
                            color: "#2196F3"
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font {
                                    pixelSize: 20
                                    bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("columns: 4, spacing: 10 - 固定4列,统一间距")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 2. 自定义行列间距
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("2. 自定义行列间距")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 3
                    rows: 3
                    rowSpacing: 20
                    columnSpacing: 30
                    
                    Repeater {
                        model: 9
                        
                        Rectangle {
                            width: 80
                            height: 60
                            radius: 8
                            color: "#4CAF50"
                            
                            Text {
                                text: qsTr("格子\n%1").arg(index + 1)
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("rowSpacing: 20, columnSpacing: 30 - 不同的行列间距")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 3. 垂直流向布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("3. 垂直流向布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 5
                    spacing: 10
                    flow: Grid.TopToBottom
                    
                    Repeater {
                        model: 10
                        
                        Rectangle {
                            width: 50
                            height: 50
                            radius: 25
                            color: "#FF9800"
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("flow: Grid.TopToBottom - 先填充第一列,再填充第二列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 4. 不同大小的网格项
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("4. 不同大小的网格项")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 4
                    spacing: 15
                    
                    Repeater {
                        model: [
                            { text: qsTr("小"), width: 60, height: 60 },
                            { text: qsTr("宽"), width: 100, height: 60 },
                            { text: qsTr("高"), width: 60, height: 80 },
                            { text: qsTr("大"), width: 80, height: 80 },
                            { text: qsTr("中"), width: 70, height: 50 },
                            { text: qsTr("较大"), width: 90, height: 70 }
                        ]
                        
                        Rectangle {
                            width: modelData.width
                            height: modelData.height
                            radius: 5
                            color: "#9C27B0"
                            
                            Text {
                                text: modelData.text
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Grid 中的每个项目可以有不同的大小")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 5. 图标网格
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("5. 图标网格 (应用程序风格)")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 6
                    spacing: 20
                    
                    property var icons: ["📱", "💻", "🎵", "📷", "🎮", "📧", 
                                       "🌐", "📁", "📊", "⚙️", "🔒", "🗂️"]
                    property var colors: ["#F44336", "#E91E63", "#9C27B0", "#673AB7",
                                        "#3F51B5", "#2196F3", "#03A9F4", "#00BCD4",
                                        "#009688", "#4CAF50", "#8BC34A", "#CDDC39"]
                    
                    Repeater {
                        model: 12
                        
                        Rectangle {
                            width: 80
                            height: 80
                            radius: 15
                            color: parent.colors[index]
                            
                            Column {
                                anchors.centerIn: parent
                                spacing: 5
                                
                                Text {
                                    text: parent.parent.parent.icons[index]
                                    font.pixelSize: 32
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                
                                Text {
                                    text: qsTr("应用%1").arg(index + 1)
                                    color: "white"
                                    font {
                                        pixelSize: 10
                                        bold: true
                                    }
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: console.log("点击了应用", index + 1)
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("模拟手机应用图标网格布局")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 6. 动态网格
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("6. 动态网格")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Text {
                        text: qsTr("列数:")
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 14
                    }
                    
                    Repeater {
                        model: [2, 3, 4, 5, 6]
                        
                        Rectangle {
                            width: 30
                            height: 30
                            radius: 5
                            color: dynamicGrid.columns === modelData ? "#2196F3" : "#e0e0e0"
                            
                            Text {
                                text: modelData
                                anchors.centerIn: parent
                                color: parent.color === "#2196F3" ? "white" : "#666"
                                font.bold: true
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: dynamicGrid.columns = modelData
                            }
                        }
                    }
                }
                
                Grid {
                    id: dynamicGrid
                    
                    columns: 4
                    spacing: 8
                    
                    Repeater {
                        model: 24
                        
                        Rectangle {
                            width: 40
                            height: 40
                            radius: 3
                            color: "#607D8B"
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font {
                                    pixelSize: 12
                                    bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("点击上方数字可以动态改变网格的列数")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}