import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 600
    visible: true
    title: qsTr("Rectangle 矩形示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Text {
            text: "Rectangle 矩形示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }
        
        // 第一行：基本矩形示例
        Row {
            spacing: 30
            
            // 基本矩形
            Rectangle {
                width: 150
                height: 100
                color: "#2196F3"
                
                Text {
                    text: "基本矩形"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 圆角矩形
            Rectangle {
                width: 150
                height: 100
                color: "#4CAF50"
                radius: 15  // 圆角半径
                
                Text {
                    text: "圆角矩形\nradius: 15"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
            
            // 带边框的矩形
            Rectangle {
                width: 150
                height: 100
                color: "transparent"
                border.width: 3
                border.color: "#FF5722"
                radius: 10
                
                Text {
                    text: "边框矩形\nborder.width: 3"
                    anchors.centerIn: parent
                    color: "#FF5722"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
        
        // 第二行：渐变和特效
        Row {
            spacing: 30
            
            // 渐变填充
            Rectangle {
                width: 150
                height: 100
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#e91e63" }
                    GradientStop { position: 1.0; color: "#9c27b0" }
                }
                radius: 8
                
                Text {
                    text: "渐变填充"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 水平渐变
            Rectangle {
                width: 150
                height: 100
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#FF9800" }
                    GradientStop { position: 1.0; color: "#FFC107" }
                }
                radius: 8
                
                Text {
                    text: "水平渐变"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
            }
            
            // 组合效果
            Rectangle {
                width: 150
                height: 100
                color: "#ffffff"
                border.width: 2
                border.color: "#e0e0e0"
                radius: 12
                
                // 阴影效果（使用半透明矩形模拟）
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: -5
                    color: "transparent"
                    border.width: 10
                    border.color: "#10000000"
                    radius: parent.radius
                    z: -1
                }
                
                Text {
                    text: "卡片样式\n(带阴影)"
                    anchors.centerIn: parent
                    color: "#333"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
        
        // 第三行：交互效果
        Row {
            spacing: 30
            
            // 可点击的矩形
            Rectangle {
                id: clickableRect
                width: 150
                height: 100
                color: mouseArea1.pressed ? "#1976D2" : "#2196F3"
                radius: 8
                
                Text {
                    text: "点击我\n(颜色会变)"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                }
                
                MouseArea {
                    id: mouseArea1
                    anchors.fill: parent
                    onClicked: {
                        console.log("矩形被点击了")
                    }
                }
            }
            
            // 悬停效果
            Rectangle {
                width: 150
                height: 100
                color: mouseArea2.containsMouse ? "#66BB6A" : "#4CAF50"
                radius: 8
                
                Text {
                    text: "悬停效果"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
                
                MouseArea {
                    id: mouseArea2
                    anchors.fill: parent
                    hoverEnabled: true
                }
            }
            
            // 动态颜色
            Rectangle {
                width: 150
                height: 100
                color: Qt.hsla(colorAnimation.value, 0.8, 0.6, 1.0)
                radius: 8
                
                Text {
                    text: "动态颜色"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
                
                NumberAnimation {
                    id: colorAnimation
                    target: colorAnimation
                    property: "value"
                    from: 0
                    to: 1
                    duration: 3000
                    running: true
                    loops: Animation.Infinite
                    property real value: 0
                }
                

            }
        }
        
        // 说明文字
        Text {
            text: "• 基本矩形：最简单的矩形\n" +
                  "• 圆角矩形：使用 radius 属性\n" +
                  "• 边框矩形：设置 border 属性\n" +
                  "• 渐变填充：使用 Gradient 对象\n" +
                  "• 交互效果：结合 MouseArea 实现"
            font.pixelSize: 14
            color: "#666"
            lineHeight: 1.5
        }
    }
}
