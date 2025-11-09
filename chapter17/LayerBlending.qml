/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   图层混合示例
 * 文件名:     LayerBlending.qml
 * 模块功能:  
 *             - 演示不同图层混合模式的视觉效果
 *             - 提供混合模式和透明度的实时调整
 *             - 对比不同混合算法的效果差异
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      图层混合模式演示应用，展示正常、正片叠底、滤色、叠加等混合效果
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 900
    height: 700
    title: "图层混合示例"
    
    property string currentBlendMode: "normal"    // 当前混合模式
    property real blendOpacity: 0.7               // 混合透明度
    
    // 主背景：淡蓝色渐变
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#E3F2FD" }
            GradientStop { position: 1.0; color: "#BBDEFB" }
        }
        
        // 标题文字
        Text {
            text: "图层混合模式演示"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.topMargin: 30
            font.pixelSize: 24
            font.bold: true
            color: "#1976D2"
        }
        
        // 混合效果展示区域：显示不同混合模式的效果
        Rectangle {
            id: blendContainer
            width: 500
            height: 400
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 20
            color: "transparent"
            border.color: "#90A4AE"
            border.width: 2
            radius: 10
            
            // 背景图层：作为混合的基础源图层
            Rectangle {
                id: sourceLayer
                width: 300
                height: 300
                anchors.centerIn: parent
                anchors.horizontalCenterOffset: -50
                color: "#FF5722"    // 橙红色
                radius: 150         // 圆形
                
                // 渐变效果：增加视觉层次
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#FF8A65" }
                    GradientStop { position: 1.0; color: "#D84315" }
                }
                
                Text {
                    anchors.centerIn: parent
                    text: "源图层\n(橙色圆)"
                    color: "white"
                    font.pixelSize: 18
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                }
                
                // 装饰图案：环形分布的白色圆点
                Repeater {
                    model: 8
                    Rectangle {
                        width: 20
                        height: 20
                        radius: 10
                        color: "white"
                        opacity: 0.3
                        // 圆形分布计算
                        x: 140 + 80 * Math.cos(index * Math.PI / 4)
                        y: 140 + 80 * Math.sin(index * Math.PI / 4)
                    }
                }
            }
            
            // 混合图层：根据混合模式显示不同的视觉效果
            Item {
                id: blendLayer
                width: 300
                height: 300
                anchors.centerIn: parent
                anchors.horizontalCenterOffset: 50
                
                // Normal模式：标准透明度混合
                Rectangle {
                    anchors.fill: parent
                    visible: currentBlendMode === "normal"
                    color: "#2196F3"        // 蓝色
                    opacity: blendOpacity   // 可调透明度
                    radius: 150             // 圆形
                    
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#64B5F6" }
                        GradientStop { position: 1.0; color: "#1565C0" }
                    }
                    
                    Text {
                        anchors.centerIn: parent
                        text: "混合图层\n(蓝色圆)"
                        color: "white"
                        font.pixelSize: 18
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                // Multiply模式：正片叠底效果，产生更深的颜色
                Rectangle {
                    anchors.fill: parent
                    visible: currentBlendMode === "multiply"
                    color: "#4A148C"              // 深紫色模拟混合结果
                    opacity: blendOpacity * 1.2   // 增强效果
                    radius: 150
                    
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#7B1FA2" }
                        GradientStop { position: 1.0; color: "#2E0854" }
                    }
                    
                    Text {
                        anchors.centerIn: parent
                        text: "正片叠底\n(深色混合)"
                        color: "white"
                        font.pixelSize: 16
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                // Screen模式：滤色效果，产生更亮的颜色
                Rectangle {
                    anchors.fill: parent
                    visible: currentBlendMode === "screen"
                    color: "#FFB74D"              // 亮橙色模拟混合结果
                    opacity: blendOpacity * 0.8   // 减弱效果
                    radius: 150
                    
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#FFCC80" }
                        GradientStop { position: 1.0; color: "#FF8F00" }
                    }
                    
                    Text {
                        anchors.centerIn: parent
                        text: "滤色模式\n(亮色混合)"
                        color: "white"
                        font.pixelSize: 16
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                // Overlay模式：叠加效果，增强对比度
                Rectangle {
                    anchors.fill: parent
                    visible: currentBlendMode === "overlay"
                    radius: 150
                    
                    // 多色渐变模拟叠加效果
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#E91E63" }
                        GradientStop { position: 0.5; color: "#9C27B0" }
                        GradientStop { position: 1.0; color: "#673AB7" }
                    }
                    
                    opacity: blendOpacity
                    
                    Text {
                        anchors.centerIn: parent
                        text: "叠加模式\n(对比增强)"
                        color: "white"
                        font.pixelSize: 16
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }
                    
                    // 特殊效果：添加高光模拟叠加的亮部增强
                    Rectangle {
                        width: 100
                        height: 100
                        radius: 50
                        color: "white"
                        opacity: 0.3
                        anchors.centerIn: parent
                        anchors.horizontalCenterOffset: -50
                        anchors.verticalCenterOffset: -50
                    }
                }
                
                // 装饰图案：黄色圆点环形分布
                Repeater {
                    model: 6
                    Rectangle {
                        width: 15
                        height: 15
                        radius: 7.5
                        color: "yellow"
                        opacity: 0.6
                        // 六边形分布计算
                        x: 140 + 100 * Math.cos(index * Math.PI / 3)
                        y: 140 + 100 * Math.sin(index * Math.PI / 3)
                    }
                }
            }
        }
        
        // 控制面板：提供混合模式和透明度的交互控制
        Column {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 30
            spacing: 20
            
            Text {
                text: "混合模式控制"
                font.pixelSize: 18
                font.bold: true
                color: "#1976D2"
            }
            
            // 混合模式选择
            Column {
                spacing: 10
                
                Text {
                    text: "混合模式:"
                    font.pixelSize: 14
                    color: "#424242"
                }
                
                ComboBox {
                    id: blendModeCombo
                    width: 200
                    // 混合模式选项列表
                    model: [
                        { text: "正常 (Normal)", value: "normal" },
                        { text: "正片叠底 (Multiply)", value: "multiply" },
                        { text: "滤色 (Screen)", value: "screen" },
                        { text: "叠加 (Overlay)", value: "overlay" }
                    ]
                    textRole: "text"
                    valueRole: "value"
                    currentIndex: 0
                    
                    // 混合模式切换处理
                    onCurrentValueChanged: {
                        currentBlendMode = currentValue
                        console.log("切换混合模式:", currentValue)
                    }
                }
            }
            
            // 透明度控制
            Column {
                spacing: 10
                
                Text {
                    text: "透明度:"
                    font.pixelSize: 14
                    color: "#424242"
                }
                
                Slider {
                    id: opacitySlider
                    width: 200
                    from: 0.1           // 最小透明度
                    to: 1.0             // 最大透明度
                    value: 0.7          // 默认透明度
                    
                    // 实时更新透明度
                    onValueChanged: {
                        blendOpacity = value
                    }
                }
                
                Text {
                    text: Math.round(opacitySlider.value * 100) + "%"
                    font.pixelSize: 14
                    color: "#666666"
                }
            }
            
            // 重置按钮：恢复默认设置
            Button {
                text: "重置"
                width: 200
                onClicked: {
                    blendModeCombo.currentIndex = 0
                    opacitySlider.value = 0.7
                }
            }
        }
        
        // 说明文字：介绍不同混合模式的特点
        Column {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 30
            spacing: 5
            
            Text {
                text: "不同混合模式的视觉效果对比"
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: 16
                color: "#1976D2"
                font.bold: true
            }
            
            Text {
                text: "• 正常：标准透明度混合  • 正片叠底：产生更深的颜色  • 滤色：产生更亮的颜色  • 叠加：增强对比度"
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: 12
                color: "#666666"
            }
        }
    }
}