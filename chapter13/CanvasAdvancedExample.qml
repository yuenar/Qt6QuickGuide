import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 800
    height: 700
    visible: true
    title: qsTr("Canvas 高级示例")

    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            anchors.margins: 30
            spacing: 30

            Text {
                text: "Canvas 高级示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            // 变换和状态管理
            GroupBox {
                title: "变换与状态管理"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                Column {
                    anchors.fill: parent
                    spacing: 15

                    Canvas {
                        id: transformCanvas
                        width: parent.width - 20
                        height: 220
                        anchors.horizontalCenter: parent.horizontalCenter

                        property real animationTime: 0

                        onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)

                            // 保存原始状态
                            ctx.save()

                            // 第一个矩形 - 应用变换（添加动画）
                            ctx.fillStyle = "#FF6B6B"
                            ctx.translate(100, 50)
                            ctx.rotate((45 + animationTime * 2) * Math.PI / 180)
                            ctx.fillRect(-30, -30, 60, 60)

                            // 恢复状态
                            ctx.restore()

                            // 保存新状态
                            ctx.save()

                            // 第二个矩形 - 应用不同变换（添加缩放动画）
                            ctx.fillStyle = "#4ECDC4"
                            ctx.translate(200, 50)
                            var scale = 1.0 + 0.3 * Math.sin(animationTime * 0.05)
                            ctx.scale(scale, scale * 0.8)
                            ctx.rotate(-30 * Math.PI / 180)
                            ctx.fillRect(-30, -30, 60, 60)

                            // 恢复状态
                            ctx.restore()

                            // 第三个矩形 - 应用剪切路径
                            ctx.save()

                            ctx.fillStyle = "#45B7D1"
                            ctx.translate(300, 50)

                            // 创建剪切路径
                            ctx.beginPath()
                            ctx.arc(0, 0, 40, 0, 2 * Math.PI)
                            ctx.clip()

                            // 绘制内容（只会显示在剪切区域内）
                            ctx.fillRect(-40, -40, 80, 80)
                            ctx.fillStyle = "#FFEAA7"
                            ctx.fillRect(-20, -20, 40, 40)

                            ctx.restore()

                            // 第四个矩形 - 应用矩阵变换（添加位移动画）
                            ctx.save()

                            ctx.fillStyle = "#96CEB4"
                            var offsetY = 10 * Math.sin(animationTime * 0.03)
                            ctx.translate(400, 50 + offsetY)

                            // 应用自定义矩阵变换
                            ctx.transform(1, 0.2, -0.2, 1, 0, 0)
                            ctx.fillRect(-30, -30, 60, 60)

                            ctx.restore()
                        }

                        Timer {
                            interval: 50
                            running: true
                            repeat: true
                            onTriggered: {
                                transformCanvas.animationTime += 1
                                transformCanvas.requestPaint()
                            }
                        }
                    }

                    Button {
                        text: "重绘变换"
                        anchors.horizontalCenter: parent.horizontalCenter
                        onClicked: {
                            console.log("重绘变换按钮被点击")
                            // 重置动画时间以产生明显变化
                            transformCanvas.animationTime = Math.random() * 360
                            transformCanvas.requestPaint()
                        }
                    }
                }
            }

            // 图像绘制和处理
            GroupBox {
                title: "图像绘制与处理"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                Column {
                    anchors.fill: parent
                    spacing: 15

                    Canvas {
                        id: imageCanvas
                        width: parent.width - 20
                        height: 220
                        anchors.horizontalCenter: parent.horizontalCenter

                        property bool isClearing: false

                        // 图像加载器
                        Image {
                            id: sourceImage
                            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8cmVjdCB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgZmlsbD0iIzRFQ0RDNCIvPgogIDx0ZXh0IHg9Ijc1IiB5PSI3NSIgZm9udC1mYW1pbHk9IkFyaWFsIiBmb250LXNpemU9IjE0IiBmaWxsPSJ3aGl0ZSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPkltYWdlPC90ZXh0Pgo8L3N2Zz4="
                            visible: false
                            onStatusChanged: {
                                if (status === Image.Ready) {
                                    imageCanvas.requestPaint()
                                }
                            }
                        }

                        onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)

                            if (isClearing) {
                                // 显示清空状态
                                ctx.fillStyle = "#FFE5E5"
                                ctx.fillRect(0, 0, width, height)
                                ctx.fillStyle = "#FF6B6B"
                                ctx.font = "20px Arial"
                                ctx.textAlign = "center"
                                ctx.fillText("正在重绘...", width/2, height/2)
                            } else if (sourceImage.status === Image.Ready) {
                                // 基本图像绘制
                                ctx.drawImage(sourceImage, 20, 20)

                                // 缩放绘制
                                ctx.drawImage(sourceImage, 180, 20, 100, 100)

                                // 应用透明度
                                ctx.globalAlpha = 0.7
                                ctx.drawImage(sourceImage, 290, 20, 80, 80)
                                ctx.globalAlpha = 1.0

                                // 应用混合模式
                                ctx.globalCompositeOperation = "multiply"
                                ctx.drawImage(sourceImage, 380, 20, 80, 80)
                                ctx.globalCompositeOperation = "source-over"

                                // 绘制图像切片
                                ctx.drawImage(sourceImage,
                                              50, 50, 50, 50,  // 源图像切片
                                              480, 20, 80, 80) // 目标位置和大小
                            } else {
                                // 图像加载中显示占位符
                                ctx.fillStyle = "#E0E0E0"
                                ctx.fillRect(20, 20, 150, 150)
                                ctx.fillStyle = "#666"
                                ctx.font = "14px Arial"
                                ctx.textAlign = "center"
                                ctx.fillText("加载中...", 95, 95)
                            }
                        }
                    }

                    Row {
                        spacing: 15
                        anchors.horizontalCenter: parent.horizontalCenter
                        
                        Button {
                            text: "重绘图像"
                            onClicked: {
                                console.log("重绘图像按钮被点击")
                                // 设置清空状态并重绘
                                imageCanvas.isClearing = true
                                imageCanvas.requestPaint()
                                
                                // 延迟重绘以显示清空效果
                                clearTimer.start()
                            }
                        }
                        
                        Button {
                            text: "更换图像"
                            onClicked: {
                                console.log("更换图像按钮被点击")
                                sourceImage.source = "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8cmVjdCB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgZmlsbD0iI0ZGNkI2QiIvPgogIDx0ZXh0IHg9Ijc1IiB5PSI3NSIgZm9udC1mYW1pbHk9IkFyaWFsIiBmb250LXNpemU9IjE0IiBmaWxsPSJ3aGl0ZSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5ldyBJbWFnZTwvdGV4dD4KICA8Y2lyY2xlIGN4PSI3NSIgY3k9IjQwIiByPSIxNSIgZmlsbD0iI0ZGRDkzRCIvPgo8L3N2Zz4="
                            }
                        }
                    }
                    
                    Timer {
                        id: clearTimer
                        interval: 1000
                        onTriggered: {
                            imageCanvas.isClearing = false
                            imageCanvas.requestPaint()
                        }
                    }
                }
            }

            // 高级路径和文本效果
            GroupBox {
                title: "高级路径与文本效果"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                Canvas {
                    id: advancedCanvas
                    width: parent.width - 20
                    height: 220
                    anchors.horizontalCenter: parent.horizontalCenter

                    property real time: 0

                    onPaint: {
                        var ctx = getContext("2d")
                        ctx.clearRect(0, 0, width, height)

                        // 复杂路径示例 - 绘制花朵
                        function drawFlower(x, y, size, petals, rotation) {
                            ctx.save()
                            ctx.translate(x, y)
                            ctx.rotate(rotation)

                            ctx.fillStyle = "#FF6B6B"
                            ctx.strokeStyle = "#FF8E8E"
                            ctx.lineWidth = 2

                            for (var i = 0; i < petals; i++) {
                                ctx.save()
                                var angle = (i * 2 * Math.PI / petals)
                                ctx.rotate(angle)

                                ctx.beginPath()
                                ctx.ellipse(size * 0.3, 0, size * 0.7, size * 0.3, 0, 0, 2 * Math.PI)
                                ctx.fill()
                                ctx.stroke()

                                ctx.restore()
                            }

                            // 绘制花蕊
                            ctx.fillStyle = "#FFD93D"
                            ctx.beginPath()
                            ctx.arc(0, 0, size * 0.2, 0, 2 * Math.PI)
                            ctx.fill()

                            ctx.restore()
                        }

                        // 绘制多个花朵
                        drawFlower(100, 80, 30, 6, time * 0.01)
                        drawFlower(200, 100, 25, 5, -time * 0.02)
                        drawFlower(300, 70, 35, 8, time * 0.015)

                        // 文本路径效果
                        ctx.save()
                        ctx.translate(400, 100)

                        // 创建圆形路径
                        ctx.beginPath()
                        ctx.arc(0, 0, 40, 0, 2 * Math.PI)
                        ctx.strokeStyle = "#6C5CE7"
                        ctx.lineWidth = 2
                        ctx.stroke()

                        // 在圆形周围绘制文本（简化实现）
                        ctx.font = "bold 12px Arial"
                        ctx.fillStyle = "#6C5CE7"
                        ctx.textAlign = "center"
                        var text = "圆形文本"
                        ctx.fillText(text, 0, -45)

                        ctx.restore()

                        // 渐变文本
                        var gradient = ctx.createLinearGradient(500, 50, 600, 150)
                        gradient.addColorStop(0, "#E17055")
                        gradient.addColorStop(0.5, "#FDCB6E")
                        gradient.addColorStop(1, "#00B894")

                        ctx.font = "bold 20px Arial"
                        ctx.fillStyle = gradient
                        ctx.fillText("渐变文本", 500, 100)

                        // 阴影文本
                        ctx.shadowColor = "rgba(0, 0, 0, 0.5)"
                        ctx.shadowBlur = 10
                        ctx.shadowOffsetX = 3
                        ctx.shadowOffsetY = 3

                        ctx.fillStyle = "#FD79A8"
                        ctx.fillText("阴影文本", 500, 150)

                        ctx.shadowColor = "transparent"
                    }

                    Timer {
                        interval: 50
                        running: true
                        repeat: true
                        onTriggered: {
                            advancedCanvas.time += 1
                            advancedCanvas.requestPaint()
                        }
                    }
                }
            }
        }

        // 性能优化提示
        GroupBox {
            title: "性能优化提示"
            width: parent.width - 60
            anchors.horizontalCenter: parent.horizontalCenter
            
            Column {
                spacing: 10
                width: parent.width
                anchors.margins: 15

                Text {
                    text: "• 只在必要时调用 requestPaint()"
                    font.pixelSize: 13
                    color: "#666"
                }

                Text {
                    text: "• 使用 clip() 限制绘制区域"
                    font.pixelSize: 13
                    color: "#666"
                }

                Text {
                    text: "• 避免在动画中频繁创建渐变和图案"
                    font.pixelSize: 13
                    color: "#666"
                }

                Text {
                    text: "• 使用 save() 和 restore() 管理状态"
                    font.pixelSize: 13
                    color: "#666"
                }

                Text {
                    text: "• 对于静态内容，考虑缓存到图像"
                    font.pixelSize: 13
                    color: "#666"
                }
            }
        }
    }
}
