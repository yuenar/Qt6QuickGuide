
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   JavaScript集成示例
 * 文件名:     JavaScriptExample.qml
 * 模块功能:
 * 			- 演示QML中JavaScript的基本功能
 * 			- 展示外部JavaScript文件的导入和使用
 * 			- 演示JavaScript在QML中的实际应用
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示JavaScript与QML的集成
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window
import QtQuick.Controls
import "utils.js" as Utils

// 导入外部JavaScript文件
ApplicationWindow {
    width: 900
    height: 700
    visible: true
    title: qsTr("JavaScript 集成示例")

    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent

        Column {
            width: parent.width
            padding: 20
            spacing: 20

            // 标题文本
            Text {
                text: "JavaScript 集成示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
            }

            // 主要内容区域 - 三列布局
            Row {
                width: parent.width - 40
                spacing: 20

                // 左侧：基本JavaScript功能
                Column {
                    width: 280
                    spacing: 15

                    Text {
                        text: "基本 JavaScript 功能"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }

                    // 数学计算组 - 演示JavaScript数学函数
                    GroupBox {
                        title: "数学计算"
                        width: parent.width

                        Column {
                            spacing: 10
                            width: parent.width

                            // 数值输入控件
                            SpinBox {
                                id: mathInput
                                width: parent.width
                                from: 1
                                to: 10
                                value: 5
                            }

                            // 计算结果显示区域
                            Rectangle {
                                width: parent.width
                                height: 120
                                color: "#f8f9fa"
                                radius: 4
                                border.color: "#e9ecef"
                                border.width: 1

                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 5

                                    // 阶乘计算 - 调用外部JavaScript函数
                                    Text {
                                        text: "阶乘: " + mathInput.value + "! = " + Utils.factorial(
                                                  mathInput.value)
                                        font.pixelSize: 12
                                    }

                                    // 斐波那契数列 - 调用外部JavaScript函数
                                    Text {
                                        text: "斐波那契: F(" + mathInput.value
                                              + ") = " + Utils.fibonacci(
                                                  mathInput.value)
                                        font.pixelSize: 12
                                    }

                                    // 质数判断 - 调用外部JavaScript函数
                                    Text {
                                        text: "是否为质数: " + (Utils.isPrime(
                                                               mathInput.value) ? "是" : "否")
                                        font.pixelSize: 12
                                    }

                                    // 平方计算 - 使用内联JavaScript
                                    Text {
                                        text: "平方: " + mathInput.value + "² = "
                                              + (mathInput.value * mathInput.value)
                                        font.pixelSize: 12
                                    }

                                    // 立方根计算 - 使用JavaScript内置Math对象
                                    Text {
                                        text: "立方根: ∛" + mathInput.value + " = " + Math.cbrt(
                                                  mathInput.value).toFixed(2)
                                        font.pixelSize: 12
                                    }
                                }
                            }
                        }
                    }

                    // 字符串处理组 - 演示JavaScript字符串操作
                    GroupBox {
                        title: "字符串处理"
                        width: parent.width

                        Column {
                            spacing: 10
                            width: parent.width

                            // 文本输入框
                            TextField {
                                id: stringInput
                                width: parent.width
                                placeholderText: "输入文本..."
                                text: "hello world"
                            }

                            // 字符串处理结果显示区域
                            Rectangle {
                                width: parent.width
                                height: 100
                                color: "#f8f9fa"
                                radius: 4
                                border.color: "#e9ecef"
                                border.width: 1

                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 5

                                    // 首字母大写 - 调用外部JavaScript函数
                                    Text {
                                        text: "首字母大写: " + Utils.capitalize(
                                                  stringInput.text)
                                        font.pixelSize: 12
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }

                                    // 字符串反转 - 调用外部JavaScript函数
                                    Text {
                                        text: "反转: " + Utils.reverseString(
                                                  stringInput.text)
                                        font.pixelSize: 12
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }

                                    // 字符数统计 - 使用JavaScript内置属性
                                    Text {
                                        text: "字符数: " + stringInput.text.length
                                        font.pixelSize: 12
                                    }

                                    // 单词数统计 - 调用外部JavaScript函数
                                    Text {
                                        text: "单词数: " + Utils.countWords(
                                                  stringInput.text)
                                        font.pixelSize: 12
                                    }
                                }
                            }
                        }
                    }
                }

                // 中间：高级JavaScript功能
                Column {
                    width: 300
                    spacing: 15

                    Text {
                        text: "高级 JavaScript 功能"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }

                    GroupBox {
                        title: "日期时间处理"
                        width: parent.width

                        Column {
                            id: dateColumn
                            spacing: 10
                            width: parent.width

                            property var currentDate: new Date()

                            Timer {
                                interval: 1000
                                running: true
                                repeat: true
                                onTriggered: {
                                    dateColumn.currentDate = new Date()
                                }
                            }

                            Rectangle {
                                width: parent.width
                                height: 120
                                color: "#f8f9fa"
                                radius: 4
                                border.color: "#e9ecef"
                                border.width: 1

                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 5

                                    Text {
                                        text: "标准格式: " + Utils.formatDate(
                                                  dateColumn.currentDate,
                                                  'YYYY-MM-DD')
                                        font.pixelSize: 12
                                    }

                                    Text {
                                        text: "欧洲格式: " + Utils.formatDate(
                                                  dateColumn.currentDate,
                                                  'DD/MM/YYYY')
                                        font.pixelSize: 12
                                    }

                                    Text {
                                        text: "时间: " + Utils.formatDate(
                                                  dateColumn.currentDate,
                                                  'HH:MM:SS')
                                        font.pixelSize: 12
                                    }

                                    Text {
                                        text: "完整: " + Utils.formatDate(
                                                  dateColumn.currentDate,
                                                  'YYYY-MM-DD HH:MM:SS')
                                        font.pixelSize: 12
                                    }

                                    Text {
                                        text: "7天后: " + Utils.formatDate(
                                                  Utils.addDays(
                                                      dateColumn.currentDate,
                                                      7), 'YYYY-MM-DD')
                                        font.pixelSize: 12
                                    }
                                }
                            }
                        }
                    }

                    GroupBox {
                        title: "颜色处理"
                        width: parent.width

                        Column {
                            spacing: 10
                            width: parent.width

                            property string randomColor: Utils.getRandomColor()
                            property var rgbColor: Utils.hexToRgb(randomColor)

                            Rectangle {
                                width: parent.width
                                height: 60
                                color: parent.randomColor
                                radius: 4

                                Text {
                                    text: parent.randomColor || "#000000"
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    style: Text.Outline
                                    styleColor: "black"
                                }
                            }

                            Text {
                                text: "RGB: (" + (parent.rgbColor ? parent.rgbColor.r : 0) + ", "
                                      + (parent.rgbColor ? parent.rgbColor.g : 0) + ", "
                                      + (parent.rgbColor ? parent.rgbColor.b : 0) + ")"
                                font.pixelSize: 12
                            }

                            Button {
                                text: "生成新颜色"
                                onClicked: {
                                    parent.randomColor = Utils.getRandomColor()
                                    parent.rgbColor = Utils.hexToRgb(
                                                parent.randomColor)
                                }
                            }
                        }
                    }
                }

                // 右侧：表单验证和动态内容
                Column {
                    width: 280
                    spacing: 15

                    Text {
                        text: "表单验证与动态内容"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }

                    GroupBox {
                        title: "表单验证"
                        width: parent.width

                        Column {
                            spacing: 10
                            width: parent.width

                            TextField {
                                id: emailInput
                                width: parent.width
                                placeholderText: "输入邮箱..."
                                text: "user@example.com"
                            }

                            Text {
                                text: "邮箱有效性: " + (Utils.isValidEmail(
                                                       emailInput.text) ? "✓ 有效" : "✗ 无效")
                                font.pixelSize: 12
                                color: Utils.isValidEmail(
                                           emailInput.text) ? "#4CAF50" : "#F44336"
                            }

                            TextField {
                                id: phoneInput
                                width: parent.width
                                placeholderText: "输入电话..."
                                text: "+86 138 0013 8000"
                            }

                            Text {
                                text: "电话有效性: " + (Utils.isValidPhone(
                                                       phoneInput.text) ? "✓ 有效" : "✗ 无效")
                                font.pixelSize: 12
                                color: Utils.isValidPhone(
                                           phoneInput.text) ? "#4CAF50" : "#F44336"
                            }
                        }
                    }

                    GroupBox {
                        title: "动态计算器"
                        width: parent.width

                        Column {
                            spacing: 10
                            width: parent.width

                            property string expression: ""
                            property string result: ""

                            function calculate() {
                                try {
                                    result = eval(expression).toString()
                                } catch (e) {
                                    result = "错误"
                                }
                            }

                            TextField {
                                id: calculatorDisplay
                                width: parent.width
                                text: parent.expression
                                readOnly: true
                                placeholderText: "计算表达式"
                            }

                            Text {
                                text: "结果: " + parent.result
                                font.pixelSize: 14
                                font.bold: true
                                color: "#333"
                            }

                            Grid {
                                columns: 4
                                spacing: 5
                                anchors.horizontalCenter: parent.horizontalCenter

                                Repeater {
                                    model: ["7", "8", "9", "/", "4", "5", "6", "*", "1", "2", "3", "-", "0", ".", "+", "="]

                                    Button {
                                        width: 40
                                        height: 30
                                        text: modelData

                                        onClicked: {
                                            if (modelData === "=") {
                                                parent.parent.calculate()
                                            } else {
                                                parent.parent.expression += modelData
                                            }
                                        }
                                    }
                                }
                            }

                            Button {
                                text: "清除"
                                anchors.horizontalCenter: parent.horizontalCenter
                                onClicked: {
                                    parent.expression = ""
                                    parent.result = ""
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
