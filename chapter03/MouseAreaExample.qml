import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("MouseArea 鼠标交互示例")
    color: "white"
    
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
                text: "MouseArea 鼠标交互示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
            }
            
            // 基本点击
            Row {
                spacing: 30
                
                Rectangle {
                    width: 200
                    height: 80
                    color: mouseArea1.pressed ? "#1976D2" : "#2196F3"
                    radius: 8
                    
                    property int clickCount: 0
                    
                    Text {
                        text: "点击我\n点击次数: " + parent.clickCount
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignHCenter
                    }
                    
                    MouseArea {
                        id: mouseArea1
                        anchors.fill: parent
                        onClicked: {
                            parent.clickCount++
                            console.log("按钮被点击，总次数: " + parent.clickCount)
                        }
                    }
                }
                
                // 悬停效果
                Rectangle {
                    width: 200
                    height: 80
                    color: mouseArea2.containsMouse ? "#4CAF50" : "#66BB6A"
                    radius: 8
                    
                    Text {
                        text: mouseArea2.containsMouse ? "鼠标在上面" : "悬停看看"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        id: mouseArea2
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
                spacing: 30
                height: 200
                
                // 自由拖拽
                Rectangle {
                    id: freeDragBox
                    width: 100
                    height: 100
                    color: "#FF9800"
                    radius: 8
                    x: 0
                    y: 50
                    
                    Text {
                        text: "拖动我"
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent
                        drag.axis: Drag.XAndYAxis
                        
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
                    width: 120
                    height: 60
                    color: "#4CAF50"
                    radius: 8
                    x: 150
                    y: 70
                    
                    Text {
                        text: "水平拖拽"
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent
                        drag.axis: Drag.XAxis
                        drag.minimumX: 150
                        drag.maximumX: 400
                    }
                }
                
                // 带回弹效果的拖拽
                Rectangle {
                    id: snapBackBox
                    width: 100
                    height: 100
                    color: "#F44336"
                    radius: 50
                    x: 300
                    y: 50
                    
                    property real originalX: 300
                    property real originalY: 50
                    
                    Text {
                        text: "回弹"
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                    }
                    
                    Behavior on x {
                        NumberAnimation { duration: 500; easing.type: Easing.OutBack }
                    }
                    
                    Behavior on y {
                        NumberAnimation { duration: 500; easing.type: Easing.OutBack }
                    }
                    
                    MouseArea {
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
                spacing: 30
                
                Rectangle {
                    width: 200
                    height: 80
                    color: "#9C27B0"
                    radius: 8
                    
                    property int doubleClickCount: 0
                    
                    Text {
                        text: "双击计数: " + parent.doubleClickCount
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onDoubleClicked: {
                            parent.doubleClickCount++
                        }
                    }
                }
                
                Rectangle {
                    width: 200
                    height: 80
                    color: longPressArea.pressed ? "#E64A19" : "#FF5722"
                    radius: 8
                    
                    property bool longPressed: false
                    
                    Text {
                        text: parent.longPressed ? "长按触发!" : "长按我"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    MouseArea {
                        id: longPressArea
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
                            parent.longPressed = false
                        }
                    }
                }
            }
            
            // 鼠标按钮检测
            Rectangle {
                width: parent.width
                height: 120
                color: "#f5f5f5"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    Text {
                        text: "鼠标按钮检测"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#333"
                    }
                    
                    Rectangle {
                        width: 300
                        height: 60
                        color: "#607D8B"
                        radius: 8
                        
                        property string lastButton: "无"
                        
                        Text {
                            text: "最后按下的按钮: " + parent.lastButton
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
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
                width: parent.width
                height: 150
                color: "#f5f5f5"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    Text {
                        text: "鼠标位置追踪"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#333"
                    }
                    
                    Rectangle {
                        width: parent.width - 40
                        height: 80
                        color: "#795548"
                        radius: 8
                        
                        Text {
                            id: posText
                            text: "在这里移动鼠标"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            
                            onPositionChanged: function(mouse) {
                                posText.text = "鼠标位置: X=" + Math.round(mouse.x) + 
                                               ", Y=" + Math.round(mouse.y)
                            }
                            
                            onExited: {
                                posText.text = "在这里移动鼠标"
                            }
                        }
                    }
                }
            }
        }
    }
}