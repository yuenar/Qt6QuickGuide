import QtQuick 
import QtQuick.Controls 
import Chapter15.SceneGraph 1.0

ApplicationWindow {
    id: window
    width: 800
    height: 600
    visible: true
    title: "第15章：场景图机制演示"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "自定义场景图节点演示"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
        }

        // 使用自定义的FastRect组件
        FastRect {
            id: fastRect
            width: 200
            height: 100
            color: "red"
            
            // 添加动画效果
            SequentialAnimation on color {
                running: true
                loops: Animation.Infinite
                ColorAnimation { to: "blue"; duration: 1000 }
                ColorAnimation { to: "green"; duration: 1000 }
                ColorAnimation { to: "red"; duration: 1000 }
            }
            
            // 添加旋转动画
            RotationAnimation on rotation {
                running: true
                loops: Animation.Infinite
                from: 0
                to: 360
                duration: 3000
            }
        }

        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            
            Button {
                text: "红色"
                onClicked: fastRect.color = "red"
            }
            
            Button {
                text: "蓝色"
                onClicked: fastRect.color = "blue"
            }
            
            Button {
                text: "绿色"
                onClicked: fastRect.color = "green"
            }
        }

        Text {
            text: "场景图节点直接操作GPU，性能更高"
            font.pixelSize: 14
            color: "gray"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}