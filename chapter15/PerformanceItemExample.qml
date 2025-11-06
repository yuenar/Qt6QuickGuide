import QtQuick
import QtQuick.Controls
import PerformanceItemExample 1.0

ApplicationWindow {
    id: window
    width: 900
    height: 700
    visible: true
    title: "第15章：高性能自定义组件演示"

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "高性能粒子系统演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 20
            
            Column {
                spacing: 5
                Text { text: "粒子数量: " + particleSlider.value }
                Slider {
                    id: particleSlider
                    from: 100
                    to: 5000
                    value: 1000
                    stepSize: 100
                    onValueChanged: performanceItem.particleCount = value
                }
            }
            
            Switch {
                id: animationSwitch
                text: "启用动画"
                checked: true
                onCheckedChanged: performanceItem.animationEnabled = checked
            }
        }

        Rectangle {
            width: parent.width - 40
            height: 500
            anchors.horizontalCenter: parent.horizontalCenter
            border.color: "gray"
            border.width: 1
            
            PerformanceItem {
                id: performanceItem
                anchors.fill: parent
                anchors.margins: 1
                particleCount: 1000
                animationEnabled: true
            }
        }

        Text {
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
