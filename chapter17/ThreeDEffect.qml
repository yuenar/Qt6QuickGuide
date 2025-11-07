import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "3D变换效果示例"
    
    // 背景
    Rectangle {
        anchors.fill: parent
        color: "#2c3e50"
    }
    
    // 标题
    Text {
        text: "3D变换效果示例"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "white"
        style: Text.Outline
        styleColor: "black"
    }
    
    // 3D旋转卡片
    Item {
        id: cardContainer
        anchors.centerIn: parent
        width: 400
        height: 400
        
        Rectangle {
            id: card
            anchors.centerIn: parent
            width: 300
            height: 300
            color: "#3498db"
            radius: 15
            
            // 3D变换
            transform: [
                Rotation {
                    id: rotationX
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 1; y: 0; z: 0 }
                    angle: 0
                },
                Rotation {
                    id: rotationY
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 0; y: 1; z: 0 }
                    angle: 0
                },
                Scale {
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    xScale: 1.0
                    yScale: 1.0
                    zScale: 1.0
                }
            ]
            
            // 卡片内容
            Column {
                anchors.centerIn: parent
                spacing: 20
                
                Text {
                    text: "3D 旋转卡片"
                    font.pixelSize: 28
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "拖动鼠标旋转\n滚动缩放"
                    font.pixelSize: 14
                    color: "#ecf0f1"
                    anchors.horizontalCenter: parent.horizontalCenter
                    horizontalAlignment: Text.AlignHCenter
                }
                
                Row {
                    spacing: 20
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    Text {
                        text: "X: " + Math.round(rotationX.angle)
                        color: "white"
                        font.pixelSize: 12
                    }
                    
                    Text {
                        text: "Y: " + Math.round(rotationY.angle)
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
            
            // 阴影
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.bottom
                anchors.topMargin: 20
                width: parent.width * 0.8
                height: 20
                radius: 10
                color: "#000000"
                opacity: 0.3
                
                Behavior on opacity {
                    NumberAnimation { duration: 200 }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onEntered: parent.opacity = 0.6
                    onExited: parent.opacity = 0.3
                }
            }
        }
        
        // 鼠标控制
        MouseArea {
            anchors.fill: parent
            
            property real lastX: 0
            property real lastY: 0
            property real startX: 0
            property real startY: 0
            
            onPressed: (mouse) => {
                lastX = mouse.x
                lastY = mouse.y
                startX = rotationY.angle
                startY = rotationX.angle
            }
            
            onPositionChanged: (mouse) => {
                if (pressed) {
                    var dx = mouse.x - lastX
                    var dy = mouse.y - lastY
                    
                    rotationY.angle = startX + dx * 0.5
                    rotationX.angle = startY - dy * 0.5
                }
            }
            
            onWheel: (wheel) => {
                var scale = Math.max(0.5, Math.min(2.0, card.scale + wheel.angleDelta.y / 1000))
                card.scale = scale
            }
        }
    }
    
    // 控制面板
    Column {
        anchors.left: parent.left
        anchors.leftMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        // 旋转控制
        Column {
            spacing: 10
            
            Text {
                text: "旋转控制"
                color: "white"
                font.pixelSize: 16
                font.bold: true
            }
            
            Row {
                spacing: 10
                
                Button {
                    text: "X+"
                    onClicked: rotationX.angle += 15
                }
                
                Button {
                    text: "X-"
                    onClicked: rotationX.angle -= 15
                }
            }
            
            Row {
                spacing: 10
                
                Button {
                    text: "Y+"
                    onClicked: rotationY.angle += 15
                }
                
                Button {
                    text: "Y-"
                    onClicked: rotationY.angle -= 15
                }
            }
        }
        
        // 缩放控制
        Column {
            spacing: 10
            
            Text {
                text: "缩放控制"
                color: "white"
                font.pixelSize: 16
                font.bold: true
            }
            
            Row {
                spacing: 10
                
                Button {
                    text: "放大"
                    onClicked: card.scale = Math.min(2.0, card.scale + 0.1)
                }
                
                Button {
                    text: "缩小"
                    onClicked: card.scale = Math.max(0.5, card.scale - 0.1)
                }
            }
            
            Text {
                text: "缩放: " + (card.scale * 100).toFixed(0) + "%"
                color: "white"
                font.pixelSize: 12
            }
        }
        
        // 重置按钮
        Button {
            text: "重置"
            onClicked: {
                rotationX.angle = 0
                rotationY.angle = 0
                card.scale = 1.0
            }
        }
    }
    
    // 轮播效果演示
    Column {
        anchors.right: parent.right
        anchors.rightMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        Text {
            text: "3D轮播效果"
            color: "white"
            font.pixelSize: 16
            font.bold: true
        }
        
        Rectangle {
            width: 300
            height: 200
            color: "#34495e"
            radius: 10
            
            // 简化的3D轮播
            Item {
                anchors.fill: parent
                clip: true
                
                Repeater {
                    model: 5
                    
                    Item {
                        id: carouselItem
                        width: 200
                        height: 150
                        x: index * 180 - 360
                        y: 25
                        
                        Rectangle {
                            anchors.fill: parent
                            color: index % 2 === 0 ? "#e74c3c" : "#3498db"
                            radius: 10
                            
                            // 3D变换
                            transform: [
                                Rotation {
                                    origin.x: width / 2
                                    origin.y: height / 2
                                    axis { x: 0; y: 1; z: 0 }
                                    angle: Math.max(-60, Math.min(60, (x + width / 2 - 150) / 300 * 120))
                                },
                                Scale {
                                    origin.x: width / 2
                                    origin.y: height / 2
                                    xScale: 1.0 - Math.abs(x) / 600
                                    yScale: 1.0 - Math.abs(x) / 600
                                }
                            ]
                            
                            Text {
                                anchors.centerIn: parent
                                text: "卡片 " + (index + 1)
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                            }
                        }
                    }
                }
                
                // 滚动控制
                MouseArea {
                    anchors.fill: parent
                    property real pressedX: 0
                    
                    onPressed: (mouse) => {
                        pressedX = mouse.x
                    }
                    
                    onPositionChanged: (mouse) => {
                        if (pressed) {
                            var dx = mouse.x - pressedX
                            pressedX = mouse.x
                            
                            var carousel = parent
                            for (var i = 0; i < carousel.children.length; i++) {
                                var item = carousel.children[i]
                                if (item !== this) {  // 排除 MouseArea 自己
                                    item.x += dx
                                    // 循环效果
                                    if (item.x > 600) item.x = -600
                                    if (item.x < -600) item.x = 600
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    // 说明文字
    Text {
        text: "使用3D变换创建立体效果和交互式动画"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        color: "white"
        font.pixelSize: 14
        style: Text.Outline
        styleColor: "black"
    }
}