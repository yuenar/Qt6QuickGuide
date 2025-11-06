import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("Row 行布局示例")
    color: "#f5f5f5"
    
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60
        
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 40
            
            Text {
                text: "Row 行布局示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            // 基本行布局
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "1. 基本行布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle { 
                        width: 80; height: 60; color: "#2196F3"; radius: 5
                        Text { text: "1"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle { 
                        width: 80; height: 60; color: "#4CAF50"; radius: 5
                        Text { text: "2"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle { 
                        width: 80; height: 60; color: "#FF9800"; radius: 5
                        Text { text: "3"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle { 
                        width: 80; height: 60; color: "#F44336"; radius: 5
                        Text { text: "4"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                }
                
                Text {
                    text: "spacing: 10 - 元素间距为10像素"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 自定义间距
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "2. 自定义间距"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 30
                    
                    Rectangle { 
                        width: 60; height: 60; color: "#9C27B0"; radius: 30
                        Text { text: "A"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle { 
                        width: 60; height: 60; color: "#9C27B0"; radius: 30
                        Text { text: "B"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                    Rectangle { 
                        width: 60; height: 60; color: "#9C27B0"; radius: 30
                        Text { text: "C"; anchors.centerIn: parent; color: "white"; font.bold: true }
                    }
                }
                
                Text {
                    text: "spacing: 30 - 更大的元素间距"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 右对齐（RTL布局）
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "3. 右对齐布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 400
                    height: 80
                    color: "#f8f9fa"
                    border.color: "#dee2e6"
                    border.width: 1
                    radius: 8
                    
                    Row {
                        anchors.fill: parent
                 anchors.margins: 15
                        spacing: 10
                        layoutDirection: Qt.RightToLeft
                        
                        Rectangle { 
                            width: 70; height: 50; color: "#00BCD4"; radius: 5
                            Text { text: "第一"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                        }
                        Rectangle { 
                            width: 70; height: 50; color: "#00BCD4"; radius: 5
                            Text { text: "第二"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                        }
                        Rectangle { 
                            width: 70; height: 50; color: "#00BCD4"; radius: 5
                            Text { text: "第三"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                        }
                    }
                }
                
                Text {
                    text: "layoutDirection: Qt.RightToLeft - 从右到左排列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 不同高度的垂直对齐
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "4. 不同高度元素的对齐"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 15
                    
                    Rectangle { 
                        width: 60; height: 40; color: "#E91E63"; radius: 5
                        Text { text: "短"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                    }
                    Rectangle { 
                        width: 60; height: 80; color: "#E91E63"; radius: 5
                        Text { text: "高"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                    }
                    Rectangle { 
                        width: 60; height: 60; color: "#E91E63"; radius: 5
                        Text { text: "中"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                    }
                    Rectangle { 
                        width: 60; height: 100; color: "#E91E63"; radius: 5
                        Text { text: "很高"; anchors.centerIn: parent; color: "white"; font.pixelSize: 12 }
                    }
                }
                
                Text {
                    text: "Row 会自动对齐到顶部，不同高度的元素从顶部开始排列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 包含不同类型的元素
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "5. 混合元素类型"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 15
                    
                    // 图标占位符
                    Rectangle {
                        width: 50
                        height: 50
                        color: "#673AB7"
                        radius: 25
                        
                        Text {
                            text: "📱"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                        }
                    }
                    
                    Text {
                        text: "带图标的文本内容"
                        font.pixelSize: 18
                        anchors.verticalCenter: parent.verticalCenter
                        color: "#333"
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#2196F3"
                        radius: 5
                        
                        Text {
                            text: "按钮"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("按钮被点击")
                            }
                        }
                    }
                }
                
                Text {
                    text: "Row 可以包含任意类型的元素：Rectangle、Text、Image等"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 动态添加元素
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "6. 动态元素"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    id: dynamicRow
                    spacing: 10
                    
                    property int itemCount: 3
                    
                    Repeater {
                        model: dynamicRow.itemCount
                        
                        Rectangle {
                            width: 50
                            height: 50
                            color: "#795548"
                            radius: 5
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "添加"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicRow.itemCount < 8) {
                                    dynamicRow.itemCount++
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: "#F44336"
                        radius: 5
                        
                        Text {
                            text: "删除"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicRow.itemCount > 1) {
                                    dynamicRow.itemCount--
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "使用 Repeater 可以动态生成 Row 中的元素"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}