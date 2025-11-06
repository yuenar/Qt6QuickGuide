import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "混合模式示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Row {
            anchors.centerIn: parent
            spacing: 100
            
            // 源图层
            Column {
                spacing: 20
                
                Text {
                    text: "源图层"
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    id: sourceLayer
                    width: 200
                    height: 200
                    color: "#FF5722"
                    radius: 20
                    
                    Text {
                        anchors.centerIn: parent
                        text: "源"
                        color: "white"
                        font.pixelSize: 24
                        font.bold: true
                    }
                    
                    layer.enabled: true
                    layer.effect: DropShadow {
                        color: "#80000000"
                        horizontalOffset: 8
                        verticalOffset: 8
                        radius: 16
                        samples: 17
                    }
                }
            }
            
            // 混合图层
            Column {
                spacing: 20
                
                Text {
                    text: "混合图层"
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    id: blendLayer
                    width: 200
                    height: 200
                    color: "#2196F3"
                    radius: 20
                    opacity: opacitySlider.value
                    
                    Text {
                        anchors.centerIn: parent
                        text: "混合"
                        color: "white"
                        font.pixelSize: 24
                        font.bold: true
                    }
                    
                    layer.enabled: true
                    layer.effect: Glow {
                        color: "#2196F3"
                        radius: 20
                        samples: 17
                        spread: 0.3
                    }
                }
            }
        }
        
        // 控制面板
        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            width: 250
            height: 300
            color: "white"
            border.color: "#ddd"
            border.width: 1
            radius: 10
            
            Column {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 15
                
                Text {
                    text: "混合控制"
                    font.pixelSize: 18
                    font.bold: true
                }
                
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "混合模式:"
                        font.pixelSize: 14
                    }
                    
                    ComboBox {
                        id: blendModeCombo
                        width: parent.width
                        model: ["Normal", "Multiply", "Screen", "Overlay", "Darken", "Lighten"]
                        currentIndex: 0
                    }
                }
                
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "透明度: " + Math.round(opacitySlider.value * 100) + "%"
                        font.pixelSize: 14
                    }
                    
                    Slider {
                        id: opacitySlider
                        width: parent.width
                        from: 0
                        to: 1
                        value: 0.8
                    }
                }
                
                Column {
                    spacing: 5
                    width: parent.width
                    
                    Text {
                        text: "发光强度: " + Math.round(glowSlider.value)
                        font.pixelSize: 14
                    }
                    
                    Slider {
                        id: glowSlider
                        width: parent.width
                        from: 0
                        to: 30
                        value: 20
                        onValueChanged: {
                            if (blendLayer.layer.effect) {
                                blendLayer.layer.effect.radius = value
                            }
                        }
                    }
                }
                
                Button {
                    text: "重置"
                    width: parent.width
                    onClicked: {
                        opacitySlider.value = 0.8
                        glowSlider.value = 20
                        blendModeCombo.currentIndex = 0
                    }
                }
            }
        }
        
        Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.margins: 20
            text: "图层混合模式演示"
            font.pixelSize: 16
            color: "#666"
        }
    }
}