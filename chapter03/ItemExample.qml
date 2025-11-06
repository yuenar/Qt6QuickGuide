import QtQuick
import QtQuick.Window

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Item 基础示例")

    Item {
        id: root
        anchors.fill: parent
        
        // 基本几何属性
        Item {
            id: container
            width: 300
            height: 200
            x: 50
            y: 50
            
            // 变换属性
            rotation: 30        // 旋转角度
            scale: 1.2          // 缩放比例
            opacity: 0.8        // 不透明度
            
            // 裁剪属性
            clip: true          // 裁剪超出边界的子项
            
            // 可见性
            visible: true
            enabled: true       // 是否响应用户输入
            
            // z 轴顺序
            z: 1                // 绘制顺序，值越大越靠前
            
            Rectangle {
                width: 100
                height: 100
                color: "blue"
                
                // 使用 parent 引用父项
                anchors.centerIn: parent
                
                Text {
                    text: "Item 子元素"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
        }
        
        // 演示不同的变换效果
        Row {
            x: 400
            y: 50
            spacing: 20
            
            Item {
                width: 80
                height: 80
                
                Rectangle {
                    anchors.fill: parent
                    color: "red"
                    rotation: 45
                    
                    Text {
                        text: "旋转45°"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
            
            Item {
                width: 80
                height: 80
                
                Rectangle {
                    anchors.fill: parent
                    color: "green"
                    scale: 0.7
                    
                    Text {
                        text: "缩放0.7"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
            
            Item {
                width: 80
                height: 80
                
                Rectangle {
                    anchors.fill: parent
                    color: "purple"
                    opacity: 0.5
                    
                    Text {
                        text: "透明度0.5"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
        }
        
        // 演示裁剪效果
        Item {
            x: 50
            y: 300
            width: 150
            height: 100
            clip: true
            
            Rectangle {
                width: 200
                height: 150
                color: "orange"
                x: -25
                y: -25
                
                Text {
                    text: "被裁剪的内容"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 16
                }
            }
        }
        
        Text {
            x: 50
            y: 420
            text: "上方橙色矩形演示了 clip: true 的效果"
            font.pixelSize: 14
            color: "#666"
        }
        
        // z轴顺序演示
        Item {
            x: 400
            y: 250
            width: 200
            height: 150
            
            Rectangle {
                width: 100
                height: 100
                color: "lightblue"
                z: 1
                
                Text {
                    text: "z: 1"
                    anchors.centerIn: parent
                }
            }
            
            Rectangle {
                width: 100
                height: 100
                color: "lightcoral"
                x: 50
                y: 25
                z: 2
                
                Text {
                    text: "z: 2"
                    anchors.centerIn: parent
                }
            }
            
            Rectangle {
                width: 100
                height: 100
                color: "lightgreen"
                x: 25
                y: 50
                z: 0
                
                Text {
                    text: "z: 0"
                    anchors.centerIn: parent
                }
            }
        }
    }
}