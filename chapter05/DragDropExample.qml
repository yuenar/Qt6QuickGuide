import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("拖拽操作示例")
    color: "#f0f0f0"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Text {
            text: "拖拽操作示例"
            font.pixelSize: 28
            font.bold: true
            color: "#333"
        }
        
        // 基本拖拽
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "1. 基本拖拽操作"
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
                
                Rectangle {
                    id: basicDragItem
                    width: 80
                    height: 80
                    color: "#2196F3"
                    radius: 8
                    x: 50
                    y: 60
                    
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
                            parent.scale = 1.1
                        }
                        
                        onReleased: {
                            parent.opacity = 1.0
                            parent.scale = 1.0
                        }
                    }
                }
                
                Text {
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.margins: 10
                    text: "可以在整个区域内自由拖拽"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
        
        // 限制拖拽范围
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "2. 限制拖拽范围"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            Row {
                spacing: 20
                
                // 水平拖拽
                Rectangle {
                    width: 300
                    height: 100
                    color: "#e8f5e9"
                    border.color: "#4CAF50"
                    border.width: 2
                    radius: 8
                    
                    Rectangle {
                        id: horizontalDragItem
                        width: 60
                        height: 60
                        color: "#4CAF50"
                        radius: 8
                        y: 20
                        x: 20
                        
                        Text {
                            text: "←→"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            drag.target: parent
                            drag.axis: Drag.XAxis
                            drag.minimumX: 0
                            drag.maximumX: parent.parent.width - parent.width
                        }
                    }
                    
                    Text {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 5
                        text: "仅水平拖拽"
                        font.pixelSize: 10
                        color: "#2E7D32"
                    }
                }
                
                // 垂直拖拽
                Rectangle {
                    width: 100
                    height: 200
                    color: "#fff3e0"
                    border.color: "#FF9800"
                    border.width: 2
                    radius: 8
                    
                    Rectangle {
                        id: verticalDragItem
                        width: 60
                        height: 60
                        color: "#FF9800"
                        radius: 8
                        x: 20
                        y: 20
                        
                        Text {
                            text: "↕"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            drag.target: parent
                            drag.axis: Drag.YAxis
                            drag.minimumY: 0
                            drag.maximumY: parent.parent.height - parent.width
                        }
                    }
                    
                    Text {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 5
                        text: "仅垂直\n拖拽"
                        font.pixelSize: 10
                        color: "#E65100"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }
        }
        
        // 拖拽到目标区域
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "3. 拖拽到目标区域"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            Row {
                spacing: 30
                
                // 源区域
                Rectangle {
                    width: 200
                    height: 150
                    color: "#f3e5f5"
                    border.color: "#9C27B0"
                    border.width: 2
                    radius: 8
                    
                    Text {
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.topMargin: 10
                        text: "源区域"
                        font.bold: true
                        color: "#7B1FA2"
                    }
                    
                    Grid {
                        anchors.centerIn: parent
                        columns: 3
                        spacing: 10
                        
                        Repeater {
                            model: 6
                            Rectangle {
                                width: 40
                                height: 40
                                color: "#9C27B0"
                                radius: 5
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    drag.target: parent
                                    
                                    onPressed: {
                                        parent.z = 100
                                        parent.opacity = 0.8
                                    }
                                    
                                    onReleased: {
                                        parent.z = 0
                                        parent.opacity = 1.0
                                        
                                        // 检查是否在目标区域内
                                        var targetArea = dropTarget
                                        var itemPos = parent.mapToItem(targetArea, 0, 0)
                                        
                                        if (itemPos.x >= 0 && itemPos.y >= 0 && 
                                            itemPos.x <= targetArea.width - parent.width &&
                                            itemPos.y <= targetArea.height - parent.height) {
                                            
                                            // 移动到目标区域
                                            var newPos = parent.mapToItem(targetArea.parent, parent.x, parent.y)
                                            parent.parent = targetArea
                                            parent.x = itemPos.x
                                            parent.y = itemPos.y
                                            
                                            console.log("项目 " + (index + 1) + " 已放置到目标区域")
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                
                // 目标区域
                Rectangle {
                    id: dropTarget
                    width: 200
                    height: 150
                    color: "#e1f5fe"
                    border.color: "#03A9F4"
                    border.width: 2
                    radius: 8
                    
                    Text {
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.topMargin: 10
                        text: "目标区域"
                        font.bold: true
                        color: "#0277BD"
                    }
                    
                    Text {
                        anchors.centerIn: parent
                        text: "将项目拖拽到这里"
                        color: "#0288D1"
                        font.pixelSize: 14
                        visible: children.length <= 1
                    }
                }
            }
        }
        
        // 回弹拖拽
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "4. 回弹拖拽效果"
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
                
                Repeater {
                    model: 3
                    
                    Rectangle {
                        width: 80
                        height: 80
                        color: Qt.hsla(index * 0.3, 0.7, 0.6, 1.0)
                        radius: 40
                        x: 100 + index * 120
                        y: 35
                        
                        property real originalX: x
                        property real originalY: y
                        
                        Text {
                            text: "弹性\n" + (index + 1)
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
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
                            anchors.fill: parent
                            drag.target: parent
                            
                            onPressed: {
                                parent.scale = 1.2
                            }
                            
                            onReleased: {
                                parent.scale = 1.0
                                parent.x = parent.originalX
                                parent.y = parent.originalY
                            }
                        }
                    }
                }
                
                Text {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 10
                    text: "拖拽后会自动回到原位置"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}