import QtQuick 
import QtQuick.Controls 

// 优化的ListView委托
Rectangle {
    id: root
    height: 80
    color: model.isActive ? "#e8f5e8" : "#f5f5f5"
    border.color: model.isActive ? "green" : "lightgray"
    border.width: 1
    
    property bool animationEnabled: true
    
    Row {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 15
        
        // 状态指示器
        Rectangle {
            width: 12
            height: 12
            radius: 6
            color: model.isActive ? "green" : "gray"
            anchors.verticalCenter: parent.verticalCenter
            
            // 优化：只在需要时启用动画
            SequentialAnimation on opacity {
                running: root.animationEnabled && model.isActive
                loops: Animation.Infinite
                NumberAnimation { to: 0.3; duration: 1000 }
                NumberAnimation { to: 1.0; duration: 1000 }
            }
        }
        
        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5
            width: parent.width - 150
            
            Text {
                text: model.title
                font.pixelSize: 16
                font.bold: true
                color: model.isActive ? "darkgreen" : "black"
                elide: Text.ElideRight
                width: parent.width
            }
            
            Text {
                text: model.description
                font.pixelSize: 12
                color: "gray"
                elide: Text.ElideRight
                width: parent.width
            }
            
            Text {
                text: "分类: " + model.category
                font.pixelSize: 10
                color: "darkgray"
            }
        }
        
        // 进度条
        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5
            width: 100
            
            Text {
                text: model.value + "%"
                font.pixelSize: 14
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            ProgressBar {
                width: parent.width
                from: 0
                to: 100
                value: model.value
                
                // 优化：减少不必要的重绘
                background: Rectangle {
                    color: "#e0e0e0"
                    radius: 3
                }
                
                contentItem: Rectangle {
                    width: parent.visualPosition * parent.width
                    height: parent.height
                    radius: 3
                    color: model.value > 70 ? "green" : model.value > 40 ? "orange" : "red"
                }
            }
        }
    }
    
    // 鼠标悬停效果
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        
        onEntered: {
            root.color = Qt.lighter(root.color, 1.1)
        }
        
        onExited: {
            root.color = model.isActive ? "#e8f5e8" : "#f5f5f5"
        }
        
        onClicked: {
            console.log("Clicked item:", model.title)
        }
    }
}