

/**************************************************************************
 * Copyright(C), 2025, OwenZhang
 * 模块名称:   Column 列布局示例
 * 文件名:     ColumnExample.qml
 * 模块功能:
 *          - 展示Column列布局的基本用法
 *          - 演示基本列布局和不同高度元素布局
 *          - 展示复杂卡片列表布局
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Qt Quick布局教程第4章示例
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版,创建文件,按编码规范重构
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 900
    visible: true
    title: qsTr("Column 列布局示例")
    color: "white"

    Flickable {
        anchors.fill: parent
        contentHeight: mainRow.height + 60

        Row {
            id: mainRow
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 40

            // 第一列：基本列布局
            Column {
                spacing: 20
                width: 200

                Text {
                    text: "基本列布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    spacing: 10
                    width: parent.width

                    Rectangle {
                        width: parent.width
                        height: 50
                        color: "#2196F3"
                        radius: 5
                        Text {
                            text: "项目 1"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    Rectangle {
                        width: parent.width
                        height: 50
                        color: "#4CAF50"
                        radius: 5
                        Text {
                            text: "项目 2"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    Rectangle {
                        width: parent.width
                        height: 50
                        color: "#FF9800"
                        radius: 5
                        Text {
                            text: "项目 3"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    Rectangle {
                        width: parent.width
                        height: 50
                        color: "#F44336"
                        radius: 5
                        Text {
                            text: "项目 4"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                }

                Text {
                    text: "spacing: 10\n统一宽度，不同颜色"
                    font.pixelSize: 12
                    color: "#666"
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }

            // 第二列：不同高度的元素
            Column {
                spacing: 20
                width: 200

                Text {
                    text: "不同高度元素"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    spacing: 15
                    width: parent.width

                    Rectangle {
                        width: 120
                        height: 40
                        color: "#9C27B0"
                        radius: 5
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text {
                            text: "短"
                            anchors.centerIn: parent
                            color: "white"
                        }
                    }
                    Rectangle {
                        width: 120
                        height: 60
                        color: "#9C27B0"
                        radius: 5
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text {
                            text: "中"
                            anchors.centerIn: parent
                            color: "white"
                        }
                    }
                    Rectangle {
                        width: 120
                        height: 50
                        color: "#9C27B0"
                        radius: 5
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text {
                            text: "中短"
                            anchors.centerIn: parent
                            color: "white"
                        }
                    }
                    Rectangle {
                        width: 120
                        height: 70
                        color: "#9C27B0"
                        radius: 5
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text {
                            text: "高"
                            anchors.centerIn: parent
                            color: "white"
                        }
                    }
                }

                Text {
                    text: "spacing: 15\n不同高度，居中对齐"
                    font.pixelSize: 12
                    color: "#666"
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }

            // 第三列：卡片列表
            Column {
                spacing: 20
                width: 250

                Text {
                    text: "卡片列表"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    spacing: 15
                    width: parent.width

                    Repeater {
                        model: 5

                        Rectangle {
                            width: parent.width
                            height: 80
                            color: "white"
                            border.color: "#e0e0e0"
                            border.width: 1
                            radius: 8

                            Row {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 15

                                Rectangle {
                                    width: 50
                                    height: 50
                                    color: Qt.hsla(index * 0.2, 0.7, 0.6, 1.0)
                                    radius: 25

                                    Text {
                                        text: index + 1
                                        anchors.centerIn: parent
                                        color: "white"
                                        font.pixelSize: 20
                                        font.bold: true
                                    }
                                }

                                Column {
                                    width: parent.width - 80
                                    spacing: 5
                                    anchors.verticalCenter: parent.verticalCenter

                                    Text {
                                        text: "标题 " + (index + 1)
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#333"
                                    }

                                    Text {
                                        text: "这是第 " + (index + 1) + " 个卡片的描述文本"
                                        font.pixelSize: 12
                                        color: "#666"
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    console.log("点击了卡片 " + (index + 1))
                                }
                            }
                        }
                    }
                }

                Text {
                    text: "使用 Repeater 生成\n卡片式列表"
                    font.pixelSize: 12
                    color: "#666"
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }
        }

        // 底部说明
        Rectangle {
            anchors.top: mainRow.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            height: 150
            color: "#f8f9fa"
            radius: 8
            border.color: "#dee2e6"
            border.width: 1

            Column {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 10

                Text {
                    text: "Column 布局特点"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#333"
                }

                Text {
                    text: "• Column 将子元素垂直排列成一列\n" + "• spacing 属性控制元素间的垂直间距\n"
                          + "• 子元素默认左对齐，可以使用 anchors.horizontalCenter 居中\n"
                          + "• 适合创建垂直菜单、列表、表单等界面\n" + "• 可以嵌套使用，创建复杂的布局结构"
                    font.pixelSize: 14
                    color: "#666"
                    lineHeight: 1.4
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }
        }
    }
}
