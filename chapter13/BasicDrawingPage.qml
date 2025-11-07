import QtQuick
import QtQuick.Controls

Page {
    id: basicDrawingPage
    
    title: "基本绘制功能"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 10

        Text {
            text: "基本绘制功能"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        Canvas {
            id: basicCanvas
            width: parent.width
            height: 200

            property bool shouldClear: false
            property bool shouldDraw: true

            Component.onCompleted: {
                requestPaint()
            }

            function drawContent() {
                var ctx = getContext("2d")
                if (!ctx) {
                    console.log("无法获取2D上下文")
                    return
                }

                // 清除画布
                ctx.clearRect(0, 0, width, height)

                // 如果只是清除，不绘制内容
                if (shouldClear) {
                    ctx.fillStyle = "white"
                    ctx.fillRect(0, 0, width, height)
                    return
                }

                // 填充白色背景
                ctx.fillStyle = "white"
                ctx.fillRect(0, 0, width, height)

                // 绘制矩形
                ctx.fillStyle = "#FF6B6B"
                ctx.fillRect(10, 10, 60, 40)

                // 绘制描边矩形
                ctx.strokeStyle = "#4ECDC4"
                ctx.lineWidth = 3
                ctx.strokeRect(80, 10, 60, 40)

                // 绘制圆形
                ctx.fillStyle = "#45B7D1"
                ctx.beginPath()
                ctx.arc(40, 80, 25, 0, 2 * Math.PI)
                ctx.fill()

                // 绘制线条
                ctx.strokeStyle = "#96CEB4"
                ctx.lineWidth = 2
                ctx.beginPath()
                ctx.moveTo(80, 70)
                ctx.lineTo(140, 90)
                ctx.lineTo(120, 120)
                ctx.stroke()

                // 绘制文本
                ctx.fillStyle = "#333333"
                ctx.font = "16px Arial"
                ctx.fillText("Canvas 绘制", 10, 140)

                // 绘制渐变
                var gradient = ctx.createLinearGradient(10, 160, 150, 160)
                gradient.addColorStop(0, "#FF7675")
                gradient.addColorStop(1, "#74B9FF")
                ctx.fillStyle = gradient
                ctx.fillRect(10, 150, 140, 20)
            }

            onPaint: {
                drawContent()
            }
        }

        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            Button {
                text: "重绘"
                onClicked: {
                    console.log("重绘基本画布")
                    basicCanvas.shouldClear = false
                    basicCanvas.shouldDraw = true
                    basicCanvas.requestPaint()
                }
            }

            Button {
                text: "清除"
                onClicked: {
                    console.log("清除基本画布")
                    basicCanvas.shouldClear = true
                    basicCanvas.shouldDraw = false
                    basicCanvas.requestPaint()
                }
            }
        }

        // 交互式绘制
        Text {
            text: "交互式绘制"
            font.pixelSize: 16
            font.bold: true
            color: "#666"
        }

        Rectangle {
            width: parent.width
            height: 300
            border.color: "#666"
            border.width: 2
            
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

        Row {
            spacing: 5

            Rectangle {
                width: 40
                height: 30
                color: "#FF6B6B"
                radius: 4
                border.color: interactiveCanvas.currentColor === "#FF6B6B" ? "#333" : "transparent"
                border.width: 2
                
                Text {
                    anchors.centerIn: parent
                    text: "红色"
                    color: "white"
                    font.pixelSize: 10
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
                    text: "蓝色"
                    color: "white"
                    font.pixelSize: 10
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
                    text: "绿色"
                    color: "white"
                    font.pixelSize: 10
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
                    text: "黑色"
                    color: "white"
                    font.pixelSize: 10
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: interactiveCanvas.currentColor = "#333333"
                }
            }

            Rectangle {
                width: 40
                height: 30
                color: "#f0f0f0"
                radius: 4
                border.color: "#ccc"
                border.width: 1
                
                Text {
                    anchors.centerIn: parent
                    text: "清除"
                    color: "#333"
                    font.pixelSize: 10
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

        Text {
            text: "画笔大小: " + Math.round(interactiveCanvas.brushSize)
            font.pixelSize: 12
            color: "#666"
        }

        Slider {
            width: parent.width
            from: 1
            to: 20
            value: 3
            stepSize: 1
            onValueChanged: interactiveCanvas.brushSize = value
        }
    }
}