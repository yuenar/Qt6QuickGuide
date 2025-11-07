import QtQuick
import QtQuick.Controls

Page {
    id: shapesDrawingPage
    
    title: "图形与路径绘制"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "图形与路径绘制"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        Canvas {
            id: shapesCanvas
            width: parent.width
            height: 320
            anchors.horizontalCenter: parent.horizontalCenter

            property real animationProgress: 0

            onAnimationProgressChanged: {
                requestPaint()
            }

            onPaint: {
                var ctx = getContext("2d")
                ctx.fillStyle = "white"
                ctx.fillRect(0, 0, width, height)
                ctx.clearRect(0, 0, width, height)

                // 绘制多边形
                function drawPolygon(centerX, centerY, radius, sides, rotation) {
                    ctx.beginPath()
                    for (var i = 0; i < sides; i++) {
                        var angle = (i * 2 * Math.PI / sides) + rotation
                        var x = centerX + radius * Math.cos(angle)
                        var y = centerY + radius * Math.sin(angle)
                        if (i === 0) {
                            ctx.moveTo(x, y)
                        } else {
                            ctx.lineTo(x, y)
                        }
                    }
                    ctx.closePath()
                }

                // 绘制五角星
                ctx.fillStyle = "#FFD93D"
                ctx.strokeStyle = "#FF6B35"
                ctx.lineWidth = 2
                drawPolygon(60, 60, 30, 5, animationProgress)
                ctx.fill()
                ctx.stroke()

                // 绘制六边形
                ctx.fillStyle = "#6BCF7F"
                ctx.strokeStyle = "#4D96FF"
                drawPolygon(180, 60, 25, 6, -animationProgress)
                ctx.fill()
                ctx.stroke()

                // 绘制贝塞尔曲线
                ctx.strokeStyle = "#FF6B6B"
                ctx.lineWidth = 3
                ctx.beginPath()
                ctx.moveTo(20, 120)
                ctx.quadraticCurveTo(100 + 50 * Math.sin(animationProgress), 100, 180, 120)
                ctx.stroke()

                // 绘制三次贝塞尔曲线
                ctx.strokeStyle = "#4ECDC4"
                ctx.beginPath()
                ctx.moveTo(20, 160)
                ctx.bezierCurveTo(60, 140 + 20 * Math.cos(animationProgress), 140,
                                  180 + 20 * Math.sin(animationProgress), 180, 160)
                ctx.stroke()

                // 绘制圆弧
                ctx.strokeStyle = "#A8E6CF"
                ctx.lineWidth = 4
                ctx.beginPath()
                ctx.arc(100, 220, 40, 0, animationProgress * 2 * Math.PI)
                ctx.stroke()

                // 绘制文本路径
                ctx.fillStyle = "#FF8B94"
                ctx.font = "bold 16px Arial"
                var text = "动态绘制"
                var textWidth = ctx.measureText(text).width
                ctx.save()
                ctx.translate(150, 250)
                ctx.rotate(animationProgress)
                ctx.fillText(text, -textWidth / 2, 0)
                ctx.restore()
            }

            NumberAnimation {
                id: shapeAnimation
                target: shapesCanvas
                property: "animationProgress"
                from: 0
                to: 2 * Math.PI
                duration: 3000
                running: true
                loops: Animation.Infinite
            }
        }

        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            Button {
                text: "重置动画"
                onClicked: {
                    console.log("重置图形动画")
                    shapeAnimation.stop()
                    shapesCanvas.animationProgress = 0
                    shapeAnimation.start()
                }
            }

            Button {
                text: shapeAnimation.paused ? "继续" : "暂停"
                onClicked: {
                    console.log("切换动画状态")
                    if (shapeAnimation.paused) {
                        shapeAnimation.resume()
                    } else {
                        shapeAnimation.pause()
                    }
                }
            }

            Button {
                text: "保存图像"
                onClicked: {
                    console.log("保存图形画布")
                    shapesCanvas.save("canvas_shapes.png")
                    console.log("图像已保存")
                }
            }
        }
    }
}