import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    title: "属性绑定机制"
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 简单属性绑定
        Rectangle {
            id: master
            width: 200
            height: 100
            color: "#2196F3"
            
            Text {
                text: "主控方块\n宽度: " + master.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        Rectangle {
            id: slave
            // 绑定到 master 的宽度
            width: master.width
            height: 100
            color: "#4CAF50"
            
            Text {
                text: "跟随方块\n宽度: " + slave.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        // 控制滑块
        Row {
            spacing: 15
            
            Text {
                text: "调整宽度:"
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 300
                height: 40
                color: "#f0f0f0"
                radius: 20
                
                Rectangle {
                    id: slider
                    width: 40
                    height: 40
                    radius: 20
                    color: "#FF9800"
                    x: 0
                    
                    // 根据滑块位置更新 master 宽度
                    onXChanged: {
                        var minWidth = 100
                        var maxWidth = 400
                        var ratio = x / (parent.width - width)
                        master.width = minWidth + ratio * (maxWidth - minWidth)
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent
                        drag.axis: Drag.XAxis
                        drag.minimumX: 0
                        drag.maximumX: parent.parent.width - parent.width
                    }
                }
            }
        }
    }
}