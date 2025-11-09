/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   高性能自定义组件演示页面
 * 文件名:     PerformanceItemExample.qml
 * 模块功能:  
 * 			- 演示高性能粒子系统
 * 			- 展示场景图优化技术
 * 			- 提供性能参数调节界面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      使用场景图实现高性能粒子渲染
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import PerformanceItemExample 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 900
    height: 700
    visible: true
    title: "第15章：高性能自定义组件演示"

    Column {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            // 标题文本
            text: "高性能粒子系统演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            // 控制面板
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 20
            
            Column {
                // 粒子数量控制
                spacing: 5
                
                Text { 
                    // 显示当前粒子数量
                    text: "粒子数量: " + particleSlider.value 
                }
                
                Slider {
                    id: particleSlider
                    
                    // 粒子数量范围：100-5000
                    from: 100
                    to: 5000
                    value: 1000
                    stepSize: 100
                    
                    // 实时更新粒子数量
                    onValueChanged: performanceItem.particleCount = value
                }
            }
            
            Switch {
                id: animationSwitch
                
                // 动画开关控制
                text: "启用动画"
                checked: true
                
                // 切换动画状态
                onCheckedChanged: performanceItem.animationEnabled = checked
            }
        }

        Rectangle {
            // 粒子系统容器
            width: parent.width - 40
            height: 500
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 边框样式
            border.color: "gray"
            border.width: 1
            
            PerformanceItem {
                id: performanceItem
                
                // 填充整个容器
                anchors.fill: parent
                anchors.margins: 1
                
                // 默认粒子参数
                particleCount: 1000
                animationEnabled: true
            }
        }

        Text {
            // 说明文本
            text: "这个示例展示了使用场景图实现高性能粒子系统\n" +
                  "• 直接操作GPU几何体和材质\n" +
                  "• 避免QML属性绑定的开销\n" +
                  "• 可以处理数千个粒子而保持流畅"
            font.pixelSize: 14
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
