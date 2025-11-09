

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Repeater重复器示例
 * 文件名:     RepeaterExample.qml
 * 模块功能:
 * 			- 演示Repeater组件的基本用法
 * 			- 展示数字模型、列表模型和JavaScript数组的使用
 * 			- 提供交互式示例
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      Repeater适用于小数据集，大数据集应使用ListView
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    // 窗口基本属性
    width: 600
    height: 500
    visible: true
    title: qsTr("Repeater 重复器示例")
    color: "#f5f5f5"

    // 主容器 - 垂直布局
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30

        // 第一个示例：数字模型Repeater
        Column {
            spacing: 10

            // 标题
            Text {
                text: "数字模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }

            // 水平排列的数字方块
            Row {
                spacing: 10

                // Repeater使用数字模型，创建10个元素
                Repeater {
                    model: 10 // 数字模型，会创建0-9的索引

                    // 委托：每个重复项的外观
                    Rectangle {
                        width: 50
                        height: 50
                        color: "#2196F3"
                        radius: 5

                        // 显示当前索引
                        Text {
                            text: index // index是Repeater提供的内置属性
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 20
                            font.bold: true
                        }
                    }
                }
            }
        }

        // 第二个示例：列表模型Repeater
        Column {
            spacing: 10

            // 标题
            Text {
                text: "列表模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }

            // 垂直排列的菜单项
            Column {
                spacing: 8

                // Repeater使用ListModel，包含结构化数据
                Repeater {
                    model: ListModel {
                        // 每个ListElement定义一个菜单项
                        ListElement {
                            itemName: "首页"
                            icon: "🏠"
                        }
                        ListElement {
                            itemName: "搜索"
                            icon: "🔍"
                        }
                        ListElement {
                            itemName: "收藏"
                            icon: "⭐"
                        }
                        ListElement {
                            itemName: "设置"
                            icon: "⚙️"
                        }
                    }

                    // 委托：菜单项的外观
                    Rectangle {
                        width: 540
                        height: 50
                        color: "#ffffff"
                        radius: 8
                        border.color: "#e0e0e0"
                        border.width: 1

                        // 菜单项内容布局
                        Row {
                            anchors.fill: parent
                            anchors.margins: 15
                            spacing: 15

                            // 图标
                            Text {
                                text: model.icon // 访问模型数据
                                font.pixelSize: 24
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            // 菜单名称
                            Text {
                                text: model.itemName // 访问模型数据
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        // 鼠标交互
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true

                            // 悬停效果
                            onEntered: parent.color = "#f5f5f5"
                            onExited: parent.color = "#ffffff"

                            // 点击事件
                            onClicked: console.log("点击: " + model.itemName)
                        }
                    }
                }
            }
        }

        // 第三个示例：JavaScript数组
        Column {
            spacing: 10

            // 标题
            Text {
                text: "JavaScript 数组"
                font.pixelSize: 18
                font.bold: true
            }

            // 网格布局的彩色圆圈
            Grid {
                columns: 4
                spacing: 10

                // Repeater使用JavaScript数组作为模型
                Repeater {
                    model: ["红", "橙", "黄", "绿", "青", "蓝", "紫", "粉"]

                    // 委托：彩色圆圈
                    Rectangle {
                        width: 60
                        height: 60
                        color: getColor(modelData) // 使用函数获取颜色
                        radius: 30 // 圆形

                        // 颜色名称文本
                        Text {
                            text: modelData // modelData是数组元素的值
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                            font.bold: true
                        }

                        // 颜色映射函数
                        function getColor(name) {
                            var colors = {
                                "红": "#F44336",
                                "橙": "#FF9800",
                                "黄": "#FFEB3B",
                                "绿": "#4CAF50",
                                "青": "#00BCD4",
                                "蓝": "#2196F3",
                                "紫": "#9C27B0",
                                "粉": "#E91E63"
                            }
                            return colors[name] || "#999" // 默认灰色
                        }
                    }
                }
            }
        }
    }
}
