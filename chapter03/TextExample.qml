import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 700
    visible: true
    title: qsTr("Text 文本示例")
    color: "white"
    
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60
        
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 25
            
            Text {
                text: "Text 文本显示示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            // 基本文本
            Rectangle {
                width: parent.width
                height: 60
                color: "#f8f9fa"
                radius: 8
                
                Text {
                    text: "这是一段基本文本"
                    font.pixelSize: 16
                    anchors.centerIn: parent
                }
            }
            
            // 字体属性
            Rectangle {
                width: parent.width
                height: 80
                color: "#e3f2fd"
                radius: 8
                
                Column {
                    anchors.centerIn: parent
                    spacing: 5
                    
                    Text {
                        text: "自定义字体样式"
                        font.family: "Arial"
                        font.pixelSize: 20
                        font.bold: true
                        font.italic: true
                        color: "#2196F3"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: "font.family: Arial, font.bold: true, font.italic: true"
                        font.pixelSize: 12
                        color: "#666"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
            
            // 文本对齐
            Rectangle {
                width: parent.width
                height: 100
                color: "#e8f5e9"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10
                    
                    Text {
                        text: "文本对齐示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#4CAF50"
                    }
                    
                    Text {
                        text: "左对齐文本 (默认)"
                        width: parent.width
                        horizontalAlignment: Text.AlignLeft
                        font.pixelSize: 14
                    }
                    
                    Text {
                        text: "居中对齐文本"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: 14
                        color: "#4CAF50"
                    }
                    
                    Text {
                        text: "右对齐文本"
                        width: parent.width
                        horizontalAlignment: Text.AlignRight
                        font.pixelSize: 14
                    }
                }
            }
            
            // 文本换行
            Rectangle {
                width: parent.width
                height: 120
                color: "#fff3e0"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10
                    
                    Text {
                        text: "文本换行示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#FF9800"
                    }
                    
                    Text {
                        text: "这是一段很长的文本，需要自动换行。当文本超过指定宽度时，会自动在合适的位置换行显示。wrapMode 属性控制换行行为。"
                        width: parent.width - 30
                        wrapMode: Text.WordWrap
                        font.pixelSize: 14
                        lineHeight: 1.3
                    }
                }
            }
            
            // 文本省略
            Rectangle {
                width: parent.width
                height: 80
                color: "#fce4ec"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10
                    
                    Text {
                        text: "文本省略示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#E91E63"
                    }
                    
                    Text {
                        text: "这是一段会被省略的很长文本内容，超出部分会显示省略号"
                        width: 300
                        elide: Text.ElideRight  // 右侧省略
                        font.pixelSize: 14
                    }
                }
            }
            
            // 富文本（HTML）
            Rectangle {
                width: parent.width
                height: 100
                color: "#f3e5f5"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10
                    
                    Text {
                        text: "富文本示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#9C27B0"
                    }
                    
                    Text {
                        text: "<b>粗体</b> <i>斜体</i> <u>下划线</u> " +
                              "<font color='red'>红色文本</font> " +
                              "<font size='5'>大字体</font>"
                        textFormat: Text.RichText
                        font.pixelSize: 14
                    }
                }
            }
            
            // 文本阴影和样式
            Rectangle {
                width: parent.width
                height: 100
                color: "#e1f5fe"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15
                    
                    Text {
                        text: "文本样式示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#00BCD4"
                    }
                    
                    Row {
                        spacing: 30
                        
                        Text {
                            text: "凸起效果"
                            font.pixelSize: 18
                            font.bold: true
                            color: "#673AB7"
                            style: Text.Raised
                            styleColor: "#E1BEE7"
                        }
                        
                        Text {
                            text: "凹陷效果"
                            font.pixelSize: 18
                            font.bold: true
                            color: "#795548"
                            style: Text.Sunken
                            styleColor: "#D7CCC8"
                        }
                        
                        Text {
                            text: "轮廓效果"
                            font.pixelSize: 18
                            font.bold: true
                            color: "#FF5722"
                            style: Text.Outline
                            styleColor: "#FFCCBC"
                        }
                    }
                }
            }
            
            // 文本链接
            Rectangle {
                width: parent.width
                height: 80
                color: "#e8eaf6"
                radius: 8
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10
                    
                    Text {
                        text: "文本链接示例"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#3F51B5"
                    }
                    
                    Text {
                        text: "访问 <a href='https://www.qt.io'>Qt 官网</a> 了解更多信息"
                        textFormat: Text.RichText
                        font.pixelSize: 14
                        onLinkActivated: function(link) {
                            console.log("点击了链接: " + link)
                            // Qt.openUrlExternally(link)
                        }
                        
                        // 悬停时改变鼠标样式
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: parent.hoveredLink ? Qt.PointingHandCursor : Qt.ArrowCursor
                            acceptedButtons: Qt.NoButton
                        }
                    }
                }
            }
        }
    }
}