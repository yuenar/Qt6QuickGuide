import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "图层混合示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Row {
            anchors.centerIn: parent
            spacing: 50
            
            // 源图层
            Rectangle {
                width: 200
                height: 200
                color: "#FF5722"
                radius: 20
                
                Text {
                    anchors.centerIn: parent
                    text: "源图层"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                layer.enabled: true
                layer.effect: DropShadow {
                    color: "#80000000"
                    horizontalOffset: 5
                    verticalOffset: 5
                    radius: 10
                }
            }
            
            // 混合图层
            Rectangle {
                width: 200
                height: 200
                color: "#2196F3"
                radius: 20
                opacity: 0.7
                
                Text {
                    anchors.centerIn: parent
                    text: "混合图层"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                layer.enabled: true
                layer.effect: Glow {
                    color: "#2196F3"
                    radius: 20
                    samples: 17
                }
            }
        }
        
        Column {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 20
            spacing: 10
            
            Text {
                text: "混合模式控制"
                font.pixelSize: 18
                font.bold: true
            }
            
            ComboBox {
                width: 200
                model: ["Normal", "Multiply", "Screen", "Overlay"]
                currentIndex: 0
            }
            
            Slider {
                id: opacitySlider
                width: 200
                from: 0
                to: 1
                value: 0.7
            }
            
            Text {
                text: "透明度: " + Math.round(opacitySlider.value * 100) + "%"
            }
        }
    }
}