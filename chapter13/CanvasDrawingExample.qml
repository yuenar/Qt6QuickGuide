import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: rootWindow

    height: 700
    width: 900
    visible: true
    title: qsTr("Canvas 画布绘制示例")

    ScrollView {
        anchors.fill: parent

        Row {
            anchors.margins: 20
            spacing: 20

            // 左侧：基本绘制
            Column {
                width: 280
                height: parent.height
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

                    Component.onCompleted: {
                        // 确保画布在组件完成后立即绘制
                        requestPaint()
                    }

                    onPaint: {
                        var ctx = getContext("2d")
                        if (!ctx) {
                            console.log("无法获取2D上下文")
                            return
                        }

                        // 清除画布
                        ctx.clearRect(0, 0, width, height)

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
                        var gradient = ctx.createLinearGradient(10,
                                                                160, 150, 160)
                        gradient.addColorStop(0, "#FF7675")
                        gradient.addColorStop(1, "#74B9FF")
                        ctx.fillStyle = gradient
                        ctx.fillRect(10, 150, 140, 20)
                    }
                }

                Row {
                    spacing: 15
                    anchors.horizontalCenter: parent.horizontalCenter

                    Button {
                        text: "重绘"
                        onClicked: {
                            console.log("重绘基本画布")
                            basicCanvas.requestPaint()
                        }
                    }

                    Button {
                        text: "清除"
                        onClicked: {
                            console.log("清除基本画布")
                            var ctx = basicCanvas.getContext("2d")
                            if (ctx) {
                                ctx.clearRect(0, 0, basicCanvas.width,
                                              basicCanvas.height)
                                basicCanvas.requestPaint()
                            }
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

                Canvas {
                    id: interactiveCanvas
                    width: rootWindow.width * 0.3
                    height: 500

                    property var lastPoint: null
                    property bool drawing: false
                    property string currentColor: "#333"
                    property int brushSize: 3

                    MouseArea {
                        anchors.fill: parent

                        onPressed: {
                            interactiveCanvas.drawing = true
                            interactiveCanvas.lastPoint = Qt.point(mouseX,
                                                                   mouseY)

                            var ctx = interactiveCanvas.getContext("2d")
                            ctx.strokeStyle = interactiveCanvas.currentColor
                            ctx.lineWidth = interactiveCanvas.brushSize
                            ctx.lineCap = "round"
                            ctx.lineJoin = "round"

                            ctx.beginPath()
                            ctx.moveTo(interactiveCanvas.lastPoint.x,
                                       interactiveCanvas.lastPoint.y)
                        }

                        onReleased: {
                            interactiveCanvas.drawing = false
                            interactiveCanvas.lastPoint = null
                        }

                        onPositionChanged: {
                            if (interactiveCanvas.drawing) {
                                var ctx = interactiveCanvas.getContext("2d")
                                ctx.strokeStyle = interactiveCanvas.currentColor
                                ctx.lineWidth = interactiveCanvas.brushSize
                                ctx.lineCap = "round"
                                ctx.lineJoin = "round"

                                ctx.lineTo(mouseX, mouseY)
                                ctx.stroke()

                                interactiveCanvas.lastPoint = Qt.point(mouseX,
                                                                       mouseY)
                                interactiveCanvas.requestPaint()
                            }
                        }
                    }
                }

                Row {
                    spacing: 5

                    Button {
                        text: "红色"
                        width: 40
                        height: 30
                        onClicked: interactiveCanvas.currentColor = "#FF6B6B"
                    }

                    Button {
                        text: "蓝色"
                        width: 40
                        height: 30
                        onClicked: interactiveCanvas.currentColor = "#4ECDC4"
                    }

                    Button {
                        text: "绿色"
                        width: 40
                        height: 30
                        onClicked: interactiveCanvas.currentColor = "#96CEB4"
                    }

                    Button {
                        text: "清除"
                        width: 40
                        height: 30
                        onClicked: {
                            console.log("清除画布")
                            var ctx = interactiveCanvas.getContext("2d")
                            ctx.clearRect(0, 0, interactiveCanvas.width,
                                          interactiveCanvas.height)
                            interactiveCanvas.requestPaint()
                        }
                    }
                }

                Text {
                    text: "画笔大小: " + interactiveCanvas.brushSize
                    font.pixelSize: 12
                    color: "#666"
                }

                Slider {
                    width: parent.width
                    from: 1
                    to: 10
                    value: 3
                    onValueChanged: interactiveCanvas.brushSize = value
                }
            }

            // 中间：图形绘制
            Column {
                width: 340
                spacing: 15

                Text {
                    text: "图形与路径绘制"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Canvas {
                    id: shapesCanvas
                    width: parent.width - 20
                    height: 320
                    anchors.horizontalCenter: parent.horizontalCenter

                    property real animationProgress: 0
                    onPaint: {
                        var ctx = getContext("2d")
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
                        ctx.quadraticCurveTo(100 + 50 * Math.sin(
                                                 animationProgress),
                                             100, 180, 120)
                        ctx.stroke()

                        // 绘制三次贝塞尔曲线
                        ctx.strokeStyle = "#4ECDC4"
                        ctx.beginPath()
                        ctx.moveTo(20, 160)
                        ctx.bezierCurveTo(60, 140 + 20 * Math.cos(
                                              animationProgress), 140,
                                          180 + 20 * Math.sin(
                                              animationProgress), 180, 160)
                        ctx.stroke()

                        // 绘制圆弧
                        ctx.strokeStyle = "#A8E6CF"
                        ctx.lineWidth = 4
                        ctx.beginPath()
                        ctx.arc(100, 220, 40, 0,
                                animationProgress * 2 * Math.PI)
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

                    Connections {
                        target: shapesCanvas
                        function onAnimationProgressChanged() {
                            shapesCanvas.requestPaint()
                        }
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
                            shapesCanvas.requestPaint()
                            shapeAnimation.start()
                        }
                    }

                    Button {
                        text: "暂停/继续"
                        onClicked: {
                            console.log("切换动画状态")
                            if (shapeAnimation.running) {
                                shapeAnimation.pause()
                            } else {
                                shapeAnimation.resume()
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

            // 右侧：高级效果
            Column {
                width: 320
                spacing: 15

                Text {
                    text: "高级绘制效果"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Canvas {
                    id: effectsCanvas
                    width: parent.width - 20
                    height: 320
                    anchors.horizontalCenter: parent.horizontalCenter

                    property real time: 0

                    onPaint: {
                        var ctx = getContext("2d")
                        ctx.clearRect(0, 0, width, height)

                        // 绘制阴影效果
                        ctx.shadowColor = "rgba(0, 0, 0, 0.5)"
                        ctx.shadowBlur = 10
                        ctx.shadowOffsetX = 5
                        ctx.shadowOffsetY = 5

                        ctx.fillStyle = "#FF6B6B"
                        ctx.fillRect(20, 20, 60, 40)

                        // 重置阴影
                        ctx.shadowColor = "transparent"
                        ctx.shadowBlur = 0
                        ctx.shadowOffsetX = 0
                        ctx.shadowOffsetY = 0

                        // 绘制透明度效果
                        ctx.globalAlpha = 0.7
                        ctx.fillStyle = "#4ECDC4"
                        ctx.fillRect(50, 30, 60, 40)
                        ctx.globalAlpha = 1.0

                        // 绘制混合模式
                        ctx.fillStyle = "#FFD93D"
                        ctx.fillRect(80, 40, 60, 40)

                        ctx.globalCompositeOperation = "multiply"
                        ctx.fillStyle = "#FF6B35"
                        ctx.fillRect(100, 50, 60, 40)
                        ctx.globalCompositeOperation = "source-over"

                        // 绘制图案填充
                        var patternCanvas = Qt.createQmlObject('
import QtQuick 2.0
Canvas {
width: 20
height: 20
onPaint: {
var ctx = getContext("2d")
ctx.fillStyle = "#E17055"
ctx.fillRect(0, 0, 10, 10)
ctx.fillRect(10, 10, 10, 10)
ctx.fillStyle = "#FDCB6E"
ctx.fillRect(10, 0, 10, 10)
ctx.fillRect(0, 10, 10, 10)
}
}', effectsCanvas)

                        patternCanvas.requestPaint()

                        // 绘制波浪效果
                        ctx.strokeStyle = "#6C5CE7"
                        ctx.lineWidth = 3
                        ctx.beginPath()
                        for (var x = 0; x < width; x += 5) {
                            var y = 150 + 20 * Math.sin((x + time * 50) * 0.02)
                            if (x === 0) {
                                ctx.moveTo(x, y)
                            } else {
                                ctx.lineTo(x, y)
                            }
                        }
                        ctx.stroke()

                        // 绘制粒子效果
                        ctx.fillStyle = "#A29BFE"
                        for (var i = 0; i < 20; i++) {
                            var particleX = (i * 13 + time * 30) % width
                            var particleY = 200 + 30 * Math.sin(i + time * 0.01)
                            var size = 3 + 2 * Math.sin(i + time * 0.02)
                            ctx.beginPath()
                            ctx.arc(particleX, particleY, size, 0, 2 * Math.PI)
                            ctx.fill()
                        }

                        // 绘制螺旋
                        ctx.strokeStyle = "#FD79A8"
                        ctx.lineWidth = 2
                        ctx.beginPath()
                        var centerX = width / 2
                        var centerY = 250
                        for (var angle = 0; angle < 4 * Math.PI; angle += 0.1) {
                            var radius = angle * 3
                            var x = centerX + radius * Math.cos(
                                        angle + time * 0.01)
                            var y = centerY + radius * Math.sin(
                                        angle + time * 0.01)
                            if (angle === 0) {
                                ctx.moveTo(x, y)
                            } else {
                                ctx.lineTo(x, y)
                            }
                        }
                        ctx.stroke()
                    }

                    Timer {
                        interval: 16
                        running: true
                        repeat: true
                        onTriggered: {
                            effectsCanvas.time += 1
                            effectsCanvas.requestPaint()
                        }
                    }
                }

                Row {
                    spacing: 15
                    anchors.horizontalCenter: parent.horizontalCenter

                    Button {
                        text: "截图"
                        onClicked: {
                            console.log("保存效果画布")
                            effectsCanvas.save("canvas_effects.png")
                            console.log("效果图已保存")
                        }
                    }

                    Button {
                        text: "重置动画"
                        onClicked: {
                            console.log("重置效果动画")
                            effectsCanvas.time = 0
                            effectsCanvas.requestPaint()
                        }
                    }
                }

                // 画布信息
                GroupBox {
                    title: "画布信息"
                    width: parent.width

                    Column {
                        spacing: 5
                        width: parent.width

                        Text {
                            text: "尺寸: " + effectsCanvas.width + " × " + effectsCanvas.height
                            font.pixelSize: 12
                            color: "#666"
                        }

                        Text {
                            text: "渲染目标: Canvas 2D"
                            font.pixelSize: 12
                            color: "#666"
                        }

                        Text {
                            text: "支持功能: 路径、渐变、阴影、混合"
                            font.pixelSize: 12
                            color: "#666"
                            width: parent.width
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }
        }
    }
}
