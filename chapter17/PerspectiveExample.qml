import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "透视变换示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 50
            
            // 透视变换示例
            Item {
                width: 400
                height: 200
                
                Rectangle {
                    id: perspectiveRect
                    anchors.centerIn: parent
                    width: 200
                    height: 100
                    color: "#FF5722"
                    border.color: "#D84315"
                    border.width: 2
                    
                    transform: [
                        Rotation {
                            id: perspectiveRotation
                            axis { x: 1; y: 0; z: 0 }
                            angle: 45
                            origin.x: perspectiveRect.width / 2
                            origin.y: perspectiveRect.height / 2
                        },
                        Scale {
                            id: perspectiveScale
                            xScale: 1.0
                            yScale: 0.7
                            origin.x: perspectiveRect.width / 2
                            origin.y: perspectiveRect.height / 2
                        }
                    ]
                    
                    Text {
                        anchors.centerIn: parent
                        text: "透视效果"
                        color: "white"
                        font.pixelSize: 16
                        font.bold: true
                    }
                    
                    SequentialAnimation on transform {
                        running: true
                        loops: Animation.Infinite
                        
                        ParallelAnimation {
                            NumberAnimation {
                                target: perspectiveRotation
                                property: "angle"
                                from: 45
                                to: -45
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                            NumberAnimation {
                                target: perspectiveScale
                                property: "yScale"
                                from: 0.7
                                to: 1.2
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                        }
                        
                        ParallelAnimation {
                            NumberAnimation {
                                target: perspectiveRotation
                                property: "angle"
                                from: -45
                                to: 45
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                            NumberAnimation {
                                target: perspectiveScale
                                property: "yScale"
                                from: 1.2
                                to: 0.7
                                duration: 3000
                                easing.type: Easing.InOutQuad
                            }
                        }
                    }
                }
            }
            
            // 控制面板
            Rectangle {
                width: 400
                height: 150
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    Text {
                        text: "透视变换控制"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    Row {
                        spacing: 20
                        
                        Column {
                            spacing: 5
                            Text {
                                text: "旋转角度: " + Math.round(rotationSlider.value) + "°"
                                font.pixelSize: 12
                            }
                            Slider {
                                id: rotationSlider
                                width: 150
                                from: -90
                                to: 90
                                value: 45
                                onValueChanged: perspectiveRotation.angle = value
                            }
                        }
                        
                        Column {
                            spacing: 5
                            Text {
                                text: "Y轴缩放: " + scaleSlider.value.toFixed(2)
                                font.pixelSize: 12
                            }
                            Slider {
                                id: scaleSlider
                                width: 150
                                from: 0.3
                                to: 1.5
                                value: 0.7
                                onValueChanged: perspectiveScale.yScale = value
                            }
                        }
                    }
                }
            }
        }
    }
}