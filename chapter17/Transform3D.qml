import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "3D变换示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Item {
            anchors.centerIn: parent
            width: 200
            height: 200
            
            Rectangle {
                id: cube
                anchors.fill: parent
                color: "#4CAF50"
                border.color: "#2E7D32"
                border.width: 2
                
                transform: [
                    Rotation {
                        id: rotationX
                        axis { x: 1; y: 0; z: 0 }
                        angle: 0
                    },
                    Rotation {
                        id: rotationY
                        axis { x: 0; y: 1; z: 0 }
                        angle: 0
                    }
                ]
                
                Text {
                    anchors.centerIn: parent
                    text: "3D立方体"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                SequentialAnimation on transform {
                    running: true
                    loops: Animation.Infinite
                    
                    ParallelAnimation {
                        NumberAnimation {
                            target: rotationX
                            property: "angle"
                            from: 0
                            to: 360
                            duration: 3000
                        }
                        NumberAnimation {
                            target: rotationY
                            property: "angle"
                            from: 0
                            to: 360
                            duration: 2000
                        }
                    }
                }
            }
        }
        
        Column {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            spacing: 10
            
            Text {
                text: "3D变换控制"
                font.pixelSize: 18
                font.bold: true
            }
            
            Slider {
                id: xRotationSlider
                width: 200
                from: 0
                to: 360
                value: 0
                onValueChanged: rotationX.angle = value
            }
            
            Text {
                text: "X轴旋转: " + Math.round(xRotationSlider.value) + "°"
            }
            
            Slider {
                id: yRotationSlider
                width: 200
                from: 0
                to: 360
                value: 0
                onValueChanged: rotationY.angle = value
            }
            
            Text {
                text: "Y轴旋转: " + Math.round(yRotationSlider.value) + "°"
            }
        }
    }
}