/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   优化后的组件
 * 文件名:     OptimizedComponent.qml
 * 模块功能:  
 * 			- 展示属性绑定优化技巧
 * 			- 演示缓存计算结果
 * 			- 控制更新频率
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      演示QML性能优化的最佳实践
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期:2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    
    // 组件背景色
    color: "lightgreen"
    
    // 动画驱动值
    property real animationValue: 0
    
    // 优化1：缓存复杂计算结果，避免重复计算
    property real cachedCalculation: 0
    
    // 优化2：使用函数而非绑定处理复杂逻辑
    function updateComplexCalculation() {
        // 复杂的数学计算，缓存结果避免每帧重复计算
        cachedCalculation = Math.sin(animationValue) * Math.cos(animationValue * 2) * 100 + 
                           Math.sqrt(animationValue * 10) * 50 +
                           (animationValue > 0.5 ? animationValue * 200 : animationValue * 100);
    }
    
    // 优化3：缓存颜色计算，避免频繁的颜色对象创建
    property color cachedColor: "red"
    function updateColor() {
        // 基于动画值计算颜色，缓存结果
        cachedColor = Qt.rgba(
            Math.abs(Math.sin(animationValue)),
            Math.abs(Math.cos(animationValue * 1.5)),
            Math.abs(Math.sin(animationValue * 2)),
            1.0
        );
    }
    
    // 优化4：缓存状态文本和颜色，避免频繁字符串操作
    property string stageText: "阶段1"
    property color stageColor: "red"
    function updateStage() {
        // 根据动画值更新阶段状态
        if (animationValue < 0.2) {
            stageText = "阶段1";
            stageColor = "red";
        } else if (animationValue < 0.4) {
            stageText = "阶段2";
            stageColor = "orange";
        } else if (animationValue < 0.6) {
            stageText = "阶段3";
            stageColor = "yellow";
        } else if (animationValue < 0.8) {
            stageText = "阶段4";
            stageColor = "green";
        } else {
            stageText = "阶段5";
            stageColor = "blue";
        }
    }
    
    Timer {
        id: updateTimer
        
        // 优化5：使用Timer控制更新频率，降低CPU使用率
        interval: 50 // 20 FPS更新，而非每帧更新
        running: true
        repeat: true
        
        onTriggered: {
            // 批量更新所有计算结果
            root.updateComplexCalculation();
            root.updateColor();
            root.updateStage();
        }
    }
    
    Column {
        // 内容布局
        anchors.centerIn: parent
        spacing: 20
        
        Text {
            // 组件标识
            text: "优化版本"
            font.pixelSize: 18
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Rectangle {
            // 颜色展示区域
            width: 200
            height: 50
            color: root.cachedColor
            
            Text {
                // 颜色值显示
                anchors.centerIn: parent
                text: "缓存颜色: " + parent.color.toString().substring(0, 7)
                color: "white"
                font.pixelSize: 12
            }
        }
        
        Text {
            // 阶段状态显示
            text: root.stageText
            font.pixelSize: 16
            color: root.stageColor
        }
        
        Text {
            id: infoText
            
            // 优化6：减少字符串拼接频率，使用Connections控制更新
            font.pixelSize: 14
            
            Connections {
                target: updateTimer
                
                function onTriggered() {
                    // 定时更新信息文本，而非实时绑定
                    infoText.text = "值: " + root.cachedCalculation.toFixed(2) + 
                                   " | 动画: " + root.animationValue.toFixed(3) +
                                   " | 状态: " + (root.animationValue > 0.5 ? "高" : "低");
                }
            }
        }
        
        ProgressBar {
            // 进度条显示动画值
            width: 200
            from: 0
            to: 1
            value: root.animationValue
        }
    }
    
    SequentialAnimation on animationValue {
        // 驱动动画，与未优化版本保持一致
        running: true
        loops: Animation.Infinite
        NumberAnimation { to: 1; duration: 2000 }
        NumberAnimation { to: 0; duration: 2000 }
    }
}