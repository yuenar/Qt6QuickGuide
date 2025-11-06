import QtQuick

Rectangle {
    color: "#4CAF50"
    radius: 15
    
    Grid {
        anchors.centerIn: parent
        columns: 2
        spacing: 20
        
        Column {
            spacing: 15
            
            Text {
                text: "🎨"
                font.pixelSize: 48
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "组件 2"
                color: "white"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "设计风格组件"
                color: "white"
                font.pixelSize: 14
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        Column {
            spacing: 10
            
            Repeater {
                model: 4
                Rectangle {
                    width: 80
                    height: 30
                    color: "#388E3C"
                    radius: 15
                    
                    Text {
                        text: "项目 " + (index + 1)
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("组件2 - 项目" + (index + 1) + "被点击")
                        }
                    }
                }
            }
        }
    }
    
    // 底部装饰
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
        spacing: 5
        
        Repeater {
            model: 6
            Rectangle {
                width: 8
                height: 8
                radius: 4
                color: "#2E7D32"
                
                SequentialAnimation {
                    running: true
                    loops: Animation.Infinite
                    
                    PauseAnimation { duration: index * 100 }
                    NumberAnimation {
                        target: parent
                        property: "opacity"
                        from: 0.3
                        to: 1.0
                        duration: 500
                    }
                    NumberAnimation {
                        target: parent
                        property: "opacity"
                        from: 1.0
                        to: 0.3
                        duration: 500
                    }
                }
            }
        }
    }
    
    Component.onCompleted: {
        console.log("组件2已加载完成")
        rotationAnimation.start()
    }
    
    NumberAnimation {
        id: rotationAnimation
        target: parent
        property: "rotation"
        from: -10
        to: 0
        duration: 400
        easing.type: Easing.OutElastic
    }
}