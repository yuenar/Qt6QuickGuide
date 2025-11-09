/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   高级绘制效果页面
 * 文件名:     EffectsDrawingPage.qml
 * 模块功能:  
 * 			- 演示Canvas的高级绘制效果
 * 			- 展示阴影、透明度、混合模式等特效
 * 			- 演示动态效果和粒子系统
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示Canvas高级特效绘制能力
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Page {
    id: effectsDrawingPage
    
    title: "高级绘制效果"
    
    // 主布局容器
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        // 页面标题
        Text {
            text: "高级绘制效果"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        // 特效演示Canvas - 展示各种高级绘制效果
        Canvas {
            id: effectsCanvas
            width: parent.width
            height: 320
            anchors.horizontalCenter: parent.horizontalCenter

            property real time: 0  // 动画时间计数器

            // 时间变化时触发重绘
            onTimeChanged: {
                requestPaint()
            }

            // 特效绘制事件处理 - 演示多种高级绘制效果
            onPaint: {
                var ctx = getContext("2d")
                // 填充白色背景
                ctx.fillStyle = "white"
                ctx.fillRect(0, 0, width, height)

                // 1. 阴影效果演示
                ctx.shadowColor = "rgba(0, 0, 0, 0.5)"  // 阴影颜色
                ctx.shadowBlur = 10                     // 阴影模糊度
                ctx.shadowOffsetX = 5                   // 阴影X偏移
                ctx.shadowOffsetY = 5                   // 阴影Y偏移

                ctx.fillStyle = "#FF6B6B"
                ctx.fillRect(20, 20, 60, 40)

                // 重置阴影设置
                ctx.shadowColor = "transparent"
                ctx.shadowBlur = 0
                ctx.shadowOffsetX = 0
                ctx.shadowOffsetY = 0

                // 2. 透明度效果演示
                ctx.globalAlpha = 0.7  // 设置70%透明度
                ctx.fillStyle = "#4ECDC4"
                ctx.fillRect(50, 30, 60, 40)
                ctx.globalAlpha = 1.0  // 恢复不透明

                // 3. 混合模式效果演示
                ctx.fillStyle = "#FFD93D"
                ctx.fillRect(80, 40, 60, 40)

                // 应用乘法混合模式
                ctx.globalCompositeOperation = "multiply"
                ctx.fillStyle = "#FF6B35"
                ctx.fillRect(100, 50, 60, 40)
                ctx.globalCompositeOperation = "source-over"  // 恢复默认混合模式

                // 4. 动态波浪效果
                ctx.strokeStyle = "#6C5CE7"
                ctx.lineWidth = 3
                ctx.beginPath()
                for (var x = 0; x < width; x += 5) {
                    var y = 150 + 20 * Math.sin((x + time * 50) * 0.02)  // 正弦波计算
                    if (x === 0) {
                        ctx.moveTo(x, y)
                    } else {
                        ctx.lineTo(x, y)
                    }
                }
                ctx.stroke()

                // 5. 动态粒子效果
                ctx.fillStyle = "#A29BFE"
                for (var i = 0; i < 20; i++) {
                    var particleX = (i * 13 + time * 30) % width  // 水平循环移动
                    var particleY = 200 + 30 * Math.sin(i + time * 0.01)  // 垂直波动
                    var size = 3 + 2 * Math.sin(i + time * 0.02)  // 动态大小
                    ctx.beginPath()
                    ctx.arc(particleX, particleY, size, 0, 2 * Math.PI)
                    ctx.fill()
                }

                // 6. 动态螺旋效果
                ctx.strokeStyle = "#FD79A8"
                ctx.lineWidth = 2
                ctx.beginPath()
                var centerX = width / 2
                var centerY = 250
                for (var angle = 0; angle < 4 * Math.PI; angle += 0.1) {
                    var radius = angle * 3  // 螺旋半径递增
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

            // 动画驱动定时器 - 60fps更新
            Timer {
                interval: 16  // 约60fps (1000ms/60 ≈ 16ms)
                running: true
                repeat: true
                onTriggered: {
                    effectsCanvas.time += 1  // 更新动画时间
                }
            }
        }

        // 控制按钮行
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            // 截图保存按钮
            Button {
                text: "截图"
                onClicked: {
                    console.log("保存效果画布")
                    effectsCanvas.save("canvas_effects.png")  // 保存Canvas内容为图片
                    console.log("效果图已保存")
                }
            }

            // 重置动画按钮
            Button {
                text: "重置动画"
                onClicked: {
                    console.log("重置效果动画")
                    effectsCanvas.time = 0  // 重置动画时间
                }
            }
        }

        // 画布信息展示区域
        GroupBox {
            title: "画布信息"
            width: parent.width

            Column {
                spacing: 5
                width: parent.width

                // 画布尺寸信息
                Text {
                    text: "尺寸: " + effectsCanvas.width + " × " + effectsCanvas.height
                    font.pixelSize: 12
                    color: "#666"
                }

                // 渲染目标信息
                Text {
                    text: "渲染目标: Canvas 2D"
                    font.pixelSize: 12
                    color: "#666"
                }

                // 支持功能列表
                Text {
                    text: "支持功能: 路径、渐变、阴影、混合、透明度、动画"
                    font.pixelSize: 12
                    color: "#666"
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }
        }
    }
}