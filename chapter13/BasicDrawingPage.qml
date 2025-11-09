/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   基本绘制功能页面
 * 文件名:     BasicDrawingPage.qml
 * 模块功能:  
 * 			- 演示Canvas的基本绘制功能
 * 			- 展示各种图形绘制方法
 * 			- 演示交互式绘制功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示Canvas基本绘制能力
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Page {
    id: basicDrawingPage
    
    title: "基本绘制功能"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 10

        // 页面标题
        Text {
            text: "基本绘制功能"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        // 基本绘制Canvas - 演示各种基本图形的绘制
        Canvas {
            id: basicCanvas
            width: parent.width
            height: 200

            property bool shouldClear: false
            property bool shouldDraw: true

            // 组件完成后自动绘制
            Component.onCompleted: {
                requestPaint()
            }

            // 绘制内容函数 - 包含各种基本图形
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

                // 绘制填充矩形
                ctx.fillStyle = "#FF6B6B"
                ctx.fillRect(10, 10, 60, 40)

                // 绘制描边矩形
                ctx.strokeStyle = "#4ECDC4"
                ctx.lineWidth = 3
                ctx.strokeRect(80, 10, 60, 40)

                // 绘制圆形
                ctx.fillStyle = "#45B7D1"
                ctx.beginPath()
                ctx.arc(40, 80, 25, 0, 2 * Math.PI)  // 圆心(40,80)，半径25
                ctx.fill()

                // 绘制线条路径
                ctx.strokeStyle = "#96CEB4"
                ctx.lineWidth = 2
                ctx.beginPath()
                ctx.moveTo(80, 70)   // 起点
                ctx.lineTo(140, 90)  // 第一条线
                ctx.lineTo(120, 120) // 第二条线
                ctx.stroke()

                // 绘制文本
                ctx.fillStyle = "#333333"
                ctx.font = "16px Arial"
                ctx.fillText("Canvas 绘制", 10, 140)

                // 绘制线性渐变
                var gradient = ctx.createLinearGradient(10, 160, 150, 160)
                gradient.addColorStop(0, "#FF7675")  // 起始颜色
                gradient.addColorStop(1, "#74B9FF")  // 结束颜色
                ctx.fillStyle = gradient
                ctx.fillRect(10, 150, 140, 20)
            }

            // 绘制事件处理
            onPaint: {
                drawContent()
            }
        }

        // 控制按钮行 - 重绘和清除功能
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter

            // 重绘按钮
            Button {
                text: "重绘"
                onClicked: {
                    console.log("重绘基本画布")
                    basicCanvas.shouldClear = false
                    basicCanvas.shouldDraw = true
                    basicCanvas.requestPaint()
                }
            }

            // 清除按钮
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

        // 交互式绘制区域标题
        Text {
            text: "交互式绘制"
            font.pixelSize: 16
            font.bold: true
            color: "#666"
        }

        // 交互式绘制容器
        Rectangle {
            width: parent.width
            height: 300
            border.color: "#666"
            border.width: 2
            
            // 交互式Canvas - 支持鼠标绘制
            Canvas {
                id: interactiveCanvas
                anchors.fill: parent
                anchors.margins: 2

                property real lastX      // 上一个鼠标X坐标
                property real lastY      // 上一个鼠标Y坐标
                property string currentColor: "#333333"  // 当前画笔颜色
                property int brushSize: 3                // 画笔大小

                // 清除画布函数
                function clear() {
                    var ctx = getContext('2d')
                    ctx.reset()
                    requestPaint()
                }

                // 绘制事件 - 绘制鼠标轨迹
                onPaint: {
                    var ctx = getContext('2d')
                    ctx.lineWidth = brushSize
                    ctx.strokeStyle = currentColor
                    ctx.lineCap = "round"     // 圆形线帽
                    ctx.lineJoin = "round"    // 圆形连接
                    ctx.beginPath()
                    ctx.moveTo(lastX, lastY)
                    lastX = drawArea.mouseX
                    lastY = drawArea.mouseY
                    ctx.lineTo(lastX, lastY)
                    ctx.stroke()
                }

                // 鼠标交互区域
                MouseArea {
                    id: drawArea
                    anchors.fill: parent
                    
                    // 鼠标按下时记录起始位置
                    onPressed: {
                        interactiveCanvas.lastX = mouseX
                        interactiveCanvas.lastY = mouseY
                    }
                    
                    // 鼠标移动时触发绘制
                    onPositionChanged: {
                        interactiveCanvas.requestPaint()
                    }
                }
            }
        }

        // 颜色选择器和工具栏
        Row {
            spacing: 5

            // 红色画笔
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

            // 蓝色画笔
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

            // 绿色画笔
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

            // 黑色画笔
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

            // 清除按钮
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

        // 画笔大小显示
        Text {
            text: "画笔大小: " + Math.round(interactiveCanvas.brushSize)
            font.pixelSize: 12
            color: "#666"
        }

        // 画笔大小滑块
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