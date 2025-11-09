/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   文本输入控件示例
 * 文件名:     TextFieldExample.qml
 * 模块功能:  
 * 			- 演示TextField单行文本输入框
 * 			- 展示TextArea多行文本输入区域
 * 			- 演示表单验证和自定义样式
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示文本输入控件的使用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 600
    height: 700
    title: "文本输入控件"
    
    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        
        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30
            
            // TextField 示例 - 单行文本输入框
            GroupBox {
                title: "TextField 文本输入框"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本文本输入框 - 用于姓名输入
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                  text: "姓名:"
                            Layout.preferredWidth: 80
                        }
                        
                        // 基本TextField - 带占位符文本
                        TextField {
                            id: nameField
                            placeholderText: "请输入您的姓名"
                            Layout.preferredWidth: 300
                            
                            // 文本变化时的处理
                            onTextChanged: {
                                console.log("姓名:", text)
                            }
                        }
                        
                        // 填充剩余空间
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 密码输入框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "密码:"
                            Layout.preferredWidth: 80
                        }
                        
                        TextField {
                            id: passwordField
                            placeholderText: "请输入密码"
                            echoMode: TextInput.Password
                            Layout.preferredWidth: 300
                            
                            background: Rectangle {
                                implicitWidth: 200
                                implicitHeight: 40
                                color: "#FFFFFF"
                                border.color: parent.activeFocus ? "#2196F3" : "#CCCCCC"
                                border.width: 2
                                radius: 4
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 数字输入框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "年龄:"
                            Layout.preferredWidth: 80
                        }
                        
                        TextField {
                            id: ageField
                            placeholderText: "请输入年龄"
                            validator: IntValidator {
                                bottom: 0
                                top: 150
                            }
                            Layout.preferredWidth: 300
                            
                            onAccepted: {
                                console.log("年龄:", text)
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 邮箱输入框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "邮箱:"
                            Layout.preferredWidth: 80
                        }
                        
                        TextField {
                            id: emailField
                            placeholderText: "example@domain.com"
                            validator: RegularExpressionValidator {
                                regularExpression: /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/
                            }
                            Layout.preferredWidth: 300
                            
                            Rectangle {
                                anchors.fill: parent
                                color: "transparent"
                                border.color: parent.acceptableInput ? "#4CAF50" : "#F44336"
                                border.width: parent.text.length > 0 ? 2 : 0
                                radius: 4
                                z: -1
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 搜索框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "搜索:"
                            Layout.preferredWidth: 80
                        }
                        
                        TextField {
                            id: searchField
                            placeholderText: "搜索关键词..."
                            Layout.preferredWidth: 250
                            
                            Rectangle {
                                id: searchIcon
                                width: 24
                                height: 24
                                anchors.right: parent.right
                                anchors.rightMargin: 8
                                anchors.verticalCenter: parent.verticalCenter
                                color: "transparent"
                                
                                Text {
                                    anchors.centerIn: parent
                                    text: "🔍"
                                    font.pixelSize: 16
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("搜索:", searchField.text)
                                    }
                                }
                            }
                        }
                        
                        Button {
                            text: "搜索"
                            onClicked: {
                                console.log("搜索:", searchField.text)
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                }
            }
            
            // TextArea 示例
            GroupBox {
                title: "TextArea 多行文本"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本多行文本
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "个人简介:"
                            font.pixelSize: 14
                        }
                        
                        ScrollView {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 120
                            
                            TextArea {
                                id: bioTextArea
                                placeholderText: "请输入您的个人简介..."
                                wrapMode: TextArea.Wrap
                                selectByMouse: true
                                
                                background: Rectangle {
                                    color: "#FAFAFA"
                                    border.color: parent.activeFocus ? "#2196F3" : "#E0E0E0"
                                    border.width: 1
                                    radius: 4
                                }
                                
                                onTextChanged: {
                                    charCountText.text = "字符数: " + length + "/500"
                                }
                            }
                        }
                        
                        Text {
                            id: charCountText
                            text: "字符数: 0/500"
                            font.pixelSize: 12
                            color: "#666666"
                        }
                    }
                    
                    // 代码编辑器风格
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "代码编辑器:"
                            font.pixelSize: 14
                        }
                        
                        ScrollView {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 150
                            
                            TextArea {
                                id: codeEditor
                                text: "function hello() {\n    console.log('Hello World!');\n    return true;\n}"
                                font.family: "Consolas, Monaco, 'Courier New'"
                                font.pixelSize: 12
                                selectByMouse: true
                                wrapMode: TextArea.Wrap
                                
                                background: Rectangle {
                                    color: "#2B2B2B"
                                    border.color: "#555555"
                                    border.width: 1
                                    radius: 4
                                }
                                
                                color: "#FFFFFF"
                                selectionColor: "#3399FF"
                                selectedTextColor: "#FFFFFF"
                            }
                        }
                    }
                    
                    // 带格式的文本编辑器
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "富文本编辑器:"
                            font.pixelSize: 14
                        }
                        
                        RowLayout {
                            spacing: 5
                            
                            Button {
                                text: "B"
                                font.bold: true
                                checkable: true
                                onClicked: {
                                    if (checked) {
                                        richTextArea.font.bold = true
                                    } else {
                                        richTextArea.font.bold = false
                                    }
                                }
                            }
                            
                            Button {
                                text: "I"
                                font.italic: true
                                checkable: true
                                onClicked: {
                                    richTextArea.font.italic = checked
                                }
                            }
                            
                            Button {
                                text: "U"
                                font.underline: true
                                checkable: true
                                onClicked: {
                                    // 下划线功能
                                }
                            }
                            
                            Item { Layout.fillWidth: true }
                        }
                        
                        ScrollView {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 120
                            
                            TextArea {
                                id: richTextArea
                                placeholderText: "输入您的文本内容..."
                                wrapMode: TextArea.Wrap
                                selectByMouse: true
                                
                                background: Rectangle {
                                    color: "#FFFFFF"
                                    border.color: "#CCCCCC"
                                    border.width: 1
                                    radius: 4
                                }
                            }
                        }
                    }
                }
            }
            
            // 表单验证示例
            GroupBox {
                title: "表单验证"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 15
                    
                    GridLayout {
                        columns: 3
                        Layout.fillWidth: true
                        
                        Text { text: "用户名:" }
                        TextField {
                            id: usernameField
                            placeholderText: "用户名"
                            Layout.preferredWidth: 200
                            
                            property bool isValid: text.length >= 3
                            
                            background: Rectangle {
                                color: "#FFFFFF"
                                border.color: parent.isValid ? "#4CAF50" : 
                                             parent.text.length > 0 ? "#F44336" : "#CCCCCC"
                                border.width: 1
                                radius: 4
                            }
                        }
                        Text {
                            text: usernameField.isValid ? "✓" : "✗"
                            color: usernameField.isValid ? "#4CAF50" : "#F44336"
                            font.pixelSize: 16
                        }
                        
                        Text { text: "确认密码:" }
                        TextField {
                            id: confirmPasswordField
                            placeholderText: "确认密码"
                            echoMode: TextInput.Password
                            Layout.preferredWidth: 200
                            
                            property bool isValid: text === passwordField.text && text.length > 0
                            
                            background: Rectangle {
                                color: "#FFFFFF"
                                border.color: parent.isValid ? "#4CAF50" : 
                                             parent.text.length > 0 ? "#F44336" : "#CCCCCC"
                                border.width: 1
                                radius: 4
                            }
                        }
                        Text {
                            text: confirmPasswordField.isValid ? "✓" : "✗"
                            color: confirmPasswordField.isValid ? "#4CAF50" : "#F44336"
                            font.pixelSize: 16
                        }
                    }
                    
                    Button {
                        text: "提交表单"
                        enabled: nameField.text.length > 0 && 
                                passwordField.text.length > 0 &&
                                usernameField.isValid &&
                                confirmPasswordField.isValid &&
                                emailField.acceptableInput
                        
                        onClicked: {
                            console.log("表单提交成功!")
                            console.log("姓名:", nameField.text)
                            console.log("用户名:", usernameField.text)
                            console.log("邮箱:", emailField.text)
                        }
                    }
                }
            }
            
            Item {
                Layout.fillHeight: true
            }
        }
    }
}
