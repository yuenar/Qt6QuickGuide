import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 800
    visible: true
    title: qsTr("Grid 网格布局示例")
    color: "#f5f5f5"
    
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60
        
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 40
            
            Text {
                text: "Grid 网格布局示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            // 基本网格（自动列数）
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "1. 基本网格布局 (4列)"
                    font.pixelSize: 18
                    font.bold: true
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
                            color: "#2196F3"
                            radius: 5
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "columns: 4, spacing: 10 - 固定4列，统一间距"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 自定义行列间距
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "2. 自定义行列间距"
                    font.pixelSize: 18
                    font.bold: true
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
                            color: "#4CAF50"
                            radius: 8
                            
                            Text {
                                text: "格子\n" + (index + 1)
                                anchors.centerIn: parent
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "rowSpacing: 20, columnSpacing: 30 - 不同的行列间距"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 流式布局（Flow 方向）
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "3. 垂直流向布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 5
                    spacing: 10
                    flow: Grid.TopToBottom  // 从上到下填充
                    
                    Repeater {
                        model: 10
                        Rectangle {
                            width: 50
                            height: 50
                            color: "#FF9800"
                            radius: 25
                            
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
                    text: "flow: Grid.TopToBottom - 先填充第一列，再填充第二列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 不同大小的网格项
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "4. 不同大小的网格项"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 4
                    spacing: 15
                    
                    Rectangle {
                        width: 60; height: 60; color: "#9C27B0"; radius: 5
                        Text { text: "小"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle {
                        width: 100; height: 60; color: "#9C27B0"; radius: 5
                        Text { text: "宽"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle {
                        width: 60; height: 80; color: "#9C27B0"; radius: 5
                        Text { text: "高"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle {
                        width: 80; height: 80; color: "#9C27B0"; radius: 5
                        Text { text: "大"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle {
                        width: 70; height: 50; color: "#9C27B0"; radius: 5
                        Text { text: "中"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle {
                        width: 90; height: 70; color: "#9C27B0"; radius: 5
                        Text { text: "较大"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                }
                
                Text {
                    text: "Grid 中的每个项目可以有不同的大小"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 图标网格
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "5. 图标网格 (应用程序风格)"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Grid {
                    columns: 6
                    spacing: 20
                    
                    property var icons: ["📱", "💻", "🎵", "📷", "🎮", "📧", 
                                       "🌐", "📝", "📊", "⚙️", "🔒", "🗂️"]
                    property var colors: ["#F44336", "#E91E63", "#9C27B0", "#673AB7",
                                        "#3F51B5", "#2196F3", "#03A9F4", "#00BCD4",
                                        "#009688", "#4CAF50", "#8BC34A", "#CDDC39"]
                    
                    Repeater {
                        model: 12
                        
                        Rectangle {
                            width: 80
                            height: 80
                            color: parent.colors[index]
                            radius: 15
                            
                            Column {
                                anchors.centerIn: parent
                                spacing: 5
                                
                                Text {
                                    text: parent.parent.icons[index]
                                    font.pixelSize: 32
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                
                                Text {
                                    text: "应用" + (index + 1)
                                    color: "white"
                                    font.pixelSize: 10
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    console.log("点击了应用 " + (index + 1))
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "模拟手机应用图标网格布局"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 动态网格
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "6. 动态网格"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Text {
                        text: "列数:"
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 14
                    }
                    
                    Repeater {
                        model: [2, 3, 4, 5, 6]
                        
                        Rectangle {
                            width: 30
                            height: 30
                            color: dynamicGrid.columns === modelData ? "#2196F3" : "#e0e0e0"
                            radius: 5
                            
                            Text {
                                text: modelData
                                anchors.centerIn: parent
                                color: parent.color === "#2196F3" ? "white" : "#666"
                                font.bold: true
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    dynamicGrid.columns = modelData
                                }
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
                            color: "#607D8B"
                            radius: 3
                                                      Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 12
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: "点击上方数字可以动态改变网格的列数"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}