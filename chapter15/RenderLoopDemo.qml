import QtQuick 
import QtQuick.Controls 
import Chapter15.RenderLoop 1.0

ApplicationWindow {
    id: window
    width: 800
    height: 600
    visible: true
    title: "第15章：渲染循环演示"

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "场景图渲染循环演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 20
            
            Switch {
                id: profilingSwitch
                text: "启用性能分析"
                onCheckedChanged: renderItem.enableProfiling = checked
            }
            
            Text {
                id: statsText
                text: "FPS: 0"
                font.pixelSize: 16
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        CustomRenderItem {
            id: renderItem
            width: parent.width - 40
            height: 400
            anchors.horizontalCenter: parent.horizontalCenter
            
            onRenderStatsChanged: function(fps, renderTime) {
                statsText.text = "FPS: " + fps + " | 渲染时间: " + renderTime + "ms"
            }
            
            // 添加连续更新以演示渲染循环
            Timer {
                running: true
                repeat: true
                interval: 16 // ~60 FPS
                onTriggered: renderItem.update()
            }
        }

        Text {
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