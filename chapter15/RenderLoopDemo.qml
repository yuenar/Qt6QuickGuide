/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   渲染循环演示页面
 * 文件名:     RenderLoopDemo.qml
 * 模块功能:  
 * 			- 演示场景图渲染循环机制
 * 			- 监控渲染性能和FPS
 * 			- 展示渲染时序控制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      展示Qt Quick场景图的渲染循环工作原理
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick 
import QtQuick.Controls 
import RenderLoopDemo 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 800
    height: 600
    visible: true
    title: "第15章：渲染循环演示"

    Column {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            // 标题文本
            text: "场景图渲染循环演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            // 控制面板
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 20
            
            Switch {
                id: profilingSwitch
                
                // 性能分析开关
                text: "启用性能分析"
                
                // 切换性能分析状态
                onCheckedChanged: renderItem.enableProfiling = checked
            }
            
            Text {
                id: statsText
                
                // 性能统计显示
                text: "FPS: 0"
                font.pixelSize: 16
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        CustomRenderItem {
            id: renderItem
            
            // 自定义渲染组件
            width: parent.width - 40
            height: 400
            anchors.horizontalCenter: parent.horizontalCenter
            
            // 渲染统计信号处理
            onRenderStatsChanged: function(fps, renderTime) {
                // 更新性能统计显示
                statsText.text = "FPS: " + fps + " | 渲染时间: " + renderTime + "ms"
            }
            
            Timer {
                // 渲染循环定时器
                running: true
                repeat: true
                interval: 16 // 约60 FPS的刷新率
                
                // 触发渲染更新
                onTriggered: renderItem.update()
            }
        }

        Text {
            // 说明文本
            text: "这个示例展示了场景图的渲染循环机制\n" +
                  "• beforeRendering信号在渲染开始前触发\n" +
                  "• afterRendering信号在渲染完成后触发\n" +
                  "• 可以监控渲染性能和FPS"
            font.pixelSize: 14
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
