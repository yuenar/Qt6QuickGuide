/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Rectangle 矩形示例
 * 文件名:     RectangleExample.qml
 * 模块功能:  
 *             - 展示Rectangle基本用法
 *             - 演示圆角、边框、渐变等属性
 *             - 展示交互效果和动画
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Rectangle组件的各种使用示例
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 800
    height: 600
    visible: true
    title: qsTr("Rectangle 矩形示例")
    color: "#f5f5f5"
    
    Column {
        id: mainColumn
        
        // 布局属性
        anchors {
            fill: parent
            margins: 30
        }
        spacing: 30
        
        Text {
            id: titleText
            text: "Rectangle 矩形示例"
            
            // 字体属性
            font {
                pixelSize: 24
                bold: true
            }
            color: "#333"
        }
        
        // 第一行：基本矩形示例
        Row {
            id: basicRectanglesRow
            spacing: 30
            
            // 基本矩形
            Rectangle {
                id: basicRectangle
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: "#2196F3"
                
                Text {
                    id: basicRectText
                    text: "基本矩形"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 圆角矩形
            Rectangle {
                id: roundedRectangle
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: "#4CAF50"
                radius: 15  // 圆角半径
                
                Text {
                    id: roundedRectText
                    text: "圆角矩形\nradius: 15"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
            
            // 带边框的矩形
            Rectangle {
                id: borderedRectangle
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: "transparent"
                radius: 10
                
                // 边框属性
                border {
                    width: 3
                    color: "#FF5722"
                }
                
                Text {
                    id: borderedRectText
                    text: "边框矩形\nborder.width: 3"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "#FF5722"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
        
        // 第二行：渐变和特效
        Row {
            id: gradientEffectsRow
            spacing: 30
            
            // 渐变填充
            Rectangle {
                id: verticalGradientRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                radius: 8
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#e91e63" }
                    GradientStop { position: 1.0; color: "#9c27b0" }
                }
                
                Text {
                    id: verticalGradientText
                    text: "渐变填充"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 水平渐变
            Rectangle {
                id: horizontalGradientRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                radius: 8
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#FF9800" }
                    GradientStop { position: 1.0; color: "#FFC107" }
                }
                
                Text {
                    id: horizontalGradientText
                    text: "水平渐变"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 组合效果
            Rectangle {
                id: cardStyleRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: "#ffffff"
                radius: 12
                
                // 边框属性
                border {
                    width: 2
                    color: "#e0e0e0"
                }
                
                // 阴影效果（使用半透明矩形模拟）
                Rectangle {
                    id: shadowRect
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: -5
                    }
                    z: -1
                    
                    // 外观属性
                    color: "transparent"
                    radius: parent.radius
                    
                    // 边框属性
                    border {
                        width: 10
                        color: "#10000000"
                    }
                }
                
                Text {
                    id: cardStyleText
                    text: "卡片样式\n(带阴影)"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "#333"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
        
        // 第三行：交互效果
        Row {
            id: interactiveEffectsRow
            spacing: 30
            
            // 可点击的矩形
            Rectangle {
                id: clickableRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: clickMouseArea.pressed ? "#1976D2" : "#2196F3"
                radius: 8
                
                Text {
                    id: clickableText
                    text: "点击我\n(颜色会变)"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
                
                MouseArea {
                    id: clickMouseArea
                    anchors.fill: parent
                    
                    onClicked: {
                        console.log("矩形被点击了")
                    }
                }
            }
            
            // 悬停效果
            Rectangle {
                id: hoverRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: hoverMouseArea.containsMouse ? "#66BB6A" : "#4CAF50"
                radius: 8
                
                Text {
                    id: hoverText
                    text: "悬停效果"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                }
                
                MouseArea {
                    id: hoverMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                }
            }
            
            // 动态颜色
            Rectangle {
                id: animatedColorRect
                
                // 尺寸属性
                width: 150
                height: 100
                
                // 外观属性
                color: Qt.hsla(colorAnimation.value, 0.8, 0.6, 1.0)
                radius: 8
                
                Text {
                    id: animatedColorText
                    text: "动态颜色"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 外观属性
                    color: "white"
                    font.pixelSize: 14
                }
                
                NumberAnimation {
                    id: colorAnimation
                    target: colorAnimation
                    property: "value"
                    from: 0
                    to: 1
                    duration: 3000
                    running: true
                    loops: Animation.Infinite
                    
                    property real value: 0
                }
            }
        }
        
        // 说明文字
        Text {
            id: descriptionText
            text: "• 基本矩形：最简单的矩形\n" +
                  "• 圆角矩形：使用 radius 属性\n" +
                  "• 边框矩形：设置 border 属性\n" +
                  "• 渐变填充：使用 Gradient 对象\n" +
                  "• 交互效果：结合 MouseArea 实现"
            
            // 外观属性
            font.pixelSize: 14
            color: "#666"
            lineHeight: 1.5
        }
    }
}
