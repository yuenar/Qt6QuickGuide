/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   噪声扰动效果
 * 文件名:     NoiseEffect.qml
 * 模块功能:  
 *             - 实现基于着色器的噪声扰动效果
 *             - 提供噪声强度的实时调节
 *             - 支持动画效果的开关控制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      噪声效果演示，展示Qt Quick着色器的图像处理能力
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Item {
    // 主布局：垂直排列的效果展示
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 标题文字
        Text {
            text: "噪声扰动效果"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        // 对比展示：原始图像与噪声效果
        Row {
            spacing: 50
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 原始图像：作为对比参考
            Rectangle {
                width: 300
                height: 200
                color: "lightblue"
                
                Text {
                    anchors.centerIn: parent
                    text: "原始图像"
                    font.pixelSize: 24
                    color: "darkblue"
                }
            }
            
            // 噪声效果：应用着色器的图像处理
            Item {
                width: 300
                height: 200
                
                // 源图像：启用layer以便作为着色器纹理
                Rectangle {
                    id: noiseSource
                    anchors.fill: parent
                    color: "lightblue"
                    layer.enabled: true        // 启用图层渲染
                    layer.smooth: true         // 平滑渲染
                    
                    Text {
                        anchors.centerIn: parent
                        text: "噪声效果"
                        font.pixelSize: 24
                        color: "darkblue"
                    }
                }
                
                // 着色器效果：应用噪声扰动
                ShaderEffect {
                    anchors.fill: parent
                    property variant source: noiseSource        // 源纹理
                    property real time: 0                       // 时间参数（用于动画）
                    property real noiseScale: noiseScaleSlider.value  // 噪声强度
                    
                    fragmentShader: "qrc:/qt/qml/ShaderEffects/noise.frag.qsb"
                    
                    // 时间动画：驱动噪声的动态变化
                    NumberAnimation on time {
                        running: animationCheckBox.checked
                        loops: Animation.Infinite
                        from: 0
                        to: 10
                        duration: 5000
                    }
                }
            }
        }
        
        // 控制面板：调节噪声效果参数
        Column {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 噪声强度控制
            Row {
                spacing: 20
                
                Text { 
                    text: "噪声强度:" 
                    anchors.verticalCenter: parent.verticalCenter
                }
                // 噪声强度滑块
                Slider {
                    id: noiseScaleSlider
                    from: 1
                    to: 50
                    value: 10
                    stepSize: 0.5
                    anchors.verticalCenter: parent.verticalCenter
                }
                // 强度数值显示
                Text {
                    text: noiseScaleSlider.value.toFixed(1)
                    anchors.verticalCenter: parent.verticalCenter
                    width: 40
                }
            }
            
            // 动画控制和重置按钮
            Row {
                spacing: 20
                anchors.horizontalCenter: parent.horizontal               
                // 动画开关
                CheckBox {
                    id: animationCheckBox
                    text: "动画效果"
                    checked: true
                }
                
                // 重置按钮：恢复默认设置
                Button {
                    text: "重置"
                    onClicked: {
                        noiseScaleSlider.value = 10
                        animationCheckBox.checked = true
                    }
                }
            }
        }
        
        // 效果说明文字
        Text {
            text: "噪声强度越大，扰动效果越明显"
            font.pixelSize: 12
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}
