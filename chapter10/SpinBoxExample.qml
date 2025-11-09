

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   数字选择器和下拉框示例
 * 文件名:     SpinBoxExample.qml
 * 模块功能:
 * 			- 演示SpinBox数字选择器的各种用法
 * 			- 展示ComboBox下拉框控件
 * 			- 演示自定义样式和功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示数字选择器和下拉框控件
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 500
    height: 800
    title: "数字选择器和下拉框"

    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        contentHeight: availableHeight

        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30

            // SpinBox 示例 - 数字选择器用于输入数值
            GroupBox {
                title: "SpinBox 数字选择器"
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20

                    // 基本数字选择器 - 用于选择数量
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "数量:"
                            Layout.preferredWidth: 80
                        }

                        // 基本SpinBox - 0到100的整数选择
                        SpinBox {
                            id: quantitySpinBox
                            from: 0 // 最小值
                            to: 100 // 最大值
                            value: 1 // 默认值
                            Layout.preferredWidth: 150

                            onValueChanged: {
                                console.log("数量:", value)
                            }
                        }

                        // 填充剩余空间
                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 带小数的选择器 - 用于价格输入，支持小数
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "价格:"
                            Layout.preferredWidth: 80
                        }

                        // 小数SpinBox - 通过内部值转换实现小数支持
                        SpinBox {
                            id: priceSpinBox
                            from: 0
                            to: 10000
                            value: 999
                            stepSize: 1
                            Layout.preferredWidth: 150

                            // 小数位数
                            property int decimals: 2
                            // 实际小数值
                            property real realValue: value / 100

                            // 验证器 - 确保输入有效
                            validator: DoubleValidator {
                                bottom: Math.min(priceSpinBox.from,
                                                 priceSpinBox.to)
                                top: Math.max(priceSpinBox.from,
                                              priceSpinBox.to)
                            }

                            // 值转文本 - 显示小数格式
                            textFromValue: function (value, locale) {
                                return Number(value / 100).toLocaleString(
                                            locale, 'f', decimals)
                            }

                            // 文本转值 - 解析小数输入
                            valueFromText: function (text, locale) {
                                return Number.fromLocaleString(locale,
                                                               text) * 100
                            }
                        }

                        Text {
                            text: "元"
                            Layout.preferredWidth: 30
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 步长选择器 - 演示自定义步长
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "步长:"
                            Layout.preferredWidth: 80
                        }

                        // 大步长SpinBox - 每次增减50
                        SpinBox {
                            from: 0
                            to: 1000
                            value: 100
                            stepSize: 50 // 步长为50
                            Layout.preferredWidth: 150
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 自定义样式选择器
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "自定义:"
                            Layout.preferredWidth: 80
                        }

                        SpinBox {
                            from: 0
                            to: 100
                            value: 50
                            Layout.preferredWidth: 150

                            background: Rectangle {
                                implicitWidth: 140
                                implicitHeight: 40
                                border.color: parent.activeFocus ? "#2196F3" : "#CCCCCC"
                                border.width: 2
                                radius: 4
                                color: "#FFFFFF"
                            }

                            contentItem: TextInput {
                                z: 2
                                text: parent.textFromValue(parent.value,
                                                           parent.locale)

                                font: parent.font
                                color: "#000000"
                                selectionColor: "#2196F3"
                                selectedTextColor: "#FFFFFF"
                                horizontalAlignment: Qt.AlignHCenter
                                verticalAlignment: Qt.AlignVCenter

                                readOnly: !parent.editable
                                validator: parent.validator
                                inputMethodHints: Qt.ImhFormattedNumbersOnly
                            }

                            up.indicator: Rectangle {
                                x: parent.mirrored ? 0 : parent.width - width
                                height: parent.height / 2
                                implicitWidth: 40
                                implicitHeight: 20
                                color: parent.up.pressed ? "#E0E0E0" : "#F5F5F5"
                                border.color: "#CCCCCC"

                                Text {
                                    text: "+"
                                    font.pixelSize: parent.height * 0.6
                                    color: "#555555"
                                    anchors.centerIn: parent
                                }
                            }

                            down.indicator: Rectangle {
                                x: parent.mirrored ? 0 : parent.width - width
                                y: parent.height / 2
                                height: parent.height / 2
                                implicitWidth: 40
                                implicitHeight: 20
                                color: parent.down.pressed ? "#E0E0E0" : "#F5F5F5"
                                border.color: "#CCCCCC"

                                Text {
                                    text: "-"
                                    font.pixelSize: parent.height * 0.6
                                    color: "#555555"
                                    anchors.centerIn: parent
                                }
                            }
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }
                }
            }

            // ComboBox 示例
            GroupBox {
                title: "ComboBox 下拉框"
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20

                    // 基本下拉框
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "城市:"
                            Layout.preferredWidth: 80
                        }

                        ComboBox {
                            id: cityComboBox
                            model: ["北京", "上海", "广州", "深圳", "杭州", "南京"]
                            currentIndex: 0
                            Layout.preferredWidth: 200

                            onCurrentTextChanged: {
                                console.log("选择城市:", currentText)
                            }
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 可编辑下拉框
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "语言:"
                            Layout.preferredWidth: 80
                        }

                        ComboBox {
                            id: languageComboBox
                            model: ["中文", "English", "日本語", "Français", "Deutsch"]
                            editable: true
                            Layout.preferredWidth: 200

                            onAccepted: {
                                if (find(editText) === -1) {
                                    model.push(editText)
                                    currentIndex = find(editText)
                                }
                            }
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 带图标的下拉框
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "主题:"
                            Layout.preferredWidth: 80
                        }

                        ComboBox {
                            id: themeComboBox
                            model: ListModel {
                                ListElement {
                                    text: "浅色主题"
                                    icon: "🌞"
                                }
                                ListElement {
                                    text: "深色主题"
                                    icon: "🌙"
                                }
                                ListElement {
                                    text: "自动切换"
                                    icon: "🔄"
                                }
                            }

                            textRole: "text"
                            Layout.preferredWidth: 200

                            delegate: ItemDelegate {
                                width: themeComboBox.width
                                contentItem: RowLayout {
                                    Text {
                                        text: model.icon
                                        font.pixelSize: 16
                                    }
                                    Text {
                                        text: model.text
                                        color: themeComboBox.highlightedIndex
                                               === index ? "#FFFFFF" : "#000000"
                                        Layout.fillWidth: true
                                    }
                                }
                                highlighted: themeComboBox.highlightedIndex === index
                            }

                            contentItem: RowLayout {
                                Text {
                                    text: themeComboBox.model.get(
                                              themeComboBox.currentIndex).icon
                                    font.pixelSize: 16
                                }
                                Text {
                                    text: themeComboBox.displayText
                                    font: themeComboBox.font
                                    color: "#000000"
                                    verticalAlignment: Text.AlignVCenter
                                    Layout.fillWidth: true
                                }
                            }
                        }

                        Item {
                            Layout.fillWidth: true
                        }
                    }

                    // 自定义样式下拉框
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "状态:"
                            Layout.preferredWidth: 80
                        }

                        ComboBox {
                            id: statusComboBox
                            model: ["在线", "忙碌", "离开", "隐身"]
                            currentIndex: 0
                            Layout.preferredWidth: 200

                            onCurrentTextChanged: {
                                console.log("状态切换到:", currentText)
                            }

                            background: Rectangle {
                                implicitWidth: 120
                                implicitHeight: 40
                                border.color: statusComboBox.pressed ? "#2196F3" : "#CCCCCC"
                                border.width: statusComboBox.visualFocus ? 2 : 1
                                radius: 6
                                color: "#FFFFFF"
                            }

                            contentItem: Text {
                                leftPadding: 10
                                rightPadding: 30

                                text: statusComboBox.displayText
                                font: statusComboBox.font
                                color: "#000000"
                                verticalAlignment: Text.AlignVCenter
                                elide: Text.ElideRight
                            }

                            indicator: Text {
                                x: statusComboBox.width - width - 10
                                y: statusComboBox.topPadding
                                   + (statusComboBox.availableHeight - height) / 2
                                text: "▼"
                                font.pixelSize: 12
                                color: "#666666"
                            }
                        }

                        Item {
                            Layout.fillWidth: true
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
