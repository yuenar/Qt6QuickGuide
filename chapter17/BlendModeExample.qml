/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   图层混合模式示例
 * 文件名:     BlendModeExample.qml
 * 模块功能:  
 *             - 演示不同的图层混合模式效果
 *             - 提供交互式控制面板调整混合参数
 *             - 展示阴影和发光效果的应用
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      图层混合模式演示应用，展示源图层与混合图层的不同混合效果
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "混合模式示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        // 主要内容区域：包含源图层和混合图层的展示
        Row {
            anchors.centerIn: parent
            spacing: 100
            
            // 源图层：作为混合的基础图层
            Column {
                spacing: 20
                
                Text {
                    text: "源图层"
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    id: sourceLayer
                    width: 200
                    height: 200
                    color: "#FF5722"  // 橙红色作为源图层颜色
                    radius: 20
                    
                    Text {
                        anchors.centerIn: parent
                        text: "源"
                        color: "white"
                        font.pixelSize: 24
                        font.bold: true
                    }
                    
                    // 启用图层效果
                    layer.enabled: true
                    layer.effect: DropShadow {
                        color: "#80000000"      // 半透明黑色阴影
                        horizontalOffset: 8     // 水平偏移
                        verticalOffset: 8       // 垂直偏移
                        radius: 16              // 阴影模糊半径
                        samples: 17             // 采样数量，影响阴影质量
                    }
                }
            }
            
            // 混合图层：与源图层进行混合的图层
            Column {
                spacing: 20
                
                Text {
                    text: "混合图层"
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    id: blendLayer
                    width: 200
                    height: 200
                    color: "#2196F3"                // 蓝色作为混合图层颜色
                    radius: 20
                    opacity: opacitySlider.value    // 透明度由滑块控制
                    
                    Text {
                        anchors.centerIn: parent
                        text: "混合"
                        color: "white"
                        font.pixelSize: 24
                        font.bold: true
                    }
                    
                    // 启用图层效果
                    layer.enabled: true
                    layer.effect: Glow {
                        color: "#2196F3"    // 发光颜色与图层颜色一致
                        radius: 20          // 发光半径
                        samples: 17         // 采样数量
                        spread: 0.3         // 发光扩散程度
                    }
                }
            }
        }
        
        // 控制面板：提供混合参数的交互式调整
        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            width: 250
            height: 300
            color: "white"
            border.color: "#ddd"
            border.width: 1
            radius: 10
            
            Column {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 15
                
                Text {
                    text: "混合控制"
                    font.pixelSize: 18
                    font.bold: true
                }
                
                // 混合模式选择
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "混合模式:"
                        font.pixelSize: 14
                    }
                    
                    ComboBox {
                        id: blendModeCombo
                        width: parent.width
                        // 提供多种混合模式选项
                        model: ["Normal", "Multiply", "Screen", "Overlay", "Darken", "Lighten"]
                        currentIndex: 0
                    }
                }
                
                // 透明度控制
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "透明度: " + Math.round(opacitySlider.value * 100) + "%"
                        font.pixelSize: 14
                    }
                    
                    Slider {
                        id: opacitySlider
                        width: parent.width
                        from: 0
                        to: 1
                        value: 0.8  // 默认透明度80%
                    }
                }
                
                // 发光强度控制
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "发光强度: " + Math.round(glowSlider.value)
                        font.pixelSize: 14
                    }
                    
                    Slider {
                        id: glowSlider
                        width: parent.width
                        from: 0
                        to: 30
                        value: 20
                        // 实时更新发光效果
                        onValueChanged: {
                            if (blendLayer.layer.effect) {
                                blendLayer.layer.effect.radius = value
                            }
                        }
                    }
                }
                
                // 重置按钮
                Button {
                    text: "重置"
                    width: parent.width
                    onClicked: {
                        // 恢复所有参数到默认值
                        opacitySlider.value = 0.8
                        glowSlider.value = 20
                        blendModeCombo.currentIndex = 0
                    }
                }
            }
        }
        
        // 底部说明文字
        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.margins: 20
            text: "图层混合模式演示"
            font.pixelSize: 16
            color: "#666"
        }
    }
}