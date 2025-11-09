/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   图形与路径绘制页面
 * 文件名:     ShapesDrawingPage.qml
 * 模块功能:  
 * 			- 演示Canvas的图形绘制功能
 * 			- 展示多边形、贝塞尔曲线、圆弧绘制
 * 			- 演示路径动画和文本路径效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示Canvas图形和路径绘制能力
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Page {
    id: shapesDrawingPage
    
    title: "图形与路径绘制"
    
    // 主布局容器
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        // 页面标题
        Text {
            text: "图形与路径绘制"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        // 图形绘制Canvas - 展示各种图形和路径绘制
        Canvas {
            id: shapesCanvas
            width: parent.width
            height: 320
            anchors.horizontalCenter: parent.horizontalCenter

            property real animationProgress: 0  // 动画进度（0到2π）

            // 动画进度变化时触发重绘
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

            // 图形动画 - 驱动所有图形的动态效果
            NumberAnimation {
                id: shapeAnimation
                target: shapesCanvas
                property: "animationProgress"
                from: 0                        // 起始值
                to: 2 * Math.PI               // 结束值（一个完整周期）
                duration: 3000                // 动画时长3秒
                running: true                 // 自动开始
                loops: Animation.Infinite     // 无限循环
            }
        }

        // 动画控制按钮行
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            // 重置动画按钮
            Button {
                text: "重置动画"
                onClicked: {
                    console.log("重置图形动画")
                    shapeAnimation.stop()                    // 停止动画
                    shapesCanvas.animationProgress = 0       // 重置进度
                    shapeAnimation.start()                   // 重新开始
                }
            }

            // 暂停/继续按钮
            Button {
                text: shapeAnimation.paused ? "继续" : "暂停"
                onClicked: {
                    console.log("切换动画状态")
                    if (shapeAnimation.paused) {
                        shapeAnimation.resume()  // 恢复动画
                    } else {
                        shapeAnimation.pause()   // 暂停动画
                    }
                }
            }

            // 保存图像按钮
            Button {
                text: "保存图像"
                onClicked: {
                    console.log("保存图形画布")
                    shapesCanvas.save("canvas_shapes.png")  // 保存Canvas内容
                    console.log("图像已保存")
                }
            }
        }
    }
}