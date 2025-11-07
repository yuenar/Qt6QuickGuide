import QtQuick
import QtQuick.Controls

Page {
    id: effectsDrawingPage
    
    title: "高级绘制效果"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "高级绘制效果"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        Canvas {
            id: effectsCanvas
            width: parent.width
            height: 320
            anchors.horizontalCenter: parent.horizontalCenter

            property real time: 0

            onTimeChanged: {
                requestPaint()
            }

            onPaint: {
                var ctx = getContext("2d")
                ctx.fillStyle = "white"
                ctx.fillRect(0, 0, width, height)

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
                    var x = centerX + radius * Math.cos(angle + time * 0.01)
                    var y = centerY + radius * Math.sin(angle + time * 0.01)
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