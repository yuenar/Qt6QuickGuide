import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "立方体示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Item {
            anchors.centerIn: parent
            width: 300
            height: 300
            
            Rectangle {
                id: cube
                anchors.centerIn: parent
                width: 150
                height: 150
                color: "#4CAF50"
                border.color: "#2E7D32"
                border.width: 3
                
                transform: [
                    Rotation {
                        id: rotationX
                        axis { x: 1; y: 0; z: 0 }
                        angle: 30
                        origin.x: cube.width / 2
                        origin.y: cube.height / 2
                    },
                    Rotation {
                        id: rotationY
                        axis { x: 0; y: 1; z: 0 }
                        angle: 45
                        origin.x: cube.width / 2
                        origin.y: cube.height / 2
                    }
                ]
                
                Text {
                    anchors.centerIn: parent
                    text: "3D立方体"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                // 添加阴影效果
                Rectangle {
                    anchors.top: parent.bottom
                    anchors.left: parent.left
                    anchors.leftMargin: 20
                    anchors.topMargin: 10
                    width: parent.width
                    height: parent.height
                    color: "#80000000"
                    opacity: 0.3
                    transform: [
                        Rotation {
                            axis { x: 1; y: 0; z: 0 }
                            angle: 90
                        }
                    ]
                }
                
                SequentialAnimation on transform {
                    running: true
                    loops: Animation.Infinite
                    
                    ParallelAnimation {
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 30
                            to: 60
                            duration: 2000
                        }
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 45
                            to: 405
                            duration: 4000
                        }
                    }
                    
                    ParallelAnimation {
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 60
                            to: 30
                            duration: 2000
                        }
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 405
                            to: 45
                            duration: 4000
                        }
                    }
                }
            }
        }
        
        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.margins: 20
            text: "3D立方体旋转动画示例"
            font.pixelSize: 18
            color: "#666"
        }
    }
}