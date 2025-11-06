import QtQuick

Rectangle {
    color: "#2196F3"
    radius: 10
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        Text {
            text: "📱"
            font.pixelSize: 64
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Text {
            text: "组件 1"
            color: "white"
            font.pixelSize: 28
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Text {
            text: "这是第一个动态加载的组件"
            color: "white"
            font.pixelSize: 16
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Rectangle {
            width: 150
            height: 50
            color: "#1976D2"
            radius: 8
            anchors.horizontalCenter: parent.horizontalCenter
            
            Text {
                text: "组件1按钮"
                anchors.centerIn: parent
                color: "white"
                font.bold: true
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    console.log("组件1按钮被点击")
                }
            }
        }
        
        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            
            Rectangle {
                width: 20
                height: 20
                radius: 10
                color: "#1976D2"
            }
            
            Rectangle {
                width: 20
                height: 20
                radius: 10
                color: "#1976D2"
            }
            
            Rectangle {
                width: 20
                height: 20
                radius: 10
                color: "#1976D2"
            }
        }
    }
    
    // 组件加载完成时的动画
    Component.onCompleted: {
        console.log("组件1已加载完成")
        scaleAnimation.start()
    }
    
    NumberAnimation {
        id: scaleAnimation
        target: parent
        property: "scale"
        from: 0.5
        to: 1.0
        duration: 300
        easing.type: Easing.OutBack
    }
}