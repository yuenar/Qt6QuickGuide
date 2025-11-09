/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   3D变换效果示例
 * 文件名:     ThreeDEffect.qml
 * 模块功能:  
 *             - 演示复杂的3D变换效果
 *             - 实现交互式的3D卡片旋转
 *             - 展示3D轮播效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      3D效果综合演示，展示Qt Quick的高级3D变换能力
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "3D变换效果示例"
    
    // 深色背景：突出3D效果
    Rectangle {
        anchors.fill: parent
        color: "#2c3e50"
    }
    
    // 主标题
    Text {
        text: "3D变换效果示例"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "white"
        style: Text.Outline
        styleColor: "black"
    }
    
    // 3D旋转卡片：中心展示区域
    Item {
        id: cardContainer
        anchors.centerIn: parent
        width: 400
        height: 400
        
        // 主卡片：支持3D变换的矩形
        Rectangle {
            id: card
            anchors.centerIn: parent
            width: 300
            height: 300
            color: "#3498db"
            radius: 15
            
            // 3D变换组合：旋转和缩放
            transform: [
                // X轴旋转：上下翻转
                Rotation {
                    id: rotationX
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 1; y: 0; z: 0 }
                    angle: 0
                },
                // Y轴旋转：左右翻转
                Rotation {
                    id: rotationY
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 0; y: 1; z: 0 }
                    angle: 0
                },
                // 缩放变换：支持放大缩小
                Scale {
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    xScale: 1.0
                    yScale: 1.0
                    zScale: 1.0
                }
            ]
            
            // 卡片内容：显示标题和操作说明
            Column {
                anchors.centerIn: parent
                spacing: 20
                
                // 卡片标题
                Text {
                    text: "3D 旋转卡片"
                    font.pixelSize: 28
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                // 操作说明
                Text {
                    text: "拖动鼠标旋转\n滚动缩放"
                    font.pixelSize: 14
                    color: "#ecf0f1"
                    anchors.horizontalCenter: parent.horizontalCenter
                    horizontalAlignment: Text.AlignHCenter
                }
                
                // 旋转角度显示
                Row {
                    spacing: 20
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    Text {
                        text: "X: " + Math.round(rotationX.angle)
                        color: "white"
                        font.pixelSize: 12
                    }
                    
                    Text {
                        text: "Y: " + Math.round(rotationY.angle)
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
            
            // 卡片阴影：增强3D立体感
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.bottom
                anchors.topMargin: 20
                width: parent.width * 0.8
                height: 20
                radius: 10
                color: "#000000"
                opacity: 0.3
                
                // 阴影透明度动画
                Behavior on opacity {
                    NumberAnimation { duration: 200 }
                }
                
                // 阴影交互：鼠标悬停时加深
                MouseArea {
                    anchors.fill: parent
                    onEntered: parent.opacity = 0.6
                    onExited: parent.opacity = 0.3
                }
            }
        }
        
        // 鼠标交互控制：拖拽旋转和滚轮缩放
        MouseArea {
            anchors.fill: parent
            
            // 鼠标状态记录
            property real lastX: 0
            property real lastY: 0
            property real startX: 0
            property real startY: 0
            
            // 鼠标按下：记录初始位置和角度
            onPressed: (mouse) => {
                lastX = mouse.x
                lastY = mouse.y
                startX = rotationY.angle
                startY = rotationX.angle
            }
            
            // 鼠标拖拽：实时更新旋转角度
            onPositionChanged: (mouse) => {
                if (pressed) {
                    var dx = mouse.x - lastX
                    var dy = mouse.y - lastY
                    
                    // 水平拖拽控制Y轴旋转，垂直拖拽控制X轴旋转
                    rotationY.angle = startX + dx * 0.5
                    rotationX.angle = startY - dy * 0.5
                }
            }
            
            // 滚轮缩放：控制卡片大小
            onWheel: (wheel) => {
                var scale = Math.max(0.5, Math.min(2.0, card.scale + wheel.angleDelta.y / 1000))
                card.scale = scale
            }
        }
    }
    
    // 左侧控制面板：提供按钮控制
    Column {
        anchors.left: parent.left
        anchors.leftMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        // 旋转控制区域
        Column {
            spacing: 10
            
            Text {
                text: "旋转控制"
                color: "white"
                font.pixelSize: 16
                font.bold: true
            }
            
            // X轴旋转按钮
            Row {
                spacing: 10
                
                Button {
                    text: "X+"
                    onClicked: rotationX.angle += 15
                }
                
                Button {
                    text: "X-"
                    onClicked: rotationX.angle -= 15
                }
            }
            
            // Y轴旋转按钮
            Row {
                spacing: 10
                
                Button {
                    text: "Y+"
                    onClicked: rotationY.angle += 15
                }
                
                Button {
                    text: "Y-"
                    onClicked: rotationY.angle -= 15
                }
            }
        }
        
        // 缩放控制区域
        Column {
            spacing: 10
            
            Text {
                text: "缩放控制"
                color: "white"
                font.pixelSize: 16
                font.bold: true
            }
            
            // 缩放按钮
            Row {
                spacing: 10
                
                Button {
                    text: "放大"
                    onClicked: card.scale = Math.min(2.0, card.scale + 0.1)
                }
                
                Button {
                    text: "缩小"
                    onClicked: card.scale = Math.max(0.5, card.scale - 0.1)
                }
            }
            
            // 缩放比例显示
            Text {
                text: "缩放: " + (card.scale * 100).toFixed(0) + "%"
                color: "white"
                font.pixelSize: 12
            }
        }
        
        // 重置按钮：恢复初始状态
        Button {
            text: "重置"
            onClicked: {
                rotationX.angle = 0
                rotationY.angle = 0
                card.scale = 1.0
            }
        }
    }
    
    // 右侧3D轮播演示区域
    Column {
        anchors.right: parent.right
        anchors.rightMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        Text {
            text: "3D轮播效果"
            color: "white"
            font.pixelSize: 16
            font.bold: true
        }
        
        // 轮播容器
        Rectangle {
            width: 300
            height: 200
            color: "#34495e"
            radius: 10
            
            // 3D轮播实现：多个卡片的3D排列
            Item {
                anchors.fill: parent
                clip: true                    // 裁剪超出边界的内容
                
                // 轮播卡片重复器
                Repeater {
                    model: 5
                    
                    Item {
                        id: carouselItem
                        width: 200
                        height: 150
                        x: index * 180 - 360      // 初始位置分布
                        y: 25
                        
                        Rectangle {
                            anchors.fill: parent
                            color: index % 2 === 0 ? "#e74c3c" : "#3498db"
                            radius: 10
                            
                            // 3D变换：根据位置计算旋转和缩放
                            transform: [
                                // Y轴旋转：创建透视效果
                                Rotation {
                                    origin.x: width / 2
                                    origin.y: height / 2
                                    axis { x: 0; y: 1; z: 0 }
                                    angle: Math.max(-60, Math.min(60, (x + width / 2 - 150) / 300 * 120))
                                },
                                // 缩放：距离中心越远越小
                                Scale {
                                    origin.x: width / 2
                                    origin.y: height / 2
                                    xScale: 1.0 - Math.abs(x) / 600
                                    yScale: 1.0 - Math.abs(x) / 600
                                }
                            ]
                            
                            // 卡片标签
                            Text {
                                anchors.centerIn: parent
                                text: "卡片 " + (index + 1)
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                            }
                        }
                    }
                }
                
                // 轮播滚动控制：鼠标拖拽滚动
                MouseArea {
                    anchors.fill: parent
                    property real pressedX: 0
                    
                    // 记录按下位置
                    onPressed: (mouse) => {
                        pressedX = mouse.x
                    }
                    
                    // 拖拽滚动：移动所有卡片
                    onPositionChanged: (mouse) => {
                        if (pressed) {
                            var dx = mouse.x - pressedX
                            pressedX = mouse.x
                            
                            var carousel = parent
                            // 遍历所有卡片并移动
                            for (var i = 0; i < carousel.children.length; i++) {
                                var item = carousel.children[i]
                                if (item !== this) {  // 排除MouseArea自己
                                    item.x += dx
                                    // 循环滚动：超出边界时回到另一端
                                    if (item.x > 600) item.x = -600
                                    if (item.x < -600) item.x = 600
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    // 底部说明文字
    Text {
        text: "使用3D变换创建立体效果和交互式动画"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        color: "white"
        font.pixelSize: 14
        style: Text.Outline
        styleColor: "black"
    }
}