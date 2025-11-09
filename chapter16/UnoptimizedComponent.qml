/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   未优化的组件
 * 文件名:     UnoptimizedComponent.qml
 * 模块功能:  
 * 			- 展示性能问题的反面示例
 * 			- 演示复杂绑定的性能影响
 * 			- 对比优化前后的差异
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      故意包含性能问题，用于对比演示
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    
    // 组件背景色
    color: "lightcoral"
    
    // 动画驱动值
    property real animationValue: 0
    
    // 性能问题1：复杂的绑定表达式，每次animationValue变化都会重新计算
    property real complexCalculation: Math.sin(animationValue) * Math.cos(animationValue * 2) * 100 + 
                                     Math.sqrt(animationValue * 10) * 50 +
                                     (animationValue > 0.5 ? animationValue * 200 : animationValue * 100)
    
    Column {
        // 内容布局
        anchors.centerIn: parent
        spacing: 20
        
        Text {
            // 组件标识
            text: "未优化版本"
            font.pixelSize: 18
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Rectangle {
            // 性能问题2：每次都重新计算的颜色绑定，创建新的颜色对象
            width: 200
            height: 50
            color: Qt.rgba(
                Math.abs(Math.sin(root.animationValue)),
                Math.abs(Math.cos(root.animationValue * 1.5)),
                Math.abs(Math.sin(root.animationValue * 2)),
                1.0
            )
            
            Text {
                // 颜色值显示，频繁的字符串操作
                anchors.centerIn: parent
                text: "复杂颜色计算: " + parent.color.toString().substring(0, 7)
                color: "white"
                font.pixelSize: 12
            }
        }
        
        Text {
            // 性能问题3：多层嵌套的条件绑定，每次都要重新评估所有条件
            text: root.animationValue < 0.2 ? "阶段1" :
                  root.animationValue < 0.4 ? "阶段2" :
                  root.animationValue < 0.6 ? "阶段3" :
                  root.animationValue < 0.8 ? "阶段4" : "阶段5"
            font.pixelSize: 16
            
            // 同样的条件判断重复进行，浪费CPU
            color: root.animationValue < 0.2 ? "red" :
                   root.animationValue < 0.4 ? "orange" :
                   root.animationValue < 0.6 ? "yellow" :
                   root.animationValue < 0.8 ? "green" : "blue"
        }
        
        Text {
            // 性能问题4：频繁的字符串拼接和数值格式化
            text: "值: " + root.complexCalculation.toFixed(2) + 
                  " | 动画: " + root.animationValue.toFixed(3) +
                  " | 状态: " + (root.animationValue > 0.5 ? "高" : "低")
            font.pixelSize: 14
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
        // 连续动画导致频繁的绑定更新，触发所有性能问题
        running: true
        loops: Animation.Infinite
        NumberAnimation { to: 1; duration: 2000 }
        NumberAnimation { to: 0; duration: 2000 }
    }
}