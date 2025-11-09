/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   MouseArea 鼠标交互示例
 * 文件名:     MouseAreaExample.qml
 * 模块功能:  
 *             - 展示MouseArea基本用法
 *             - 演示点击、悬停、拖拽等交互
 *             - 展示双击、长按、鼠标按钮检测
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      MouseArea组件的各种交互示例
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("MouseArea 鼠标交互示例")
    color: "white"
    
    Flickable {
        id: mainFlickable
        
        // 布局属性
        anchors.fill: parent
        contentHeight: mainColumn.height + 60
        
        Column {
            id: mainColumn
            
            // 布局属性
            anchors {
                left: parent.left
                right: parent.right
                margins: 30
            }
            spacing: 30
            
            Text {
                id: titleText
                text: "MouseArea 鼠标交互示例"
                
                // 字体属性
                font {
                    pixelSize: 24
                    bold: true
                }
                color: "#333"
            }
            
            // 基本点击
            Row {
                id: basicClickRow
                spacing: 30
                
                Rectangle {
                    id: clickCountRect
                    
                    // 自定义属性
                    property int clickCount: 0
                    
                    // 尺寸属性
                    width: 200
                    height: 80
                    
                    // 外观属性
                    color: clickCountMouseArea.pressed ? "#1976D2" : "#2196F3"
                    radius: 8
                    
                    Text {
                        id: clickCountText
                        text: "点击我\n点击次数: " + parent.clickCount
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignHCenter
                    }
                    
                    MouseArea {
                        id: clickCountMouseArea
                        anchors.fill: parent
                        
                        onClicked: {
                            parent.clickCount++
                            console.log("按钮被点击，总次数: " + parent.clickCount)
                        }
                    }
                }
                
                // 悬停效果
                Rectangle {
                    id: hoverRect
                    
                    // 尺寸属性
                    width: 200
                    height: 80
                    
                    // 外观属性
                    color: hoverMouseArea.containsMouse ? "#4CAF50" : "#66BB6A"
                    radius: 8
                    
                    Text {
                        id: hoverText
                        text: hoverMouseArea.containsMouse ? "鼠标在上面" : "悬停看看"
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        id: hoverMouseArea
                        anchors.fill: parent
                        hoverEnabled: true  // 启用悬停检测
                        
                        onEntered: {
                            console.log("鼠标进入")
                        }
                        
                        onExited: {
                            console.log("鼠标离开")
                        }
                    }
                }
            }
            
            // 拖拽功能
            Row {
                id: dragFunctionRow
                spacing: 30
                height: 200
                
                // 自由拖拽
                Rectangle {
                    id: freeDragBox
                    
                    // 尺寸属性
                    width: 100
                    height: 100
                    
                    // 位置属性
                    x: 0
                    y: 50
                    
                    // 外观属性
                    color: "#FF9800"
                    radius: 8
                    
                    Text {
                        id: freeDragText
                        text: "拖动我"
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.bold: true
                    }
                    
                    MouseArea {
                        id: freeDragMouseArea
                        anchors.fill: parent
                        
                        // 拖拽属性
                        drag {
                            target: parent
                            axis: Drag.XAndYAxis
                        }
                        
                        onPressed: {
                            parent.opacity = 0.7
                        }
                        
                        onReleased: {
                            parent.opacity = 1.0
                        }
                    }
                }
                
                // 水平拖拽
                Rectangle {
                    id: horizontalDragBox
                    
                    // 尺寸属性
                    width: 120
                    height: 60
                    
                    // 位置属性
                    x: 150
                    y: 70
                    
                    // 外观属性
                    color: "#4CAF50"
                    radius: 8
                    
                    Text {
                        id: horizontalDragText
                        text: "水平拖拽"
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.bold: true
                    }
                    
                    MouseArea {
                        id: horizontalDragMouseArea
                        anchors.fill: parent
                        
                        // 拖拽属性
                        drag {
                            target: parent
                            axis: Drag.XAxis
                            minimumX: 150
                            maximumX: 400
                        }
                    }
                }
                
                // 带回弹效果的拖拽
                Rectangle {
                    id: snapBackBox
                    
                    // 自定义属性
                    property real originalX: 300
                    property real originalY: 50
                    
                    // 尺寸属性
                    width: 100
                    height: 100
                    
                    // 位置属性
                    x: originalX
                    y: originalY
                    
                    // 外观属性
                    color: "#F44336"
                    radius: 50
                    
                    Text {
                        id: snapBackText
                        text: "回弹"
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.bold: true
                    }
                    
                    // 动画行为
                    Behavior on x {
                        NumberAnimation { 
                            duration: 500
                            easing.type: Easing.OutBack 
                        }
                    }
                    
                    Behavior on y {
                        NumberAnimation { 
                            duration: 500
                            easing.type: Easing.OutBack 
                        }
                    }
                    
                    MouseArea {
                        id: snapBackMouseArea
                        anchors.fill: parent
                        drag.target: parent
                        
                        onReleased: {
                            parent.x = parent.originalX
                            parent.y = parent.originalY
                        }
                    }
                }
            }
            
            // 双击和长按
            Row {
                id: doubleClickLongPressRow
                spacing: 30
                
                Rectangle {
                    id: doubleClickRect
                    
                    // 自定义属性
                    property int doubleClickCount: 0
                    
                    // 尺寸属性
                    width: 200
                    height: 80
                    
                    // 外观属性
                    color: "#9C27B0"
                    radius: 8
                    
                    Text {
                        id: doubleClickText
                        text: "双击计数: " + parent.doubleClickCount
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        id: doubleClickMouseArea
                        anchors.fill: parent
                        
                        onDoubleClicked: {
                            parent.doubleClickCount++
                        }
                    }
                }
                
                Rectangle {
                    id: longPressRect
                    
                    // 自定义属性
                    property bool longPressed: false
                    
                    // 尺寸属性
                    width: 200
                    height: 80
                    
                    // 外观属性
                    color: longPressMouseArea.pressed ? "#E64A19" : "#FF5722"
                    radius: 8
                    
                    Text {
                        id: longPressText
                        text: parent.longPressed ? "长按触发!" : "长按我"
                        
                        // 布局属性
                        anchors.centerIn: parent
                        
                        // 外观属性
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        id: longPressMouseArea
                        anchors.fill: parent
                        
                        onPressAndHold: {
                            parent.longPressed = true
                            longPressTimer.start()
                        }
                        
                        onReleased: {
                            if (!longPressTimer.running) {
                                parent.longPressed = false
                            }
                        }
                    }
                    
                    Timer {
                        id: longPressTimer
                        interval: 1000
                        
                        onTriggered: {
                            longPressRect.longPressed = false
                        }
                    }
                }
            }
            
            // 鼠标按钮检测
            Rectangle {
                id: mouseButtonDetectionContainer
                
                // 尺寸属性
                width: parent.width
                height: 120
                
                // 外观属性
                color: "#f5f5f5"
                radius: 8
                
                // 边框属性
                border {
                    color: "#e0e0e0"
                    width: 1
                }
                
                Column {
                    id: mouseButtonColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 20
                    }
                    spacing: 15
                    
                    Text {
                        id: mouseButtonTitle
                        text: "鼠标按钮检测"
                        
                        // 字体属性
                        font {
                            pixelSize: 18
                            bold: true
                        }
                        color: "#333"
                    }
                    
                    Rectangle {
                        id: buttonDetectionRect
                        
                        // 自定义属性
                        property string lastButton: "无"
                        
                        // 尺寸属性
                        width: 300
                        height: 60
                        
                        // 外观属性
                        color: "#607D8B"
                        radius: 8
                        
                        Text {
                            id: buttonDetectionText
                            text: "最后按下的按钮: " + parent.lastButton
                            
                            // 布局属性
                            anchors.centerIn: parent
                            
                            // 外观属性
                            color: "white"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            id: buttonDetectionMouseArea
                            anchors.fill: parent
                            acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                            
                            onClicked: function(mouse) {
                                if (mouse.button === Qt.LeftButton) {
                                    parent.lastButton = "左键"
                                } else if (mouse.button === Qt.RightButton) {
                                    parent.lastButton = "右键"
                                } else if (mouse.button === Qt.MiddleButton) {
                                    parent.lastButton = "中键"
                                }
                            }
                        }
                    }
                }
            }
            
            // 鼠标位置追踪
            Rectangle {
                id: mousePositionContainer
                
                // 尺寸属性
                width: parent.width
                height: 150
                
                // 外观属性
                color: "#f5f5f5"
                radius: 8
                
                // 边框属性
                border {
                    color: "#e0e0e0"
                    width: 1
                }
                
                Column {
                    id: mousePositionColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 20
                    }
                    spacing: 15
                    
                    Text {
                        id: mousePositionTitle
                        text: "鼠标位置追踪"
                        
                        // 字体属性
                        font {
                            pixelSize: 18
                            bold: true
                        }
                        color: "#333"
                    }
                    
                    Rectangle {
                        id: positionTrackingRect
                        
                        // 尺寸属性
                        width: parent.width - 40
                        height: 80
                        
                        // 外观属性
                        color: "#795548"
                        radius: 8
                        
                        Text {
                            id: positionText
                            text: "在这里移动鼠标"
                            
                            // 布局属性
                            anchors.centerIn: parent
                            
                            // 外观属性
                            color: "white"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            id: positionTrackingMouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            
                            onPositionChanged: function(mouse) {
                                positionText.text = "鼠标位置: X=" + Math.round(mouse.x) + 
                                                   ", Y=" + Math.round(mouse.y)
                            }
                            
                            onExited: {
                                positionText.text = "在这里移动鼠标"
                            }
                        }
                    }
                }
            }
        }
    }
}