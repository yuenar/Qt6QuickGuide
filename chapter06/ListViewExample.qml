import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("ListView 列表视图示例")
    color: "#f5f5f5"

    Row {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 左侧：基本列表
        Column {
            width: 280
            height: parent.height
            spacing: 20

            Text {
                text: "基本 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            Rectangle {
                width: parent.width
                height: 300
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                ListView {
                    id: basicListView
                    anchors.fill: parent
                    anchors.margins: 10

                    model: ListModel {
                        ListElement {
                            name: "苹果"
                            price: 5.99
                            category: "水果"
                        }
                        ListElement {
                            name: "香蕉"
                            price: 3.50
                            category: "水果"
                        }
                        ListElement {
                            name: "橙子"
                            price: 4.20
                            category: "水果"
                        }
                        ListElement {
                            name: "胡萝卜"
                            price: 2.80
                            category: "蔬菜"
                        }
                        ListElement {
                            name: "西红柿"
                            price: 6.50
                            category: "蔬菜"
                        }
                        ListElement {
                            name: "土豆"
                            price: 1.99
                            category: "蔬菜"
                        }
                        ListElement {
                            name: "牛奶"
                            price: 8.90
                            category: "饮品"
                        }
                        ListElement {
                            name: "果汁"
                            price: 12.50
                            category: "饮品"
                        }
                    }

                    delegate: Rectangle {
                        width: basicListView.width
                        height: 60
                        color: index % 2 === 0 ? "#f8f9fa" : "white"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            Rectangle {
                                width: 40
                                height: 40
                                color: category === "水果" ? "#4CAF50" : category
                                                           === "蔬菜" ? "#FF9800" : "#2196F3"
                                radius: 20
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: name.charAt(0)
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    font.pixelSize: 18
                                }
                            }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2

                                Text {
                                    text: name
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }

                                Text {
                                    text: category + " • ¥" + price
                                    font.pixelSize: 12
                                    color: "#666"
                                }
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
                text: "项目数量: " + basicListView.count
                font.pixelSize: 12
                color: "#666"
            }
        }

        // 中间：高级列表
        Column {
            width: 300
            height: parent.height
            spacing: 20

            Text {
                text: "高级 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            Rectangle {
                width: parent.width
                height: 400
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                ListView {
                    id: advancedListView
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 5

                    model: ListModel {
                        id: contactModel
                        ListElement {
                            name: "张三"
                            phone: "138-0000-0001"
                            email: "zhangsan@example.com"
                            avatar: "👨‍💼"
                            online: true
                        }
                        ListElement {
                            name: "李四"
                            phone: "138-0000-0002"
                            email: "lisi@example.com"
                            avatar: "👩‍💻"
                            online: false
                        }
                        ListElement {
                            name: "王五"
                            phone: "138-0000-0003"
                            email: "wangwu@example.com"
                            avatar: "👨‍🎨"
                            online: true
                        }
                        ListElement {
                            name: "赵六"
                            phone: "138-0000-0004"
                            email: "zhaoliu@example.com"
                            avatar: "👩‍🔬"
                            online: false
                        }
                        ListElement {
                            name: "钱七"
                            phone: "138-0000-0005"
                            email: "qianqi@example.com"
                            avatar: "👨‍🏫"
                            online: true
                        }
                    }

                    delegate: Rectangle {
                        width: advancedListView.width
                        height: 80
                        color: mouseArea.containsMouse ? "#e3f2fd" : "transparent"
                        radius: 8

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 15

                            Rectangle {
                                width: 60
                                height: 60
                                color: "#f0f0f0"
                                radius: 30
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: avatar
                                    anchors.centerIn: parent
                                    font.pixelSize: 32
                                }

                                Rectangle {
                                    width: 16
                                    height: 16
                                    color: online ? "#4CAF50" : "#9E9E9E"
                                    radius: 8
                                    anchors.right: parent.right
                                    anchors.bottom: parent.bottom
                                    border.color: "white"
                                    border.width: 2
                                }
                            }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 4
                                width: parent.width - 90

                                Text {
                                    text: name
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }

                                Text {
                                    text: phone
                                    font.pixelSize: 14
                                    color: "#666"
                                }

                                Text {
                                    text: email
                                    font.pixelSize: 12
                                    color: "#999"
                                    width: parent.width
                                    elide: Text.ElideRight
                                }
                            }
                        }

                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                console.log("联系人: " + name)
                            }
                        }
                    }

                    // 头部
                    header: Rectangle {
                        width: advancedListView.width
                        height: 50
                        color: "#2196F3"
                        radius: 8

                        Text {
                            text: "联系人列表"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 18
                            font.bold: true
                        }
                    }

                    // 底部
                    footer: Rectangle {
                        width: advancedListView.width
                        height: 40
                        color: "#f8f9fa"
                        radius: 8

                        Text {
                            text: "共 " + contactModel.count + " 个联系人"
                            anchors.centerIn: parent
                            color: "#666"
                            font.pixelSize: 14
                        }
                    }
                }
            }

            Row {
                spacing: 10

                Rectangle {
                    width: 80
                    height: 30
                    color: "#4CAF50"
                    radius: 5

                    Text {
                        text: "添加"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            contactModel.append({
                                                    "name": "新联系人",
                                                    "phone": "138-0000-000"
                                                             + (contactModel.count + 1),
                                                    "email": "new@example.com",
                                                    "avatar": "👤",
                                                    "online": Math.random(
                                                                  ) > 0.5
                                                })
                        }
                    }
                }

                Rectangle {
                    width: 80
                    height: 30
                    color: "#F44336"
                    radius: 5

                    Text {
                        text: "删除"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 12
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (contactModel.count > 0) {
                                contactModel.remove(contactModel.count - 1)
                            }
                        }
                    }
                }
            }
        }

        // 右侧：水平列表
        Column {
            width: 280
            height: parent.height
            spacing: 20

            Text {
                text: "水平 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            Rectangle {
                width: parent.width
                height: 120
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                ListView {
                    id: horizontalListView
                    anchors.fill: parent
                    anchors.margins: 10
                    orientation: ListView.Horizontal
                    spacing: 10

                    model: ListModel {
                        ListElement {
                            title: "照片1"
                            image: "📷"
                            color: "#E91E63"
                        }
                        ListElement {
                            title: "照片2"
                            image: "🖼️"
                            color: "#9C27B0"
                        }
                        ListElement {
                            title: "照片3"
                            image: "🎨"
                            color: "#673AB7"
                        }
                        ListElement {
                            title: "照片4"
                            image: "🌅"
                            color: "#3F51B5"
                        }
                        ListElement {
                            title: "照片5"
                            image: "🌄"
                            color: "#2196F3"
                        }
                        ListElement {
                            title: "照片6"
                            image: "🏞️"
                            color: "#03A9F4"
                        }
                    }

                    delegate: Rectangle {
                        width: 80
                        height: horizontalListView.height
                        color: model.color
                        radius: 8

                        Column {
                            anchors.centerIn: parent
                            spacing: 5

                            Text {
                                text: image
                                font.pixelSize: 32
                                anchors.horizontalCenter: parent.horizontalCenter
                            }

                            Text {
                                text: title
                                color: "white"
                                font.pixelSize: 12
                                font.bold: true
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("查看: " + title)
                            }
                        }
                    }
                }
            }

            // 分组列表
            Text {
                text: "分组 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            Rectangle {
                width: parent.width
                height: 300
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                ListView {
                    id: groupedListView
                    anchors.fill: parent
                    anchors.margins: 10

                    model: ListModel {
                        ListElement {
                            section: "今天"
                            title: "会议"
                            time: "09:00"
                            type: "meeting"
                        }
                        ListElement {
                            section: "今天"
                            title: "午餐"
                            time: "12:00"
                            type: "meal"
                        }
                        ListElement {
                            section: "今天"
                            title: "项目评审"
                            time: "15:00"
                            type: "meeting"
                        }
                        ListElement {
                            section: "明天"
                            title: "培训"
                            time: "10:00"
                            type: "training"
                        }
                        ListElement {
                            section: "明天"
                            title: "客户拜访"
                            time: "14:00"
                            type: "visit"
                        }
                        ListElement {
                            section: "后天"
                            title: "团建活动"
                            time: "全天"
                            type: "activity"
                        }
                    }

                    section.property: "section"
                    section.criteria: ViewSection.FullString
                    section.delegate: Rectangle {
                        width: groupedListView.width
                        height: 30
                        color: "#f0f0f0"

                        Text {
                            text: section
                            anchors.left: parent.left
                            anchors.leftMargin: 10
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 14
                            font.bold: true
                            color: "#666"
                        }
                    }

                    delegate: Rectangle {
                        width: groupedListView.width
                        height: 50
                        color: "transparent"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            Rectangle {
                                width: 30
                                height: 30
                                color: type === "meeting" ? "#2196F3" : type === "meal" ? "#4CAF50" : type === "training" ? "#FF9800" : type === "visit" ? "#9C27B0" : "#F44336"
                                radius: 15
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    text: type === "meeting" ? "📅" : type === "meal" ? "🍽️" : type === "training" ? "📚" : type === "visit" ? "🤝" : "🎉"
                                    anchors.centerIn: parent
                                    font.pixelSize: 16
                                }
                            }

                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2

                                Text {
                                    text: title
                                    font.pixelSize: 14
                                    font.bold: true
                                    color: "#333"
                                }

                                Text {
                                    text: time
                                    font.pixelSize: 12
                                    color: "#666"
                                }
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("日程: " + title)
                            }
                        }
                    }
                }
            }
        }
    }
}
