/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   鼠标事件处理示例
 * 文件名:     MouseEventExample.qml
 * 模块功能:  
 * 			- 演示基本鼠标事件（单击、双击、长按）
 * 			- 演示鼠标按钮检测（左键、右键、中键）
 * 			- 演示鼠标悬停和位置追踪
 * 			- 演示鼠标滚轮事件
 * 			- 演示组合事件处理
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      演示MouseArea组件的各种鼠标事件处理方式
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("鼠标事件处理示例")
    color: "#f5f5f5"
    
    // 可滚动容器 - 当内容超出窗口高度时可以滚动
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60  // 内容高度
        
        // 主布局容器 - 垂直排列所有示例
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 30
            
            // 页面标题
            Text {
                text: "鼠标事件处理示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            // 基本鼠标事件示例 - 演示单击、双击、长按事件
            Column {
                spacing: 15
                width: parent.width
                
                // 章节标题
                Text {
                    text: "1. 基本鼠标事件"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                // 水平排列三个事件示例
                Row {
                    spacing: 20
                    
                    // 单击事件示例
                    Rectangle {
                        width: 150
                        height: 100
                        color: mouseArea1.pressed ? "#1976D2" : "#2196F3"  // 按下时变色
                        radius: 8
                        
                        property int clickCount: 0  // 单击计数器
                        
                        // 显示计数文字
                        Text {
                            text: "单击计数\n" + parent.clickCount
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        // 鼠标交互区域
                        MouseArea {
                            id: mouseArea1
                            anchors.fill: parent
                            
                            // 单击事件处理
                            onClicked: {
                                parent.clickCount++
                                console.log("单击事件，总计: " + parent.clickCount)
                            }
                            
                            // 按下事件处理
                            onPressed: {
                                console.log("鼠标按下")
                            }
                            
                            // 释放事件处理
                            onReleased: {
                                console.log("鼠标释放")
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 150
                        height: 100
                        color: "#4CAF50"
                        radius: 8
                        
                        property int doubleClickCount: 0
                        
                        Text {
                            text: "双击计数\n" + parent.doubleClickCount
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            
                            onDoubleClicked: {
                                parent.doubleClickCount++
                                console.log("双击事件，总计: " + parent.doubleClickCount)
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 150
                        height: 100
                        color: longPressArea.pressed ? "#E64A19" : "#FF5722"
                        radius: 8
                        
                        property bool longPressed: false
                        
                        Text {
                            text: parent.longPressed ? "长按触发!" : "长按测试"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            id: longPressArea
                            anchors.fill: parent
                            
                            onPressAndHold: {
                                parent.longPressed = true
                                console.log("长按事件触发")
                                resetTimer.start()
                            }
                        }
                        
                        Timer {
                            id: resetTimer
                            interval: 1500
                            onTriggered: {
                                parent.longPressed = false
                            }
                        }
                    }
                }
            }
            
            // 鼠标按钮检测
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "2. 鼠标按钮检测"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 400
                    height: 120
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 15
                        
                        Text {
                            text: "在下方区域点击不同的鼠标按钮"
                            font.pixelSize: 14
                            color: "#666"
                        }
                        
                        Rectangle {
                            width: parent.width - 40
                            height: 60
                            color: "#9C27B0"
                            radius: 5
                            
                            property string lastButton: "无"
                            property string buttonInfo: ""
                            
                            Text {
                                text: "最后按下: " + parent.lastButton + "\n" + parent.buttonInfo
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                                
                                onClicked: function(mouse) {
                                    if (mouse.button === Qt.LeftButton) {
                                        parent.lastButton = "左键"
                                        parent.buttonInfo = "位置: (" + Math.round(mouse.x) + ", " + Math.round(mouse.y) + ")"
                                    } else if (mouse.button === Qt.RightButton) {
                                        parent.lastButton = "右键"
                                        parent.buttonInfo = "右键菜单位置"
                                    } else if (mouse.button === Qt.MiddleButton) {
                                        parent.lastButton = "中键"
                                        parent.buttonInfo = "滚轮点击"
                                    }
                                    console.log("按钮: " + parent.lastButton + ", 位置: " + mouse.x + ", " + mouse.y)
                                }
                            }
                        }
                    }
                }
            }
            
            // 鼠标悬停和位置追踪
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "3. 鼠标悬停和位置追踪"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 20
                    
                    Rectangle {
                        width: 200
                        height: 150
                        color: hoverArea.containsMouse ? "#66BB6A" : "#4CAF50"
                        radius: 8
                        
                        Text {
                            text: hoverArea.containsMouse ? "鼠标在上面" : "悬停测试"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            id: hoverArea
                            anchors.fill: parent
                            hoverEnabled: true
                            
                            onEntered: {
                                console.log("鼠标进入区域")
                            }
                            
                            onExited: {
                                console.log("鼠标离开区域")
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 250
                        height: 150
                        color: "#795548"
                        radius: 8
                        
                        Text {
                            id: positionText
                            text: "在这里移动鼠标\n查看坐标"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            
                            onPositionChanged: function(mouse) {
                                positionText.text = "鼠标位置:\nX: " + Math.round(mouse.x) + 
                                                   ", Y: " + Math.round(mouse.y)
                            }
                            
                            onExited: {
                                positionText.text = "在这里移动鼠标\n查看坐标"
                            }
                        }
                    }
                }
            }
            
            // 鼠标滚轮事件
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "4. 鼠标滚轮事件"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 400
                    height: 200
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 15
                        
                        Text {
                            text: "在下方区域使用鼠标滚轮"
                            font.pixelSize: 14
                            color: "#666"
                        }
                        
                        Rectangle {
                            width: parent.width - 40
                            height: 120
                            color: "#607D8B"
                            radius: 8
                            
                            property int wheelDelta: 0
                            property string wheelDirection: "无"
                            
                            Column {
                                anchors.centerIn: parent
                                spacing: 10
                                
                                Text {
                                    text: "滚轮方向: " + parent.wheelDirection
                                    color: "white"
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                
                                Text {
                                    text: "累计滚动: " + parent.wheelDelta
                                    color: "white"
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                
                                Rectangle {
                                    width: 100
                                    height: 20
                                    color: "#455A64"
                                    radius: 10
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    
                                    Rectangle {
                                        width: Math.abs(parent.parent.parent.wheelDelta) % 200
                                        height: parent.height
                                        color: parent.parent.parent.wheelDelta > 0 ? "#4CAF50" : "#F44336"
                                        radius: parent.radius
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                
                                onWheel: function(wheel) {
                                    parent.wheelDelta += wheel.angleDelta.y
                                    if (wheel.angleDelta.y > 0) {
                                        parent.wheelDirection = "向上"
                                    } else if (wheel.angleDelta.y < 0) {
                                        parent.wheelDirection = "向下"
                                    }
                                    console.log("滚轮事件: " + wheel.angleDelta.y)
                                }
                            }
                        }
                    }
                }
            }
            
            // 组合事件处理
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "5. 组合事件处理"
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
                    
                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 20
                        color: "#E1BEE7"
                        radius: 8
                        
                        property string eventInfo: "等待事件..."
                        property color currentColor: "#E1BEE7"
                        
                        Text {
                            text: parent.eventInfo
                            anchors.centerIn: parent
                            color: "#4A148C"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            acceptedButtons: Qt.LeftButton | Qt.RightButton
                            
                            onEntered: {
                                parent.eventInfo = "鼠标进入"
                                parent.color = "#CE93D8"
                            }
                            
                            onExited: {
                                parent.eventInfo = "鼠标离开"
                                parent.color = "#E1BEE7"
                            }
                            
                            onPressed: function(mouse) {
                                if (mouse.button === Qt.LeftButton) {
                                    parent.eventInfo = "左键按下\n位置: (" + Math.round(mouse.x) + ", " + Math.round(mouse.y) + ")"
                                    parent.color = "#AB47BC"
                                } else if (mouse.button === Qt.RightButton) {
                                    parent.eventInfo = "右键按下\n位置: (" + Math.round(mouse.x) + ", " + Math.round(mouse.y) + ")"
                                    parent.color = "#8E24AA"
                                }
                            }
                            
                            onReleased: {
                                parent.eventInfo = "鼠标释放"
                                parent.color = "#CE93D8"
                            }
                            
                            onPositionChanged: function(mouse) {
                                if (pressed) {
                                    parent.eventInfo = "拖拽中...\n位置: (" + Math.round(mouse.x) + ", " + Math.round(mouse.y) + ")"
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "这个区域演示了多种鼠标事件的组合处理"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}