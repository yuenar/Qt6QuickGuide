import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 500
    visible: true
    title: "属性值源示例"
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 40
        
        // Binding 对象
        Rectangle {
            id: bindingDemo
            width: 200
            height: 100
            color: "#2196F3"
            
            property bool useBinding: true
            
            Binding {
                target: bindingDemo
                property: "color"
                value: "#4CAF50"
                when: bindingDemo.useBinding
            }
            
            Text {
                text: "点击切换绑定"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: parent.useBinding = !parent.useBinding
            }
        }
        
        // Timer 属性值源
        Rectangle {
            width: 200
            height: 100
            color: timerRect.active ? "#FF9800" : "#E0E0E0"
            
            property bool active: false
            
            Text {
                text: "定时器: " + (parent.active ? "运行中" : "已停止")
                anchors.centerIn: parent
                color: parent.active ? "white" : "#666"
            }
            
            Timer {
                id: timerRect
                interval: 1000
                running: true
                repeat: true
                onTriggered: parent.active = !parent.active
            }
        }
        
        // Animation 属性值源
        Rectangle {
            id: animRect
            width: 100
            height: 100
            color: "#9C27B0"
            
            SequentialAnimation on rotation {
                loops: Animation.Infinite
                running: true
                
                NumberAnimation {
                    from: 0
                    to: 360
                    duration: 2000
                    easing.type: Easing.InOutQuad
                }
                
                PauseAnimation {
                    duration: 500
                }
            }
            
            Text {
                text: "旋转"
                anchors.centerIn: parent
                color: "white"
            }
        }
        
        // 属性绑定表达式
        Row {
            spacing: 20
            
            Rectangle {
                id: sourceRect
                width: 80
                height: 80
                color: "#F44336"
                
                property int counter: 0
                
                Text {
                    text: parent.counter
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: parent.counter++
                }
            }
            
            Text {
                text: "→"
                font.pixelSize: 32
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 80
                height: 80
                color: "#4CAF50"
                
                // 绑定到 sourceRect.counter
                property int value: sourceRect.counter * 2
                
                Text {
                    text: parent.value
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
            }
        }
    }
}
