/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   多行文本编辑示例
 * 文件名:     TextEditExample.qml
 * 模块功能:  
 * 			- 演示基本多行文本编辑器
 * 			- 演示带工具栏的文本编辑器
 * 			- 演示只读文本显示
 * 			- 演示文本格式化功能
 * 			- 演示字符统计功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      演示TextEdit组件的多行文本编辑功能和工具栏集成
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 800
    visible: true
    title: qsTr("TextEdit 多行文本编辑示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Text {
            text: "TextEdit 多行文本编辑示例"
            font.pixelSize: 28
            font.bold: true
            color: "#333"
        }
        
        // 基本多行文本编辑器
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "1. 基本多行文本编辑器"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            Rectangle {
                width: parent.width
                height: 200
                color: "white"
                border.color: basicTextEdit.activeFocus ? "#2196F3" : "#e0e0e0"
                border.width: 2
                radius: 8
                
                Flickable {
                    id: basicFlickable
                    anchors.fill: parent
                    anchors.margins: 15
                    contentWidth: basicTextEdit.paintedWidth
                    contentHeight: basicTextEdit.paintedHeight
                    clip: true
                    
                    TextEdit {
                        id: basicTextEdit
                        width: basicFlickable.width
                        height: Math.max(basicFlickable.height, paintedHeight)
                        font.pixelSize: 16
                        wrapMode: TextEdit.Wrap
                        selectByMouse: true
                        color: "#333"
                        
                        text: "这是一个多行文本编辑器。\n\n" +
                              "你可以：\n" +
                              "• 输入多行文本\n" +
                              "• 使用 Ctrl+A 全选\n" +
                              "• 使用 Ctrl+C/V 复制粘贴\n" +
                              "• 鼠标选择文本\n\n" +
                              "试着输入更多内容吧！"
                    }
                }
                
                // 滚动条指示器
                Rectangle {
                    width: 8
                    height: parent.height * (basicFlickable.height / basicFlickable.contentHeight)
                    color: "#BDBDBD"
                    radius: 4
                    anchors.right: parent.right
                    anchors.rightMargin: 2
                    y: basicFlickable.contentY * (parent.height / basicFlickable.contentHeight)
                    visible: basicFlickable.contentHeight > basicFlickable.height
                }
            }
            
            Row {
                spacing: 10
                
                Text {
                    text: "字符数: " + basicTextEdit.text.length
                    font.pixelSize: 12
                    color: "#666"
                }
                
                Text {
                    text: "行数: " + basicTextEdit.lineCount
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
        
        // 带工具栏的编辑器
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "2. 带工具栏的文本编辑器"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            // 工具栏
            Rectangle {
                width: parent.width
                height: 50
                color: "#f8f9fa"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                Row {
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 10
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: advancedTextEdit.font.bold ? "#2196F3" : "#e0e0e0"
                        radius: 5
                        
                        Text {
                            text: "粗体"
                            anchors.centerIn: parent
                            color: parent.color === "#2196F3" ? "white" : "#666"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                advancedTextEdit.font.bold = !advancedTextEdit.font.bold
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: advancedTextEdit.font.italic ? "#4CAF50" : "#e0e0e0"
                        radius: 5
                        
                        Text {
                            text: "斜体"
                            anchors.centerIn: parent
                            color: parent.color === "#4CAF50" ? "white" : "#666"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                advancedTextEdit.font.italic = !advancedTextEdit.font.italic
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: "#FF9800"
                        radius: 5
                        
                        Text {
                            text: "清除"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                advancedTextEdit.text = ""
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 30
                        color: "#9C27B0"
                        radius: 5
                        
                        Text {
                            text: "插入时间"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                var now = new Date()
                                var timeString = now.toLocaleString()
                                advancedTextEdit.insert(advancedTextEdit.cursorPosition, timeString)
                            }
                        }
                    }
                }
                
                Row {
                    anchors.right: parent.right
                    anchors.rightMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 10
                    
                    Text {
                        text: "字体大小:"
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 12
                        color: "#666"
                    }
                    
                    Row {
                        spacing: 5
                        
                        Rectangle {
                            width: 25
                            height: 25
                            color: "#e0e0e0"
                            radius: 3
                            
                            Text {
                                text: "-"
                                anchors.centerIn: parent
                                font.pixelSize: 16
                                font.bold: true
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (advancedTextEdit.font.pixelSize > 10) {
                                        advancedTextEdit.font.pixelSize -= 2
                                    }
                                }
                            }
                        }
                        
                        Text {
                            text: advancedTextEdit.font.pixelSize
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 12
                            color: "#333"
                            width: 20
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        Rectangle {
                            width: 25
                            height: 25
                            color: "#e0e0e0"
                            radius: 3
                            
                            Text {
                                text: "+"
                                anchors.centerIn: parent
                                font.pixelSize: 16
                                font.bold: true
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (advancedTextEdit.font.pixelSize < 24) {
                                        advancedTextEdit.font.pixelSize += 2
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            // 编辑器
            Rectangle {
                width: parent.width
                height: 250
                color: "white"
                border.color: advancedTextEdit.activeFocus ? "#2196F3" : "#e0e0e0"
                border.width: 2
                radius: 8
                
                Flickable {
                    id: advancedFlickable
                    anchors.fill: parent
                    anchors.margins: 15
                    contentWidth: advancedTextEdit.paintedWidth
                    contentHeight: advancedTextEdit.paintedHeight
                    clip: true
                    
                    TextEdit {
                        id: advancedTextEdit
                        width: advancedFlickable.width
                        height: Math.max(advancedFlickable.height, paintedHeight)
                        font.pixelSize: 16
                        wrapMode: TextEdit.Wrap
                        selectByMouse: true
                        color: "#333"
                        
                        text: "欢迎使用高级文本编辑器！\n\n" +
                              "功能特点：\n" +
                              "• 可调节字体大小\n" +
                              "• 支持粗体和斜体\n" +
                              "• 可插入当前时间\n" +
                              "• 支持文本选择和复制\n\n" +
                              "试试上方的工具栏按钮吧！"
                        
                        onTextChanged: {
                            wordCountInfo.updateCount()
                        }
                    }
                }
                
                // 滚动条
                Rectangle {
                    width: 8
                    height: parent.height * (advancedFlickable.height / advancedFlickable.contentHeight)
                    color: "#BDBDBD"
                    radius: 4
                    anchors.right: parent.right
                    anchors.rightMargin: 2
                    y: advancedFlickable.contentY * (parent.height / advancedFlickable.contentHeight)
                    visible: advancedFlickable.contentHeight > advancedFlickable.height
                }
            }
            
            // 状态栏
            Rectangle {
                id: wordCountInfo
                width: parent.width
                height: 40
                color: "#f8f9fa"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                property int wordCount: 0
                property int charCount: 0
                
                function updateCount() {
                    charCount = advancedTextEdit.text.length
                    var words = advancedTextEdit.text.trim().split(/\s+/)
                    wordCount = words[0] === "" ? 0 : words.length
                }
                
                Row {
                    anchors.left: parent.left
                    anchors.leftMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 20
                    
                    Text {
                        text: "字符数: " + wordCountInfo.charCount
                        font.pixelSize: 12
                        color: "#666"
                    }
                    
                    Text {
                        text: "单词数: " + wordCountInfo.wordCount
                        font.pixelSize: 12
                        color: "#666"
                    }
                    
                    Text {
                        text: "行数: " + advancedTextEdit.lineCount
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
                
                Text {
                    text: "光标位置: " + advancedTextEdit.cursorPosition
                    anchors.right: parent.right
                    anchors.rightMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
                
                Component.onCompleted: updateCount()
            }
        }
        
        // 只读文本显示
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "3. 只读文本显示"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            Rectangle {
                width: parent.width
                height: 150
                color: "#f8f9fa"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                Flickable {
                    anchors.fill: parent
                    anchors.margins: 15
                    contentWidth: readOnlyText.paintedWidth
                    contentHeight: readOnlyText.paintedHeight
                    clip: true
                    
                    TextEdit {
                        id: readOnlyText
                        width: parent.width
                        height: Math.max(parent.height, paintedHeight)
                        font.pixelSize: 14
                        wrapMode: TextEdit.Wrap
                        readOnly: true
                        selectByMouse: true
                        color: "#666"
                        
                        text: "这是一个只读文本区域。\n\n" +
                              "特点：\n" +
                              "• 不能编辑内容\n" +
                              "• 可以选择文本\n" +
                              "• 可以复制文本\n" +
                              "• 支持滚动查看\n\n" +
                              "常用于显示帮助信息、日志内容或其他不需要编辑的文本。"
                    }
                }
            }
        }
    }
}