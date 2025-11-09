/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Canvas高级绘制示例
 * 文件名:     CanvasAdvancedExample.qml
 * 模块功能:  
 * 			- 演示Canvas的高级绘制功能
 * 			- 展示变换、状态管理、图像处理
 * 			- 演示复杂路径和文本效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示Canvas高级绘制能力和性能优化技巧
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: advancedWindow
    
    width: 800
    height: 700
    visible: true
    title: qsTr("Canvas 高级示例")

    // 主滚动视图 - 包含所有示例内容
    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            anchors.margins: 30
            spacing: 30

            // 页面标题
            Text {
                text: "Canvas 高级示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            // 变换和状态管理示例 - 演示Canvas的变换功能
            GroupBox {
                title: "变换与状态管理"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                Column {
                    anchors.fill: parent
                    spacing: 15

                    // 变换演示Canvas - 展示旋转、缩放、剪切等变换
                    Canvas {
                        id: transformCanvas
                        width: parent.width - 20
                        height: 220
                        anchors.horizontalCenter: parent.horizontalCenter

                        property real animationTime: 0  // 动画时间计数器

                        // 绘制事件处理 - 演示各种变换效果
                        onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)

                            // 第一个矩形 - 旋转变换动画
                            ctx.save()  // 保存当前状态
                            ctx.fillStyle = "#FF6B6B"
                            ctx.translate(100, 50)  // 移动到指定位置
                            ctx.rotate((45 + animationTime * 2) * Math.PI / 180)  // 旋转动画
                            ctx.fillRect(-30, -30, 60, 60)  // 绘制矩形（以中心为原点）
                            ctx.restore()  // 恢复状态

                            // 第二个矩形 - 缩放变换动画
                            ctx.save()
                            ctx.fillStyle = "#4ECDC4"
                            ctx.translate(200, 50)
                            var scale = 1.0 + 0.3 * Math.sin(animationTime * 0.05)  // 动态缩放
                            ctx.scale(scale, scale * 0.8)  // 应用缩放（X和Y不同比例）
                            ctx.rotate(-30 * Math.PI / 180)  // 固定旋转
                            ctx.fillRect(-30, -30, 60, 60)
                            ctx.restore()

                            // 第三个矩形 - 剪切路径演示
                            ctx.save()
                            ctx.fillStyle = "#45B7D1"
                            ctx.translate(300, 50)
                            
                            // 创建圆形剪切路径
                            ctx.beginPath()
                            ctx.arc(0, 0, 40, 0, 2 * Math.PI)
                            ctx.clip()  // 设置剪切区域
                            
                            // 绘制内容（只会显示在剪切区域内）
                            ctx.fillRect(-40, -40, 80, 80)  // 蓝色背景
                            ctx.fillStyle = "#FFEAA7"
                            ctx.fillRect(-20, -20, 40, 40)  // 黄色前景
                            ctx.restore()

                            // 第四个矩形 - 矩阵变换和位移动画
                            ctx.save()
                            ctx.fillStyle = "#96CEB4"
                            var offsetY = 10 * Math.sin(animationTime * 0.03)  // 垂直位移动画
                            ctx.translate(400, 50 + offsetY)
                            
                            // 应用自定义矩阵变换（倾斜效果）
                            ctx.transform(1, 0.2, -0.2, 1, 0, 0)
                            ctx.fillRect(-30, -30, 60, 60)
                            ctx.restore()
                        }

                        // 动画定时器 - 驱动变换动画
                        Timer {
                            interval: 50  // 20fps更新频率
                            running: true
                            repeat: true
                            onTriggered: {
                                transformCanvas.animationTime += 1
                                transformCanvas.requestPaint()  // 触发重绘
                            }
                        }
                    }

                    // 重绘控制按钮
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

            // 图像绘制和处理示例 - 演示图像操作功能
            GroupBox {
                title: "图像绘制与处理"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                Column {
                    anchors.fill: parent
                    spacing: 15

                    // 图像处理Canvas - 展示各种图像绘制技术
                    Canvas {
                        id: imageCanvas
                        width: parent.width - 20
                        height: 220
                        anchors.horizontalCenter: parent.horizontalCenter

                        property bool isClearing: false  // 清除状态标志

                        // 图像源 - 使用内嵌SVG数据
                        Image {
                            id: sourceImage
                            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8cmVjdCB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgZmlsbD0iIzRFQ0RDNCIvPgogIDx0ZXh0IHg9Ijc1IiB5PSI3NSIgZm9udC1mYW1pbHk9IkFyaWFsIiBmb250LXNpemU9IjE0IiBmaWxsPSJ3aGl0ZSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPkltYWdlPC90ZXh0Pgo8L3N2Zz4="
                            visible: false  // 隐藏原始图像，仅用于Canvas绘制
                            onStatusChanged: {
                                if (status === Image.Ready) {
                                    imageCanvas.requestPaint()  // 图像加载完成后触发绘制
                                }
                            }
                        }

                        // 图像绘制事件处理 - 演示多种图像绘制技术
                        onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)

                            if (isClearing) {
                                // 显示清空状态的视觉反馈
                                ctx.fillStyle = "#FFE5E5"
                                ctx.fillRect(0, 0, width, height)
                                ctx.fillStyle = "#FF6B6B"
                                ctx.font = "20px Arial"
                                ctx.textAlign = "center"
                                ctx.fillText("正在重绘...", width/2, height/2)
                            } else if (sourceImage.status === Image.Ready) {
                                // 1. 基本图像绘制 - 原始尺寸
                                ctx.drawImage(sourceImage, 20, 20)

                                // 2. 缩放绘制 - 指定目标尺寸
                                ctx.drawImage(sourceImage, 180, 20, 100, 100)

                                // 3. 透明度效果 - 半透明绘制
                                ctx.globalAlpha = 0.7
                                ctx.drawImage(sourceImage, 290, 20, 80, 80)
                                ctx.globalAlpha = 1.0  // 恢复不透明度

                                // 4. 混合模式效果 - 颜色混合
                                ctx.globalCompositeOperation = "multiply"
                                ctx.drawImage(sourceImage, 380, 20, 80, 80)
                                ctx.globalCompositeOperation = "source-over"  // 恢复默认混合模式

                                // 5. 图像切片绘制 - 绘制图像的一部分
                                ctx.drawImage(sourceImage,
                                              50, 50, 50, 50,    // 源图像切片区域
                                              480, 20, 80, 80)   // 目标位置和大小
                            } else {
                                // 图像加载中的占位符显示
                                ctx.fillStyle = "#E0E0E0"
                                ctx.fillRect(20, 20, 150, 150)
                                ctx.fillStyle = "#666"
                                ctx.font = "14px Arial"
                                ctx.textAlign = "center"
                                ctx.fillText("加载中...", 95, 95)
                            }
                        }
                    }

                    // 图像操作控制按钮
                    Row {
                        spacing: 15
                        anchors.horizontalCenter: parent.horizontalCenter
                        
                        // 重绘图像按钮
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
                        
                        // 更换图像按钮
                        Button {
                            text: "更换图像"
                            onClicked: {
                                console.log("更换图像按钮被点击")
                                // 切换到新的SVG图像
                                sourceImage.source = "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8cmVjdCB3aWR0aD0iMTUwIiBoZWlnaHQ9IjE1MCIgZmlsbD0iI0ZGNkI2QiIvPgogIDx0ZXh0IHg9Ijc1IiB5PSI3NSIgZm9udC1mYW1pbHk9IkFyaWFsIiBmb250LXNpemU9IjE0IiBmaWxsPSJ3aGl0ZSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5ldyBJbWFnZTwvdGV4dD4KICA8Y2lyY2xlIGN4PSI3NSIgY3k9IjQwIiByPSIxNSIgZmlsbD0iI0ZGRDkzRCIvPgo8L3N2Zz4="
                            }
                        }
                    }
                    
                    // 清除效果定时器
                    Timer {
                        id: clearTimer
                        interval: 1000  // 1秒延迟
                        onTriggered: {
                            imageCanvas.isClearing = false
                            imageCanvas.requestPaint()
                        }
                    }
                }
            }

            // 高级路径和文本效果示例 - 演示复杂绘制技术
            GroupBox {
                title: "高级路径与文本效果"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter

                // 高级绘制Canvas - 展示复杂路径和文本特效
                Canvas {
                    id: advancedCanvas
                    width: parent.width - 20
                    height: 220
                    anchors.horizontalCenter: parent.horizontalCenter

                    property real time: 0  // 动画时间计数器

                    // 高级绘制事件处理 - 演示复杂路径和文本效果
                    onPaint: {
                        var ctx = getContext("2d")
                        ctx.clearRect(0, 0, width, height)

                        // 复杂路径示例 - 绘制动态花朵函数
                        function drawFlower(x, y, size, petals, rotation) {
                            ctx.save()
                            ctx.translate(x, y)  // 移动到花朵中心
                            ctx.rotate(rotation)  // 应用旋转

                            // 设置花瓣样式
                            ctx.fillStyle = "#FF6B6B"
                            ctx.strokeStyle = "#FF8E8E"
                            ctx.lineWidth = 2

                            // 绘制花瓣
                            for (var i = 0; i < petals; i++) {
                                ctx.save()
                                var angle = (i * 2 * Math.PI / petals)  // 计算花瓣角度
                                ctx.rotate(angle)

                                // 绘制椭圆形花瓣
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

                        // 绘制多个动态花朵
                        drawFlower(100, 80, 30, 6, time * 0.01)    // 6瓣花，慢速旋转
                        drawFlower(200, 100, 25, 5, -time * 0.02)  // 5瓣花，反向旋转
                        drawFlower(300, 70, 35, 8, time * 0.015)   // 8瓣花，中速旋转

                        // 圆形路径文本效果
                        ctx.save()
                        ctx.translate(400, 100)

                        // 绘制圆形路径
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

                        // 渐变文本效果
                        var gradient = ctx.createLinearGradient(500, 50, 600, 150)
                        gradient.addColorStop(0, "#E17055")    // 起始颜色
                        gradient.addColorStop(0.5, "#FDCB6E")  // 中间颜色
                        gradient.addColorStop(1, "#00B894")    // 结束颜色

                        ctx.font = "bold 20px Arial"
                        ctx.fillStyle = gradient
                        ctx.fillText("渐变文本", 500, 100)

                        // 阴影文本效果
                        ctx.shadowColor = "rgba(0, 0, 0, 0.5)"  // 阴影颜色
                        ctx.shadowBlur = 10                     // 阴影模糊度
                        ctx.shadowOffsetX = 3                   // 阴影X偏移
                        ctx.shadowOffsetY = 3                   // 阴影Y偏移

                        ctx.fillStyle = "#FD79A8"
                        ctx.fillText("阴影文本", 500, 150)

                        ctx.shadowColor = "transparent"  // 清除阴影设置
                    }

                    // 高级动画定时器 - 驱动花朵旋转动画
                    Timer {
                        interval: 50  // 20fps更新频率
                        running: true
                        repeat: true
                        onTriggered: {
                            advancedCanvas.time += 1
                            advancedCanvas.requestPaint()  // 触发重绘
                        }
                    }
                }
            }
        }

        // 性能优化提示区域 - 提供Canvas使用的最佳实践建议
            GroupBox {
                title: "性能优化提示"
                width: parent.width - 60
                anchors.horizontalCenter: parent.horizontalCenter
                
                Column {
                    spacing: 10
                    width: parent.width
                    anchors.margins: 15

                    // 性能优化建议列表
                    Text {
                        text: "• 只在必要时调用 requestPaint() - 避免不必要的重绘"
                        font.pixelSize: 13
                        color: "#666"
                    }

                    Text {
                        text: "• 使用 clip() 限制绘制区域 - 提高绘制效率"
                        font.pixelSize: 13
                        color: "#666"
                    }

                    Text {
                        text: "• 避免在动画中频繁创建渐变和图案 - 预先创建并复用"
                        font.pixelSize: 13
                        color: "#666"
                    }

                    Text {
                        text: "• 使用 save() 和 restore() 管理状态 - 避免状态污染"
                        font.pixelSize: 13
                        color: "#666"
                    }

                    Text {
                        text: "• 对于静态内容，考虑缓存到图像 - 减少重复绘制"
                        font.pixelSize: 13
                        color: "#666"
                    }
                }
            }
    }
}
