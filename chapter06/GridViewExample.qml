import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("GridView 网格视图示例")
    color: "#f5f5f5"

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "GridView 网格视图示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        Row {
            width: parent.width
            height: parent.height - 60
            spacing: 20

            // 左侧：基本网格视图
            Column {
                width: 280
                height: parent.height
                spacing: 15

                Text {
                    text: "基本 GridView"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 300
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    GridView {
                        id: basicGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 80
                        cellHeight: 80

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

                        delegate: Rectangle {
                            width: basicGridView.cellWidth - 5
                            height: basicGridView.cellHeight - 5
                            color: model.color
                            radius: 8

                            Column {
                                anchors.centerIn: parent
                                spacing: 5

                                Text {
                                    text: icon
                                    font.pixelSize: 32
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                Text {
                                    text: name
                                    color: "white"
                                    font.pixelSize: 10
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    console.log("点击了: " + name)
                                }
                            }
                        }
                    }
                }

                Text {
                    text: "网格大小: " + basicGridView.cellWidth + "x" + basicGridView.cellHeight
                    font.pixelSize: 12
                    color: "#666"
                }
            }

            // 中间：照片网格
            Column {
                width: 300
                height: parent.height
                spacing: 15

                Text {
                    text: "照片网格"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 400
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    GridView {
                        id: photoGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 90
                        cellHeight: 90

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

                        delegate: Rectangle {
                            width: photoGridView.cellWidth - 5
                            height: photoGridView.cellHeight - 5
                            color: "#f0f0f0"
                            radius: 8
                            border.color: mouseArea.containsMouse ? "#2196F3" : "transparent"
                            border.width: 2

                            Column {
                                anchors.centerIn: parent
                                spacing: 2

                                Text {
                                    text: emoji
                                    font.pixelSize: 36
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                Text {
                                    text: title
                                    font.pixelSize: 10
                                    font.bold: true
                                    color: "#333"
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                Text {
                                    text: "❤️ " + likes
                                    font.pixelSize: 8
                                    color: "#666"
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }

                            MouseArea {
                                id: mouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: {
                                    console.log("查看照片: " + title)
                                }
                            }
                        }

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

                Row {
                    spacing: 10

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
                                var emojis = ["🌺", "🌻", "🌷", "🌹", "🌼", "🌿", "🍀", "🌱"]
                                var randomEmoji = emojis[Math.floor(
                                                             Math.random(
                                                                 ) * emojis.length)]
                                photoModel.append({
                                                      "title": "新照片",
                                                      "emoji": randomEmoji,
                                                      "date": "2024-01-23",
                                                      "likes": Math.floor(
                                                                   Math.random(
                                                                       ) * 100)
                                                  })
                            }
                        }
                    }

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
                                if (photoModel.count > 0) {
                                    photoModel.remove(photoModel.count - 1)
                                }
                            }
                        }
                    }
                }
            }

            // 右侧：应用网格
            Column {
                width: 280
                height: parent.height
                spacing: 15

                Text {
                    text: "应用网格"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 350
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    GridView {
                        id: appGridView
                        anchors.fill: parent
                        anchors.margins: 10
                        cellWidth: 70
                        cellHeight: 90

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
