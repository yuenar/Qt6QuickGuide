import QtQuick
import QtQuick.Window
import QtQuick.Layouts

Window {
    width: 900
    height: 800
    visible: true
    title: qsTr("Layout 布局管理器示例")
    color: "#f5f5f5"
    
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60
        
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 30
            
            Text {
                text: "Layout 布局管理器示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            Text {
                text: "Layout 提供了更强大的布局功能，支持自动调整大小和对齐"
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // RowLayout 示例
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "1. RowLayout 行布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 100
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10
                        
                        Rectangle {
                            Layout.preferredWidth: 100
                            Layout.fillHeight: true
                            color: "#2196F3"
                            radius: 5
                            
                            Text {
                                text: "固定宽度\n100px"
                                anchors.centerIn: parent
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#4CAF50"
                            radius: 5
                            
                            Text {
                                text: "自动填充剩余宽度"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.fillHeight: true
                            color: "#FF9800"
                            radius: 5
                            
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
                    text: "Layout.fillWidth: true 自动填充剩余空间"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // ColumnLayout 示例
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "2. ColumnLayout 列布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 300
                    height: 250
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                            color: "#9C27B0"
                            radius: 5
                            
                            Text {
                                text: "标题区域 (固定高度 50px)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#E91E63"
                            radius: 5
                            
                            Text {
                                text: "内容区域\n(自动填充剩余高度)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 40
                            color: "#673AB7"
                            radius: 5
                            
                            Text {
                                text: "底部区域 (40px)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "Layout.fillHeight: true 自动填充剩余高度"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // GridLayout 示例
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "3. GridLayout 网格布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    GridLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        columns: 3
                        rowSpacing: 10
                        columnSpacing: 10
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#F44336"
                            radius: 5
                            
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
                            color: "#E91E63"
                            radius: 5
                            
                            Text {
                                text: "1,2-3 (跨2列)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                        
                        Rectangle {
                            Layout.rowSpan: 2
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#9C27B0"
                            radius: 5
                            
                            Text {
                                text: "2-3,1\n(跨2行)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#673AB7"
                            radius: 5
                            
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
                            color: "#3F51B5"
                            radius: 5
                            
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
                            color: "#2196F3"
                            radius: 5
                            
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
                            color: "#03A9F4"
                            radius: 5
                            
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
                    text: "Layout.columnSpan 和 Layout.rowSpan 可以跨越多行或多列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 对齐方式示例
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "4. 对齐方式示例"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        Rectangle {
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 60
                            Layout.alignment: Qt.AlignTop
                            color: "#00BCD4"
                            radius: 5
                            
                            Text {
                                text: "顶部\n对齐"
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
                            color: "#009688"
                            radius: 5
                            
                            Text {
                                text: "垂直\n居中"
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
                            color: "#4CAF50"
                            radius: 5
                            
                            Text {
                                text: "底部\n对齐"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            color: "#8BC34A"
                            radius: 5
                            
                            Text {
                                text: "填充剩余空间"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "Layout.alignment 控制元素在布局中的对齐方式"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 响应式布局示例
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "5. 响应式布局示例"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10
                        
                        // 顶部工具栏
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 40
                            
                            Rectangle {
                                Layout.preferredWidth: 60
                                Layout.fillHeight: true
                                color: "#FF5722"
                                radius: 5
                                
                                Text {
                                    text: "菜单"
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                            
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                color: "#FF7043"
                                radius: 5
                                
                                Text {
                                    text: "标题栏 (自适应宽度)"
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                            
                            Rectangle {
                                Layout.preferredWidth: 80
                                Layout.fillHeight: true
                                color: "#FF5722"
                                radius: 5
                                
                                Text {
                                    text: "设置"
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
                                color: "#795548"
                                radius: 5
                                
                                Text {
                                    text: "侧边栏\n(固定宽度)"
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    horizontalAlignment: Text.AlignHCenter
                                }
                            }
                            
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                color: "#8D6E63"
                                radius: 5
                                
                                Text {
                                    text: "主要内容区域\n(自适应大小)"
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
                            color: "#6D4C41"
                            radius: 5
                            
                            Text {
                                text: "状态栏 (固定高度)"
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "Layout 可以创建复杂的响应式界面，自动适应不同的窗口大小"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}