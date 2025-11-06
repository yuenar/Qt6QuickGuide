import QtQuick
import QtQuick.Window

Window {
    id: root
    width: 900
    height: 700
    visible: true
    title: qsTr("Anchor 锚点布局示例")
    color: "#f5f5f5"
    
    // 标题栏
    Rectangle {
        id: header
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 60
        color: "#2196F3"
        
        Text {
            text: "Anchor 锚点布局示例"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 20
            font.bold: true
        }
    }
    
    // 左侧边栏
    Rectangle {
        id: sidebar
        anchors.left: parent.left
        anchors.top: header.bottom
        anchors.bottom: footer.top
        width: 200
        color: "#424242"
        
        Column {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 5
            
            Text {
                text: "导航菜单"
                color: "white"
                font.pixelSize: 16
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
                bottomPadding: 10
            }
            
            Repeater {
                model: ["首页", "设置", "关于", "帮助"]
                Rectangle {
                    width: parent.width - 20
                    height: 40
                    color: mouseArea.containsMouse ? "#616161" : "transparent"
                    radius: 5
                    
                    Text {
                        text: modelData
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        anchors.verticalCenter: parent.verticalCenter
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            console.log("点击了: " + modelData)
                        }
                    }
                }
            }
        }
    }
    
    // 主内容区域
    Rectangle {
        id: mainContent
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.top: header.bottom
        anchors.bottom: footer.top
        color: "white"
        
        Flickable {
            anchors.fill: parent
            anchors.margins: 20
            contentHeight: contentColumn.height
            
            Column {
                id: contentColumn
                width: parent.width
                spacing: 30
                
                // 居中示例
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "#e3f2fd"
                    radius: 8
                    
                    Text {
                        text: "1. 居中对齐示例"
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.margins: 15
                        font.pixelSize: 16
                        font.bold: true
                        color: "#1976D2"
                    }
                    
                    Rectangle {
                        id: centerBox
                        width: 100
                        height: 100
                        color: "#2196F3"
                        radius: 10
                        anchors.centerIn: parent
                        
                        Text {
                            text: "居中"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    Text {
                        text: "anchors.centerIn: parent"
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 10
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
                
                // 相对定位示例
                Rectangle {
                    width: parent.width
                    height: 250
                    color: "#e8f5e9"
                    radius: 8
                    
                    Text {
                        text: "2. 相对定位示例"
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.margins: 15
                        font.pixelSize: 16
                        font.bold: true
                        color: "#388E3C"
                    }
                    
                    Rectangle {
                        id: centerRef
                        width: 80
                        height: 80
                        color: "#4CAF50"
                        radius: 8
                        anchors.centerIn: parent
                        
                        Text {
                            text: "中心"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 右侧
                    Rectangle {
                        width: 70
                        height: 70
                        color: "#66BB6A"
                        radius: 8
                        anchors.left: centerRef.right
                        anchors.leftMargin: 15
                        anchors.verticalCenter: centerRef.verticalCenter
                        
                        Text {
                            text: "右"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 左侧
                    Rectangle {
                        width: 70
                        height: 70
                        color: "#66BB6A"
                        radius: 8
                        anchors.right: centerRef.left
                        anchors.rightMargin: 15
                        anchors.verticalCenter: centerRef.verticalCenter
                        
                        Text {
                            text: "左"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 下方
                    Rectangle {
                        width: 70
                        height: 70
                        color: "#66BB6A"
                        radius: 8
                        anchors.top: centerRef.bottom
                        anchors.topMargin: 15
                        anchors.horizontalCenter: centerRef.horizontalCenter
                        
                        Text {
                            text: "下"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 上方
                    Rectangle {
                        width: 70
                        height: 70
                        color: "#66BB6A"
                        radius: 8
                        anchors.bottom: centerRef.top
                        anchors.bottomMargin: 15
                        anchors.horizontalCenter: centerRef.horizontalCenter
                        
                        Text {
                            text: "上"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                }
                
                // 填充示例
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "#fff3e0"
                    radius: 8
                    
                    Text {
                        text: "3. 填充布局示例"
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.margins: 15
                        font.pixelSize: 16
                        font.bold: true
                        color: "#F57C00"
                    }
                    
                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 40
                        color: "#FF9800"
                        radius: 8
                        
                        Text {
                            text: "anchors.fill: parent\nanchors.margins: 40"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                }
                
                // 边距示例
                Rectangle {
                    width: parent.width
                    height: 250
                    color: "#f3e5f5"
                    radius: 8
                    
                    Text {
                        text: "4. 不同边距示例"
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.margins: 15
                        font.pixelSize: 16
                        font.bold: true
                        color: "#7B1FA2"
                    }
                    
                    Rectangle {
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 30
                        anchors.topMargin: 50
                        width: 100
                        height: 60
                        color: "#9C27B0"
                        radius: 5
                        
                        Text {
                            text: "左上\nmargin"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                    
                    Rectangle {
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        anchors.rightMargin: 30
                        anchors.bottomMargin: 30
                        width: 100
                        height: 60
                        color: "#9C27B0"
                        radius: 5
                        
                    Text {
                            text: "右下\nmargin"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                    
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        width: 120
                        height: 60
                        color: "#9C27B0"
                        radius: 5
                        
                        Text {
                            text: "中心位置"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                }
                
                // 复杂布局示例
                Rectangle {
                    width: parent.width
                    height: 300
                    color: "#e1f5fe"
                    radius: 8
                    
                    Text {
                        text: "5. 复杂布局示例"
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.margins: 15
                        font.pixelSize: 16
                        font.bold: true
                        color: "#0277BD"
                    }
                    
                    // 顶部工具栏
                    Rectangle {
                        id: toolbar
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 20
                        height: 50
                        color: "#03A9F4"
                        radius: 5
                        
                        Row {
                            anchors.left: parent.left
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.leftMargin: 15
                            spacing: 10
                            
                            Repeater {
                                model: ["文件", "编辑", "查看"]
                                Text {
                                    text: modelData
                                    color: "white"
                                    font.pixelSize: 14
                                }
                            }
                        }
                        
                        Text {
                            text: "工具栏"
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.rightMargin: 15
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 左侧面板
                  Rectangle {
                        id: leftPanel
                        anchors.left: parent.left
                        anchors.top: toolbar.bottom
                        anchors.bottom: statusBar.top
                        anchors.leftMargin: 20
                        anchors.topMargin: 10
                        anchors.bottomMargin: 10
                        width: 120
                        color: "#4FC3F7"
                        radius: 5
                        
                        Text {
                            text: "侧边栏"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 主要内容区
                    Rectangle {
                        anchors.left: leftPanel.right
                        anchors.right: parent.right
                        anchors.top: toolbar.bottom
                        anchors.bottom: statusBar.top
                        anchors.margins: 10
                        anchors.leftMargin: 10
                        anchors.rightMargin: 20
                        color: "#B3E5FC"
                        radius: 5
                        
                        Text {
                            text: "主要内容区域\n使用锚点可以创建\n复杂的响应式布局"
                            anchors.centerIn: parent
                            color: "#01579B"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                    
                    // 状态栏
                    Rectangle {
                        id: statusBar
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        anchors.margins: 20
                        height: 30
                        color: "#0288D1"
                        radius: 5
                        
                        Text {
                            text: "状态栏 - 准备就绪"
                            anchors.left: parent.left
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.leftMargin: 15
                            color: "white"
                            font.pixelSize: 12
                        }
                    }
                }
            }
        }
    }
    
    // 底部状态栏
    Rectangle {
        id: footer
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 40
        color: "#757575"
        
        Text {
            text: "锚点布局可以创建灵活的响应式界面"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 14
        }
    }
}