/**************************************************************************
 * Copyright(C), 2025, OwenZhang
 * 模块名称:   Layout布局管理器示例
 * 文件名:     LayoutExample.qml
 * 模块功能:  
 *          - 展示RowLayout/ColumnLayout/GridLayout用法
 *          - 演示Layout属性控制布局
 *          - 展示响应式布局设计
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Qt Quick布局教程第4章示例
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版,创建文件,按编码规范重构
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Layouts

Window {
    id: root
    
    // 窗口属性
    width: 900
    height: 800
    visible: true
    title: qsTr("Layout 布局管理器示例")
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
            
            spacing: 30
            
            // 标题
            Text {
                text: qsTr("Layout 布局管理器示例")
                font {
                    pixelSize: 28
                    bold: true
                }
                color: "#333"
            }
            
            Text {
                text: qsTr("Layout 提供了更强大的布局功能,支持自动调整大小和对齐")
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 1. RowLayout 行布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("1. RowLayout 行布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 100
                    radius: 8
                    color: "white"
                    border {
                        color: "#e0e0e0"
                        width: 1
                    }
                    
                    RowLayout {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        
                        Rectangle {
                            Layout.preferredWidth: 100
                            Layout.fillHeight: true
                            radius: 5
                            color: "#2196F3"
                            
                            Text {
                                text: qsTr("固定宽度\n100px")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#4CAF50"
                            
                            Text {
                                text: qsTr("自动填充剩余宽度")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.fillHeight: true
                            radius: 5
                            color: "#FF9800"
                            
                            Text {
                                text: "80px"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Layout.fillWidth: true 自动填充剩余空间")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 2. ColumnLayout 列布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("2. ColumnLayout 列布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 300
                    height: 250
                    radius: 8
                    color: "white"
                    border {
                        color: "#e0e0e0"
                        width: 1
                    }
                    
                    ColumnLayout {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                            radius: 5
                            color: "#9C27B0"
                            
                            Text {
                                text: qsTr("标题区域 (固定高度 50px)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#E91E63"
                            
                            Text {
                                text: qsTr("内容区域\n(自动填充剩余高度)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 40
                            radius: 5
                            color: "#673AB7"
                            
                            Text {
                                text: qsTr("底部区域 (40px)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Layout.fillHeight: true 自动填充剩余高度")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 3. GridLayout 网格布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("3. GridLayout 网格布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "white"
                    border {
                        color: "#e0e0e0"
                        width: 1
                    }
                    
                    GridLayout {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        columns: 3
                        rowSpacing: 10
                        columnSpacing: 10
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#F44336"
                            
                            Text {
                                text: "1,1"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.columnSpan: 2
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#E91E63"
                            
                            Text {
                                text: qsTr("1,2-3 (跨2列)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.rowSpan: 2
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#9C27B0"
                            
                            Text {
                                text: qsTr("2-3,1\n(跨2行)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#673AB7"
                            
                            Text {
                                text: "2,2"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#3F51B5"
                            
                            Text {
                                text: "2,3"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#2196F3"
                            
                            Text {
                                text: "3,2"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#03A9F4"
                            
                            Text {
                                text: "3,3"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Layout.columnSpan 和 Layout.rowSpan 可以跨越多行或多列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 4. 对齐方式示例
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("4. 对齐方式示例")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    radius: 8
                    color: "white"
                    border {
                        color: "#e0e0e0"
                        width: 1
                    }
                    
                    RowLayout {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 15
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 60
                            Layout.alignment: Qt.AlignTop
                            radius: 5
                            color: "#00BCD4"
                            
                            Text {
                                text: qsTr("顶部\n对齐")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 60
                            Layout.alignment: Qt.AlignVCenter
                            radius: 5
                            color: "#009688"
                            
                            Text {
                                text: qsTr("垂直\n居中")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 60
                            Layout.alignment: Qt.AlignBottom
                            radius: 5
                            color: "#4CAF50"
                            
                            Text {
                                text: qsTr("底部\n对齐")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 5
                            color: "#8BC34A"
                            
                            Text {
                                text: qsTr("填充剩余空间")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Layout.alignment 控制元素在布局中的对齐方式")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 5. 响应式布局示例
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("5. 响应式布局示例")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "white"
                    border {
                        color: "#e0e0e0"
                        width: 1
                    }
                    
                    ColumnLayout {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        
                        // 顶部工具栏
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 40
                            
                            Rectangle {
                                Layout.preferredWidth: 60
                                Layout.fillHeight: true
                                radius: 5
                                color: "#FF5722"
                                
                                Text {
                                    text: qsTr("菜单")
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                            
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                radius: 5
                                color: "#FF7043"
                                
                                Text {
                                    text: qsTr("标题栏 (自适应宽度)")
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                            
                            Rectangle {
                                Layout.preferredWidth: 80
                                Layout.fillHeight: true
                                radius: 5
                                color: "#FF5722"
                                
                                Text {
                                    text: qsTr("设置")
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                        }
                        
                        // 主要内容区
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            spacing: 10
                            
                            Rectangle {
                                Layout.preferredWidth: 150
                                Layout.fillHeight: true
                                radius: 5
                                color: "#795548"
                                
                                Text {
                                    text: qsTr("侧边栏\n(固定宽度)")
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    horizontalAlignment: Text.AlignHCenter
                                }
                            }
                            
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                radius: 5
                                color: "#8D6E63"
                                
                                Text {
                                    text: qsTr("主要内容区域\n(自适应大小)")
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    horizontalAlignment: Text.AlignHCenter
                                }
                            }
                        }
                        
                        // 底部状态栏
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 30
                            radius: 5
                            color: "#6D4C41"
                            
                            Text {
                                text: qsTr("状态栏 (固定高度)")
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Layout 可以创建复杂的响应式界面,自动适应不同的窗口大小")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}