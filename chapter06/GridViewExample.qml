/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   GridView网格视图示例
 * 文件名:     GridViewExample.qml
 * 模块功能:  
 * 			- 演示GridView组件的基本用法和高级特性
 * 			- 展示基本网格、照片网格和应用网格
 * 			- 提供交互式操作和动态数据管理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      GridView适用于网格布局展示，支持自定义单元格大小
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    // 窗口基本属性
    width: 900
    height: 700
    visible: true
    title: qsTr("GridView 网格视图示例")
    color: "#f5f5f5"

    // 主容器 - 垂直布局
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 页面标题
        Text {
            text: "GridView 网格视图示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        // 三列网格示例布局
        Row {
            width: parent.width
            height: parent.height - 60
            spacing: 20

            // 左侧：基本网格视图示例
            Column {
                width: 280
                height: parent.height
                spacing: 15

                // 标题
                Text {
                    text: "基本 GridView"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                // 基本GridView容器
                Rectangle {
                    width: parent.width
                    height: 300
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    // 基本GridView - 展示文件类型图标
                    GridView {
                        id: basicGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 80   // 单元格宽度
                        cellHeight: 80  // 单元格高度

                        // 文件类型数据模型
                        model: ListModel {
                            ListElement {
                                name: "文档"
                                icon: "📄"
                                color: "#2196F3"
                            }
                            ListElement {
                                name: "图片"
                                icon: "🖼️"
                                color: "#4CAF50"
                            }
                            ListElement {
                                name: "音乐"
                                icon: "🎵"
                                color: "#FF9800"
                            }
                            ListElement {
                                name: "视频"
                                icon: "🎬"
                                color: "#F44336"
                            }
                            ListElement {
                                name: "压缩包"
                                icon: "📦"
                                color: "#9C27B0"
                            }
                            ListElement {
                                name: "代码"
                                icon: "💻"
                                color: "#607D8B"
                            }
                            ListElement {
                                name: "表格"
                                icon: "📊"
                                color: "#795548"
                            }
                            ListElement {
                                name: "演示"
                                icon: "📽️"
                                color: "#E91E63"
                            }
                            ListElement {
                                name: "字体"
                                icon: "🔤"
                                color: "#673AB7"
                            }
                            ListElement {
                                name: "设置"
                                icon: "⚙️"
                                color: "#3F51B5"
                            }
                        }

                        // 委托 - 定义每个网格项的外观
                        delegate: Rectangle {
                            width: basicGridView.cellWidth - 5   // 留出间距
                            height: basicGridView.cellHeight - 5
                            color: model.color  // 使用模型中的颜色
                            radius: 8

                            // 文件图标和名称布局
                            Column {
                                anchors.centerIn: parent
                                spacing: 5

                                // 文件类型图标
                                Text {
                                    text: icon
                                    font.pixelSize: 32
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                // 文件类型名称
                                Text {
                                    text: name
                                    color: "white"
                                    font.pixelSize: 10
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }

                            // 点击交互
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    console.log("点击了: " + name)
                                }
                            }
                        }
                    }
                }

                // 显示网格单元格大小信息
                Text {
                    text: "网格大小: " + basicGridView.cellWidth + "x" + basicGridView.cellHeight
                    font.pixelSize: 12
                    color: "#666"
                }
            }

            // 中间：照片网格示例
            Column {
                width: 300
                height: parent.height
                spacing: 15

                // 标题
                Text {
                    text: "照片网格"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                // 照片GridView容器
                Rectangle {
                    width: parent.width
                    height: 400
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    // 照片GridView - 展示相册，包含头部
                    GridView {
                        id: photoGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 90   // 照片单元格大小
                        cellHeight: 90

                        // 照片数据模型
                        model: ListModel {
                            id: photoModel
                            ListElement {
                                title: "风景1"
                                emoji: "🌅"
                                date: "2024-01-15"
                                likes: 23
                            }
                            ListElement {
                                title: "风景2"
                                emoji: "🏔️"
                                date: "2024-01-16"
                                likes: 45
                            }
                            ListElement {
                                title: "城市"
                                emoji: "🏙️"
                                date: "2024-01-17"
                                likes: 67
                            }
                            ListElement {
                                title: "海滩"
                                emoji: "🏖️"
                                date: "2024-01-18"
                                likes: 89
                            }
                            ListElement {
                                title: "森林"
                                emoji: "🌲"
                                date: "2024-01-19"
                                likes: 34
                            }
                            ListElement {
                                title: "花朵"
                                emoji: "🌸"
                                date: "2024-01-20"
                                likes: 56
                            }
                            ListElement {
                                title: "动物"
                                emoji: "🦋"
                                date: "2024-01-21"
                                likes: 78
                            }
                            ListElement {
                                title: "建筑"
                                emoji: "🏛️"
                                date: "2024-01-22"
                                likes: 12
                            }
                        }

                        // 照片委托 - 带悬停效果的照片卡片
                        delegate: Rectangle {
                            width: photoGridView.cellWidth - 5
                            height: photoGridView.cellHeight - 5
                            color: "#f0f0f0"
                            radius: 8
                            border.color: mouseArea.containsMouse ? "#2196F3" : "transparent"
                            border.width: 2

                            // 照片内容布局
                            Column {
                                anchors.centerIn: parent
                                spacing: 2

                                // 照片表情图标
                                Text {
                                    text: emoji
                                    font.pixelSize: 36
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                // 照片标题
                                Text {
                                    text: title
                                    font.pixelSize: 10
                                    font.bold: true
                                    color: "#333"
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                // 点赞数
                                Text {
                                    text: "❤️ " + likes
                                    font.pixelSize: 8
                                    color: "#666"
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }

                            // 鼠标交互
                            MouseArea {
                                id: mouseArea
                                anchors.fill: parent
                                hoverEnabled: true  // 启用悬停效果
                                onClicked: {
                                    console.log("查看照片: " + title)
                                }
                            }
                        }

                        // GridView头部组件
                        header: Rectangle {
                            width: photoGridView.width
                            height: 40
                            color: "#2196F3"
                            radius: 8

                            Text {
                                text: "我的相册 (" + photoModel.count + " 张)"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 14
                                font.bold: true
                            }
                        }
                    }
                }

                // 操作按钮
                Row {
                    spacing: 10

                    // 添加照片按钮
                    Rectangle {
                        width: 60
                        height: 25
                        color: "#4CAF50"
                        radius: 5

                        Text {
                            text: "添加"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 10
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                // 随机选择表情图标
                                var emojis = ["🌺", "🌻", "🌷", "🌹", "🌼", "🌿", "🍀", "🌱"]
                                var randomEmoji = emojis[Math.floor(Math.random() * emojis.length)]
                                
                                // 动态添加新照片到模型
                                photoModel.append({
                                    "title": "新照片",
                                    "emoji": randomEmoji,
                                    "date": "2024-01-23",
                                    "likes": Math.floor(Math.random() * 100)
                                })
                            }
                        }
                    }

                    // 删除照片按钮
                    Rectangle {
                        width: 60
                        height: 25
                        color: "#F44336"
                        radius: 5

                        Text {
                            text: "删除"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 10
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                // 删除最后一张照片
                                if (photoModel.count > 0) {
                                    photoModel.remove(photoModel.count - 1)
                                }
                            }
                        }
                    }
                }
            }

            // 右侧：应用网格示例
            Column {
                width: 280
                height: parent.height
                spacing: 15

                // 标题
                Text {
                    text: "应用网格"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                // 应用GridView容器
                Rectangle {
                    width: parent.width
                    height: 350
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    // 应用GridView - 展示应用商店风格的应用列表
                    GridView {
                        id: appGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 70   // 应用图标单元格大小
                        cellHeight: 90

                        // 应用数据模型
                        model: ListModel {
                            ListElement {
                                name: "计算器"
                                icon: "🧮"
                                category: "工具"
                                installed: true
                            }
                            ListElement {
                                name: "日历"
                                icon: "📅"
                                category: "工具"
                                installed: true
                            }
                            ListElement {
                                name: "相机"
                                icon: "📷"
                                category: "媒体"
                                installed: true
                            }
                            ListElement {
                                name: "音乐"
                                icon: "🎵"
                                category: "媒体"
                                installed: false
                            }
                            ListElement {
                                name: "地图"
                                icon: "🗺️"
                                category: "导航"
                                installed: true
                            }
                            ListElement {
                                name: "天气"
                                icon: "🌤️"
                                category: "工具"
                                installed: false
                            }
                        }

                        delegate: Rectangle {
                            width: appGridView.cellWidth - 5
                            height: appGridView.cellHeight - 5
                            color: "transparent"

                            Column {
                                anchors.centerIn: parent
                                spacing: 5

                                Rectangle {
                                    width: 50
                                    height: 50
                                    color: installed ? "#e3f2fd" : "#f5f5f5"
                                    radius: 12
                                    border.color: installed ? "#2196F3" : "#e0e0e0"
                                    border.width: 1
                                    anchors.horizontalCenter: parent.horizontalCenter

                                    Text {
                                        text: icon
                                        font.pixelSize: 28
                                        anchors.centerIn: parent
                                        opacity: installed ? 1.0 : 0.5
                                    }

                                    Rectangle {
                                        width: 16
                                        height: 16
                                        color: installed ? "#4CAF50" : "#FF9800"
                                        radius: 8
                                        anchors.right: parent.right
                                        anchors.top: parent.top
                                        anchors.margins: -2

                                        Text {
                                            text: installed ? "✓" : "!"
                                            anchors.centerIn: parent
                                            color: "white"
                                            font.pixelSize: 10
                                            font.bold: true
                                        }
                                    }
                                }

                                Text {
                                    text: name
                                    font.pixelSize: 10
                                    font.bold: true
                                    color: "#333"
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    width: parent.width
                                    horizontalAlignment: Text.AlignHCenter
                                    elide: Text.ElideRight
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    console.log("应用: " + name + " (已安装: " + installed + ")")
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
