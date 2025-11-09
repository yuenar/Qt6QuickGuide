/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   ListView列表视图示例
 * 文件名:     ListViewExample.qml
 * 模块功能:  
 * 			- 演示ListView组件的基本用法和高级特性
 * 			- 展示基本列表、高级列表、水平列表和分组列表
 * 			- 提供交互式操作和动态数据管理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      ListView适用于大数据集，支持虚拟化和高性能滚动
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
    title: qsTr("ListView 列表视图示例")
    color: "#f5f5f5"

    // 主容器 - 水平布局，展示三种不同的ListView
    Row {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 左侧：基本列表示例
        Column {
            width: 280
            height: parent.height
            spacing: 20

            // 标题
            Text {
                text: "基本 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            // 基本ListView容器
            Rectangle {
                width: parent.width
                height: 300
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                // 基本ListView - 展示商品列表
                ListView {
                    id: basicListView
                    anchors.fill: parent
                    anchors.margins: 10

                    // 数据模型 - 使用ListModel定义商品数据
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

                    // 委托 - 定义每个列表项的外观
                    delegate: Rectangle {
                        width: basicListView.width
                        height: 60
                        color: index % 2 === 0 ? "#f8f9fa" : "white"  // 交替背景色

                        // 列表项内容布局
                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            // 分类图标
                            Rectangle {
                                width: 40
                                height: 40
                                // 根据分类设置不同颜色
                                color: category === "水果" ? "#4CAF50" : 
                                       category === "蔬菜" ? "#FF9800" : "#2196F3"
                                radius: 20
                                anchors.verticalCenter: parent.verticalCenter

                                // 显示商品名称首字母
                                Text {
                                    text: name.charAt(0)
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                    font.pixelSize: 18
                                }
                            }

                            // 商品信息
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2

                                // 商品名称
                                Text {
                                    text: name
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }

                                // 分类和价格
                                Text {
                                    text: category + " • ¥" + price
                                    font.pixelSize: 12
                                    color: "#666"
                                }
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

            // 显示列表项数量
            Text {
                text: "项目数量: " + basicListView.count
                font.pixelSize: 12
                color: "#666"
            }
        }

        // 中间：高级列表示例
        Column {
            width: 300
            height: parent.height
            spacing: 20

            // 标题
            Text {
                text: "高级 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            // 高级ListView容器
            Rectangle {
                width: parent.width
                height: 400
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                // 高级ListView - 展示联系人列表，包含头部和底部
                ListView {
                    id: advancedListView
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 5  // 列表项间距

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

                    // 联系人委托 - 复杂的列表项设计
                    delegate: Rectangle {
                        width: advancedListView.width
                        height: 80
                        color: mouseArea.containsMouse ? "#e3f2fd" : "transparent"
                        radius: 8

                        // 联系人信息布局
                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 15

                            // 头像区域
                            Rectangle {
                                width: 60
                                height: 60
                                color: "#f0f0f0"
                                radius: 30
                                anchors.verticalCenter: parent.verticalCenter

                                // 头像表情
                                Text {
                                    text: avatar
                                    anchors.centerIn: parent
                                    font.pixelSize: 32
                                }

                                // 在线状态指示器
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

                            // 联系人详细信息
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 4
                                width: parent.width - 90

                                // 姓名
                                Text {
                                    text: name
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }

                                // 电话
                                Text {
                                    text: phone
                                    font.pixelSize: 14
                                    color: "#666"
                                }

                                // 邮箱（支持文本省略）
                                Text {
                                    text: email
                                    font.pixelSize: 12
                                    color: "#999"
                                    width: parent.width
                                    elide: Text.ElideRight  // 文本过长时省略
                                }
                            }
                        }

                        // 鼠标交互
                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true  // 启用悬停效果
                            onClicked: {
                                console.log("联系人: " + name)
                            }
                        }
                    }

                    // ListView头部组件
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

                    // ListView底部组件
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

            // 操作按钮
            Row {
                spacing: 10

                // 添加联系人按钮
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
                            // 动态添加新联系人到模型
                            contactModel.append({
                                "name": "新联系人",
                                "phone": "138-0000-000" + (contactModel.count + 1),
                                "email": "new@example.com",
                                "avatar": "👤",
                                "online": Math.random() > 0.5  // 随机在线状态
                            })
                        }
                    }
                }

                // 删除联系人按钮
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
                            // 删除最后一个联系人
                            if (contactModel.count > 0) {
                                contactModel.remove(contactModel.count - 1)
                            }
                        }
                    }
                }
            }
        }

        // 右侧：水平列表和分组列表示例
        Column {
            width: 280
            height: parent.height
            spacing: 20

            // 标题
            Text {
                text: "水平 ListView"
                font.pixelSize: 18
                font.bold: true
                color: "#333"
            }

            // 水平ListView容器
            Rectangle {
                width: parent.width
                height: 120
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                // 水平ListView - 展示照片画廊
                ListView {
                    id: horizontalListView
                    anchors.fill: parent
                    anchors.margins: 10
                    orientation: ListView.Horizontal  // 设置为水平方向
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

                    // 日程项委托
                    delegate: Rectangle {
                        width: groupedListView.width
                        height: 50
                        color: "transparent"

                        // 日程项内容布局
                        Row {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            // 日程类型图标
                            Rectangle {
                                width: 30
                                height: 30
                                // 根据日程类型设置不同颜色
                                color: type === "meeting" ? "#2196F3" : 
                                       type === "meal" ? "#4CAF50" : 
                                       type === "training" ? "#FF9800" : 
                                       type === "visit" ? "#9C27B0" : "#F44336"
                                radius: 15
                                anchors.verticalCenter: parent.verticalCenter

                                // 根据类型显示不同图标
                                Text {
                                    text: type === "meeting" ? "📅" : 
                                          type === "meal" ? "🍽️" : 
                                          type === "training" ? "📚" : 
                                          type === "visit" ? "🤝" : "🎉"
                                    anchors.centerIn: parent
                                    font.pixelSize: 16
                                }
                            }

                            // 日程详细信息
                            Column {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 2

                                // 日程标题
                                Text {
                                    text: title
                                    font.pixelSize: 14
                                    font.bold: true
                                    color: "#333"
                                }

                                // 日程时间
                                Text {
                                    text: time
                                    font.pixelSize: 12
                                    color: "#666"
                                }
                            }
                        }

                        // 点击交互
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
