
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   单行文本输入示例
 * 文件名:     TextInputExample.qml
 * 模块功能:
 * 			- 演示基本文本输入功能
 * 			- 演示密码输入和显示/隐藏
 * 			- 演示数字输入验证
 * 			- 演示Email地址验证
 * 			- 演示字符长度限制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      演示TextInput组件的各种使用方式和验证功能
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 700
    height: 1000
    visible: true
    title: qsTr("TextInput 单行文本输入示例")
    color: "#f5f5f5"

    // 可滚动容器 - 当内容超出窗口高度时可以滚动
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60 // 内容高度

        // 主布局容器 - 垂直排列所有示例
        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 30

            // 页面标题
            Text {
                text: "TextInput 单行文本输入示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }

            // 基本文本输入示例 - 演示最简单的文本输入功能
            Column {
                spacing: 15
                width: parent.width

                // 章节标题
                Text {
                    text: "1. 基本文本输入"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                // 基本输入框容器
                Rectangle {
                    width: parent.width
                    height: 60
                    color: "white"
                    border.color: basicInput.activeFocus ? "#2196F3" : "#e0e0e0" // 焦点时变色
                    border.width: 2
                    radius: 8

                    // 水平布局：标签 + 输入框
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        // 输入标签
                        Text {
                            text: "姓名:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 16
                            color: "#666"
                            width: 60
                        }

                        // 文本输入组件
                        TextInput {
                            id: basicInput
                            width: parent.width - 80
                            height: parent.height
                            font.pixelSize: 16
                            verticalAlignment: TextInput.AlignVCenter
                            color: "#333"

                            // 占位符文本 - 当输入框为空且无焦点时显示
                            Text {
                                text: "请输入您的姓名..."
                                color: "#999"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                                visible: parent.text.length === 0
                                         && !parent.activeFocus
                            }
                        }
                    }
                }

                // 显示输入内容
                Text {
                    text: "输入内容: " + basicInput.text
                    font.pixelSize: 12
                    color: "#666"
                }
            }

            // 密码输入示例 - 演示密码输入和显示/隐藏功能
            Column {
                spacing: 15
                width: parent.width

                // 章节标题
                Text {
                    text: "2. 密码输入"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 60
                    color: "white"
                    border.color: passwordInput.activeFocus ? "#2196F3" : "#e0e0e0"
                    border.width: 2
                    radius: 8

                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "密码:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 16
                            color: "#666"
                            width: 60
                        }

                        TextInput {
                            id: passwordInput
                            width: parent.width - 120
                            height: parent.height
                            font.pixelSize: 16
                            echoMode: showPassword ? TextInput.Normal : TextInput.Password
                            verticalAlignment: TextInput.AlignVCenter
                            color: "#333"

                            property bool showPassword: false

                            Text {
                                text: "请输入密码..."
                                color: "#999"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                                visible: parent.text.length === 0
                                         && !parent.activeFocus
                            }
                        }

                        Rectangle {
                            width: 40
                            height: 40
                            color: "transparent"
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                text: passwordInput.showPassword ? "🙈" : "👁"
                                anchors.centerIn: parent
                                font.pixelSize: 20
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    passwordInput.showPassword = !passwordInput.showPassword
                                }
                            }
                        }
                    }
                }

                Text {
                    text: "密码长度: " + passwordInput.text.length + " 字符"
                    font.pixelSize: 12
                    color: "#666"
                }
            }

            // 数字输入
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "3. 数字输入验证"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 60
                    color: "white"
                    border.color: numberInput.activeFocus ? "#2196F3" : "#e0e0e0"
                    border.width: 2
                    radius: 8

                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "年龄:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 16
                            color: "#666"
                            width: 60
                        }

                        TextInput {
                            id: numberInput
                            width: parent.width - 140
                            height: parent.height
                            font.pixelSize: 16
                            validator: IntValidator {
                                bottom: 0
                                top: 150
                            }
                            verticalAlignment: TextInput.AlignVCenter
                            color: "#333"

                            Text {
                                text: "请输入年龄 (0-150)"
                                color: "#999"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                                visible: parent.text.length === 0
                                         && !parent.activeFocus
                            }
                        }

                        Text {
                            text: numberInput.acceptableInput ? "✓" : "✗"
                            color: numberInput.acceptableInput ? "#4CAF50" : "#F44336"
                            font.pixelSize: 24
                            anchors.verticalCenter: parent.verticalCenter
                            visible: numberInput.text.length > 0
                        }
                    }
                }

                Text {
                    text: "有效输入: " + (numberInput.acceptableInput ? "是" : "否")
                    font.pixelSize: 12
                    color: numberInput.acceptableInput ? "#4CAF50" : "#F44336"
                }
            }

            // Email 验证
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "4. Email 地址验证"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 60
                    color: "white"
                    border.color: emailInput.activeFocus ? "#2196F3" : "#e0e0e0"
                    border.width: 2
                    radius: 8

                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "邮箱:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 16
                            color: "#666"
                            width: 60
                        }

                        TextInput {
                            id: emailInput
                            width: parent.width - 140
                            height: parent.height
                            font.pixelSize: 16
                            validator: RegularExpressionValidator {
                                regularExpression: /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/
                            }
                            verticalAlignment: TextInput.AlignVCenter
                            color: "#333"

                            Text {
                                text: "example@domain.com"
                                color: "#999"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                                visible: parent.text.length === 0
                                         && !parent.activeFocus
                            }
                        }

                        Text {
                            text: emailInput.acceptableInput ? "✓" : "✗"
                            color: emailInput.acceptableInput ? "#4CAF50" : "#F44336"
                            font.pixelSize: 24
                            anchors.verticalCenter: parent.verticalCenter
                            visible: emailInput.text.length > 0
                        }
                    }
                }

                Text {
                    text: "邮箱格式: " + (emailInput.acceptableInput ? "正确" : "错误")
                    font.pixelSize: 12
                    color: emailInput.acceptableInput ? "#4CAF50" : "#F44336"
                }
            }

            // 字符限制
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "5. 字符长度限制"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 60
                    color: "white"
                    border.color: limitedInput.activeFocus ? "#2196F3" : "#e0e0e0"
                    border.width: 2
                    radius: 8

                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Text {
                            text: "简介:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 16
                            color: "#666"
                            width: 60
                        }

                        TextInput {
                            id: limitedInput
                            width: parent.width - 140
                            height: parent.height
                            font.pixelSize: 16
                            maximumLength: 50
                            verticalAlignment: TextInput.AlignVCenter
                            color: "#333"

                            Text {
                                text: "最多50个字符..."
                                color: "#999"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                                visible: parent.text.length === 0
                                         && !parent.activeFocus
                            }
                        }

                        Text {
                            text: limitedInput.text.length + "/50"
                            color: limitedInput.text.length >= 50 ? "#F44336" : "#666"
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 8
                    color: "#e0e0e0"
                    radius: 4

                    Rectangle {
                        width: parent.width * (limitedInput.text.length / 50)
                        height: parent.height
                        color: limitedInput.text.length
                               >= 50 ? "#F44336" : limitedInput.text.length
                                       >= 40 ? "#FF9800" : "#4CAF50"
                        radius: parent.radius

                        Behavior on width {
                            NumberAnimation {
                                duration: 200
                            }
                        }
                    }
                }
            }

            // 表单汇总
            Rectangle {
                width: parent.width
                height: 200
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15

                    Text {
                        text: "表单汇总"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#333"
                    }

                    Text {
                        text: "姓名: " + basicInput.text
                        font.pixelSize: 14
                        color: "#666"
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }

                    Text {
                        text: "密码: " + (passwordInput.text.length
                                        > 0 ? "•".repeat(
                                                  passwordInput.text.length) : "未设置")
                        font.pixelSize: 14
                        color: "#666"
                    }

                    Text {
                        text: "年龄: " + numberInput.text
                              + (numberInput.acceptableInput ? " ✓" : " ✗")
                        font.pixelSize: 14
                        color: numberInput.acceptableInput ? "#4CAF50" : "#F44336"
                    }

                    Text {
                        text: "邮箱: " + emailInput.text + (emailInput.acceptableInput ? " ✓" : " ✗")
                        font.pixelSize: 14
                        color: emailInput.acceptableInput ? "#4CAF50" : "#F44336"
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }

                    Text {
                        text: "简介: " + limitedInput.text
                        font.pixelSize: 14
                        color: "#666"
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }
            }
        }
    }
}
