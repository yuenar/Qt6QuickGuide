/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Canvas 动画示例主窗口
 * 文件名:     CanvasAnimationExample.qml
 * 模块功能:  
 * 			- 提供Canvas动画示例的主界面
 * 			- 集成基本动画、粒子系统、波形动画页面
 * 			- 支持滑动切换不同示例页面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      Canvas绘制动画功能的综合展示窗口
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 800
    height: 800
    visible: true
    title: qsTr("Canvas 动画示例")

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "Canvas 动画示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        // 基本动画示例
        GroupBox {
            title: "基本动画 - 旋转与缩放"
            width: parent.width

            height: 200

            Canvas {
                id: basicAnimationCanvas

                anchors.fill: parent
                property real rotationAngle: 0
                property real scaleFactor: 1.0
                property real bounceValue: 0
                
                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)
                    
                    ctx.save()
                    // 移动到画布中心
                    ctx.translate(width / 2, height / 2)
                    // 应用旋转
                    ctx.rotate(rotationAngle * Math.PI / 180)
                    // 应用缩放
                    ctx.scale(scaleFactor, scaleFactor)
                    // 应用弹跳效果
                    ctx.translate(0, bounceValue)
                    
                    // 绘制主体
                    ctx.fillStyle = "#2196F3"
                    ctx.fillRect(-40, -40, 80, 80)
                    
                    // 绘制装饰
                    ctx.fillStyle = "#FFC107"
                    ctx.beginPath()
                    ctx.arc(0, 0, 30, 0, 2 * Math.PI)
                    ctx.fill()
                    
                    ctx.fillStyle = "white"
                    ctx.font = "bold 12px Arial"
                    ctx.textAlign = "center"
                    ctx.textBaseline = "middle"
                    ctx.fillText("Qt", 0, 0)
                    
                    ctx.restore()
                    
                    // 绘制轨道
                    ctx.strokeStyle = "#E0E0E0"
                    ctx.lineWidth = 2
                    ctx.beginPath()
                    ctx.arc(width / 2, height / 2, 70, 0, 2 * Math.PI)
                    ctx.stroke()
                }
                
                // 旋转动画
                NumberAnimation on rotationAngle {
                    from: 0
                    to: 360
                    duration: 4000
                    loops: Animation.Infinite
                }
                
                // 缩放动画
                SequentialAnimation on scaleFactor {
                    loops: Animation.Infinite
                    NumberAnimation {
                        from: 1.0; to: 1.5;
                        duration: 1000;
                        easing.type: Easing.InOutQuad
                    }
                    NumberAnimation {
                        from: 1.5; to: 1.0;
                        duration: 1000;
                        easing.type: Easing.InOutQuad
                    }
                }
                
                // 弹跳动画
                SequentialAnimation on bounceValue {
                    loops: Animation.Infinite
                    NumberAnimation {
                        from: 0; to: -20;
                        duration: 500;
                        easing.type: Easing.OutQuad
                    }
                    NumberAnimation {
                        from: -20; to: 0;
                        duration: 500;
                        easing.type: Easing.InQuad
                    }
                }
                
                // 监听属性变化并重绘
                onRotationAngleChanged: requestPaint()
                onScaleFactorChanged: requestPaint()
                onBounceValueChanged: requestPaint()
            }
        }

        // 粒子系统示例
        GroupBox {
            title: "粒子系统"
            width: parent.width
            height: 200

            Canvas {
                id: particleCanvas
                anchors.fill: parent
                
                property real time: 0
                
                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)
                    
                    // 绘制多个粒子
                    for (var i = 0; i < 50; i++) {
                        // 计算粒子位置
                        var angle = (i * 7.2 + time) * Math.PI / 180
                        var radius = 50 + 20 * Math.sin(i * 0.5 + time * 0.01)
                        var x = width / 2 + radius * Math.cos(angle)
                        var y = height / 2 + radius * Math.sin(angle)
                        
                        // 计算粒子大小和颜色
                        var size = 3 + 2 * Math.sin(i + time * 0.02)
                        var hue = (i * 7.2 + time) % 360
                        
                        // 绘制粒子
                        ctx.fillStyle = Qt.hsla(hue / 360, 0.8, 0.6, 0.8)
                        ctx.beginPath()
                        ctx.arc(x, y, size, 0, 2 * Math.PI)
                        ctx.fill()
                        
                        // 绘制粒子轨迹
                        ctx.strokeStyle = Qt.hsla(hue / 360, 0.8, 0.6, 0.3)
                        ctx.lineWidth = 1
                        ctx.beginPath()
                        ctx.moveTo(x, y)
                        var trailX = x - 10 * Math.cos(angle)
                        var trailY = y - 10 * Math.sin(angle)
                        ctx.lineTo(trailX, trailY)
                        ctx.stroke()
                    }
                    
                    // 绘制中心圆
                    ctx.fillStyle = "#333"
                    ctx.beginPath()
                    ctx.arc(width / 2, height / 2, 10, 0, 2 * Math.PI)
                    ctx.fill()
                }
                
                Timer {
                    interval: 16
                    running: true
                    repeat: true
                    onTriggered: {
                        particleCanvas.time += 1
                        particleCanvas.requestPaint()
                    }
                }
            }
        }

        // 波形动画示例 - 演示正弦波动画效果
        GroupBox {
            title: "波形动画"
            width: parent.width
            height: 200

            // 波形动画Canvas - 展示多层波浪效果
            Canvas {
                id: waveCanvas
                anchors.fill: parent
                
                property real time: 0           // 动画时间
                property real amplitude: 20     // 波形振幅
                property real frequency: 0.02   // 波形频率
                property real speed: 0.1        // 波形速度
                
                // 波形绘制事件处理 - 绘制多层波浪
                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)
                    
                    // 定义多个波形层，不同颜色、相位、速度
                    var waves = [
                        { color: "#2196F3", offset: 0, speed: 0.08 },           // 蓝色波
                        { color: "#4CAF50", offset: Math.PI / 2, speed: 0.12 }, // 绿色波，相位差90度
                        { color: "#FF9800", offset: Math.PI, speed: 0.1 }       // 橙色波，相位差180度
                    ]
                    
                    // 绘制每个波形
                    waves.forEach(function(wave, index) {
                        ctx.strokeStyle = wave.color
                        ctx.lineWidth = 3
                        ctx.beginPath()
                        
                        // 逐点计算波形路径
                        for (var x = 0; x < width; x += 2) {
                            var y = height / 2 + amplitude * Math.sin(
                                x * frequency + time * wave.speed + wave.offset
                            )
                            
                            if (x === 0) {
                                ctx.moveTo(x, y)  // 起始点
                            } else {
                                ctx.lineTo(x, y)  // 连接到下一点
                            }
                        }
                        
                        ctx.stroke()
                    })
                    
                    // 绘制水面填充效果
                    var gradient = ctx.createLinearGradient(0, height / 2, 0, height)
                    gradient.addColorStop(0, "rgba(33, 150, 243, 0.3)")  // 顶部半透明
                    gradient.addColorStop(1, "rgba(33, 150, 243, 0.1)")  // 底部更透明
                    
                    ctx.fillStyle = gradient
                    ctx.beginPath()
                    ctx.moveTo(0, height / 2)
                    
                    // 绘制主波形的填充区域
                    for (var x = 0; x < width; x += 2) {
                        var y = height / 2 + amplitude * Math.sin(x * frequency + time * 0.08)
                        ctx.lineTo(x, y)
                    }
                    
                    // 闭合路径形成填充区域
                    ctx.lineTo(width, height)
                    ctx.lineTo(0, height)
                    ctx.closePath()
                    ctx.fill()
                }
                
                // 波形动画定时器 - 驱动波浪动画
                Timer {
                    interval: 16  // 60fps更新频率
                    running: true
                    repeat: true
                    onTriggered: {
                        waveCanvas.time += 1
                        waveCanvas.requestPaint()  // 触发重绘
                    }
                }
            }
            
            // 波形参数控制面板
            Row {
                spacing: 10
                
                // 振幅控制
                Text {
                    text: "振幅:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Slider {
                    from: 5      // 最小振幅
                    to: 40       // 最大振幅
                    value: 20    // 默认振幅
                    onValueChanged: waveCanvas.amplitude = value
                }
                
                // 频率控制
                Text {
                    text: "频率:"
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Slider {
                    from: 0.01   // 最低频率
                    to: 0.05     // 最高频率
                    value: 0.02  // 默认频率
                    onValueChanged: waveCanvas.frequency = value
                }
            }
        }
    }
}
