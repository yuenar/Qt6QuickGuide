import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: rootWindow
    width: 800
    height: 600
    visible: true
    title: qsTr("简单Canvas绘制示例")

    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0

        // 第一页：基础绘制
        Page {
            Column {
                anchors.centerIn: parent
                spacing: 20
                width: 400

                Text {
                    text: "基础绘制功能"
                    font.pixelSize: 24
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Rectangle {
                    width: 400
                    height: 300
                    border.color: "#666"
                    border.width: 2
                    anchors.horizontalCenter: parent.horizontalCenter

                    Canvas {
                        id: basicCanvas
                        anchors.fill: parent
                        anchors.margins: 2

                        property bool needsRepaint: false

                        Component.onCompleted: {
                            needsRepaint = true
                        }

                        onNeedsRepaintChanged: {
                            if (needsRepaint) {
                                requestPaint()
                            }
                        }

                        onPaint: {
                            var ctx = getContext("2d")
                            if (!ctx) {
                                console.log("无法获取2D上下文")
                                return
                            }

                            // 清除画布
                            ctx.clearRect(0, 0, width, height)

                            // 填充白色背景
                            ctx.fillStyle = "white"
                            ctx.fillRect(0, 0, width, height)

                            // 绘制矩形
                            ctx.fillStyle = "#FF6B6B"
                            ctx.fillRect(20, 20, 80, 60)

                            // 绘制描边矩形
                            ctx.strokeStyle = "#4ECDC4"
                            ctx.lineWidth = 3
                            ctx.strokeRect(120, 20, 80, 60)

                            // 绘制圆形
                            ctx.fillStyle = "#45B7D1"
                            ctx.beginPath()
                            ctx.arc(60, 120, 30, 0, 2 * Math.PI)
                            ctx.fill()

                            // 绘制线条
                            ctx.strokeStyle = "#96CEB4"
                            ctx.lineWidth = 3
                            ctx.beginPath()
                            ctx.moveTo(120, 100)
                            ctx.lineTo(180, 120)
                            ctx.lineTo(160, 150)
                            ctx.stroke()

                            // 绘制文本
                            ctx.fillStyle = "#333333"
                            ctx.font = "18px Arial"
                            ctx.fillText("Canvas 绘制", 20, 200)

                            // 绘制渐变
                            var gradient = ctx.createLinearGradient(20, 220, 200, 220)
                            gradient.addColorStop(0, "#FF7675")
                            gradient.addColorStop(1, "#74B9FF")
                            ctx.fillStyle = gradient
                            ctx.fillRect(20, 220, 180, 30)

                            needsRepaint = false
                        }
                    }
                }

                Row {
                    spacing: 20
                    anchors.horizontalCenter: parent.horizontalCenter

                    Button {
                        text: "重绘"
                        onClicked: {
                            console.log("重绘基本画布")
                            basicCanvas.needsRepaint = true
                        }
                    }

                    Button {
                        text: "清除"
                        onClicked: {
                            console.log("清除基本画布")
                            var ctx = basicCanvas.getContext("2d")
                            if (ctx) {
                                ctx.clearRect(0, 0, basicCanvas.width, basicCanvas.height)
                                ctx.fillStyle = "white"
                                ctx.fillRect(0, 0, basicCanvas.width, basicCanvas.height)
                                basicCanvas.requestPaint()
                            }
                        }
                    }
                }
            }
        }

        // 第二页：交互式绘制
        Page {
            Column {
                anchors.centerIn: parent
                spacing: 20
                width: 500

                Text {
                    text: "交互式绘制"
                    font.pixelSize: 24
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Rectangle {
                    width: 500
                    height: 400
                    border.color: "#666"
                    border.width: 2
                    anchors.horizontalCenter: parent.horizontalCenter

                    Canvas {
                        id: interactiveCanvas
                        anchors.fill: parent
                        anchors.margins: 2

                        property real lastX
                        property real lastY
                        property string currentColor: "#333333"
                        property int brushSize: 3

                        function clear() {
                            var ctx = getContext('2d')
                            ctx.reset()
                            requestPaint()
                        }

                        onPaint: {
                            var ctx = getContext('2d')
                            ctx.lineWidth = brushSize
                            ctx.strokeStyle = currentColor
                            ctx.lineCap = "round"
                            ctx.lineJoin = "round"
                            ctx.beginPath()
                            ctx.moveTo(lastX, lastY)
                            lastX = drawArea.mouseX
                            lastY = drawArea.mouseY
                            ctx.lineTo(lastX, lastY)
                            ctx.stroke()
                        }

                        MouseArea {
                            id: drawArea
                            anchors.fill: parent
                            
                            onPressed: {
                                interactiveCanvas.lastX = mouseX
                                interactiveCanvas.lastY = mouseY
                            }
                            
                            onPositionChanged: {
                                interactiveCanvas.requestPaint()
                            }
                        }
                    }
                }

                // 颜色选择
                Row {
                    spacing: 10
                    anchors.horizontalCenter: parent.horizontalCenter

                    Rectangle {
                        width: 40
                        height: 30
                        color: "#FF6B6B"
                        radius: 4
                        border.color: interactiveCanvas.currentColor === "#FF6B6B" ? "#333" : "transparent"
                        border.width: 2
                        
                        Text {
                            anchors.centerIn: parent
                            text: "红"
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: interactiveCanvas.currentColor = "#FF6B6B"
                        }
                    }

                    Rectangle {
                        width: 40
                        height: 30
                        color: "#4ECDC4"
                        radius: 4
                        border.color: interactiveCanvas.currentColor === "#4ECDC4" ? "#333" : "transparent"
                        border.width: 2
                        
                        Text {
                            anchors.centerIn: parent
                            text: "蓝"
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: interactiveCanvas.currentColor = "#4ECDC4"
                        }
                    }

                    Rectangle {
                        width: 40
                        height: 30
                        color: "#96CEB4"
                        radius: 4
                        border.color: interactiveCanvas.currentColor === "#96CEB4" ? "#333" : "transparent"
                        border.width: 2
                        
                        Text {
                            anchors.centerIn: parent
                            text: "绿"
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: interactiveCanvas.currentColor = "#96CEB4"
                        }
                    }

                    Rectangle {
                        width: 40
                        height: 30
                        color: "#333333"
                        radius: 4
                        border.color: interactiveCanvas.currentColor === "#333333" ? "#666" : "transparent"
                        border.width: 2
                        
                        Text {
                            anchors.centerIn: parent
                            text: "黑"
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: interactiveCanvas.currentColor = "#333333"
                        }
                    }

                    Rectangle {
                        width: 50
                        height: 30
                        color: "#f0f0f0"
                        radius: 4
                        border.color: "#ccc"
                        border.width: 1
                        
                        Text {
                            anchors.centerIn: parent
                            text: "清除"
                            color: "#333"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("清除画布")
                                interactiveCanvas.clear()
                            }
                        }
                    }
                }

                // 画笔大小控制
                Column {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 10

                    Text {
                        text: "画笔大小: " + Math.round(interactiveCanvas.brushSize)
                        font.pixelSize: 14
                        color: "#666"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Slider {
                        width: 200
                        from: 1
                        to: 20
                        value: 3
                        stepSize: 1
                        onValueChanged: interactiveCanvas.brushSize = value
                    }
                }
            }
        }
    }

    // 页面指示器
    PageIndicator {
        id: indicator
        count: swipeView.count
        currentIndex: swipeView.currentIndex
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
    }

    // 导航按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 20
        spacing: 10

        Button {
            text: "基础绘制"
            enabled: swipeView.currentIndex !== 0
            onClicked: swipeView.currentIndex = 0
        }

        Button {
            text: "交互绘制"
            enabled: swipeView.currentIndex !== 1
            onClicked: swipeView.currentIndex = 1
        }
    }
}