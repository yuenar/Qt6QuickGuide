/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   ListView列表视图示例
 * 文件名:     ListViewExample.qml
 * 模块功能:   演示ListView的各种使用方式和功能
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("ListView 列表视图示例")
    color: "#f5f5f5"
    
    Row {
        anchors {
            fill: parent
            margins: 20
        }
        spacing: 20
        
        // 基本列表示例
        BasicListSection {
            width: 280
            height: parent.height
        }
        
        // 高级列表示例
        AdvancedListSection {
            width: 300
            height: parent.height
        }
        
        // 水平和分组列表示例
        HorizontalAndGroupedSection {
            width: 280
            height: parent.height
        }
    }
    
    // 基本列表组件
    component BasicListSection: Column {
        spacing: 20
        
        Text {
            text: "基本 ListView"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#333"
        }
        
        Rectangle {
            width: parent.width
            height: 300
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            ListView {
                id: basicListView
                
                anchors {
                    fill: parent
                    margins: 10
                }
                
                // 启用性能优化
                cacheBuffer: 200
                reuseItems: true
                
                model: ListModel {
                    ListElement { name: "苹果"; price: 5.99; category: "水果" }
                    ListElement { name: "香蕉"; price: 3.50; category: "水果" }
                    ListElement { name: "橙子"; price: 4.20; category: "水果" }
                    ListElement { name: "胡萝卜"; price: 2.80; category: "蔬菜" }
                    ListElement { name: "西红柿"; price: 6.50; category: "蔬菜" }
                    ListElement { name: "土豆"; price: 1.99; category: "蔬菜" }
                    ListElement { name: "牛奶"; price: 8.90; category: "饮品" }
                    ListElement { name: "果汁"; price: 12.50; category: "饮品" }
                }
                
                delegate: ProductDelegate {
                    width: ListView.view.width
                    
                    required property string name
                    required property real price
                    required property string category
                    required property int index
                }
            }
        }
        
        Text {
            text: "项目数量: " + basicListView.count
            color: "#666"
            
            font {
                pixelSize: 12
            }
        }
    }
    
    // 高级列表组件
    component AdvancedListSection: Column {
        spacing: 20
        
        Text {
            text: "高级 ListView"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#333"
        }
        
        Rectangle {
            width: parent.width
            height: 400
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            ListView {
                id: advancedListView
                
                anchors {
                    fill: parent
                    margins: 10
                }
                spacing: 5
                
                // 性能优化
                cacheBuffer: 300
                reuseItems: true
                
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
                
                delegate: ContactDelegate {
                    width: ListView.view.width
                    
                    required property string name
                    required property string phone
                    required property string email
                    required property string avatar
                    required property bool online
                }
                
                // 头部
                header: Rectangle {
                    width: ListView.view.width
                    height: 50
                    color: "#2196F3"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "联系人列表"
                        color: "white"
                        
                        font {
                            pixelSize: 18
                            bold: true
                        }
                    }
                }
                
                // 底部
                footer: Rectangle {
                    width: ListView.view.width
                    height: 40
                    color: "#f8f9fa"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "共 " + contactModel.count + " 个联系人"
                        color: "#666"
                        
                        font {
                            pixelSize: 14
                        }
                    }
                }
            }
        }
        
        // 操作按钮
        Row {
            spacing: 10
            
            ActionButton {
                text: "添加"
                color: "#4CAF50"
                
                onClicked: {
                    contactModel.append({
                        name: "新联系人",
                        phone: "138-0000-000" + (contactModel.count + 1),
                        email: "new@example.com",
                        avatar: "👤",
                        online: Math.random() > 0.5
                    })
                }
            }
            
            ActionButton {
                text: "删除"
                color: "#F44336"
                
                onClicked: {
                    if (contactModel.count > 0) {
                        contactModel.remove(contactModel.count - 1)
                    }
                }
            }
        }
    }
    
    // 水平和分组列表组件
    component HorizontalAndGroupedSection: Column {
        spacing: 20
        
        Text {
            text: "水平 ListView"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#333"
        }
        
        Rectangle {
            width: parent.width
            height: 120
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            ListView {
                id: horizontalListView
                
                anchors {
                    fill: parent
                    margins: 10
                }
                orientation: ListView.Horizontal
                spacing: 10
                
                // 性能优化
                cacheBuffer: 200
                
                model: ListModel {
                    ListElement { title: "照片1"; image: "📷"; color: "#E91E63" }
                    ListElement { title: "照片2"; image: "🖼️"; color: "#9C27B0" }
                    ListElement { title: "照片3"; image: "🎨"; color: "#673AB7" }
                    ListElement { title: "照片4"; image: "🌅"; color: "#3F51B5" }
                    ListElement { title: "照片5"; image: "🌄"; color: "#2196F3" }
                    ListElement { title: "照片6"; image: "🏞️"; color: "#03A9F4" }
                }
                
                delegate: PhotoDelegate {
                    width: 80
                    height: ListView.view.height
                    
                    required property string title
                    required property string image
                    required property string color
                }
            }
        }
        
        // 分组列表
        Text {
            text: "分组 ListView"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#333"
        }
        
        Rectangle {
            width: parent.width
            height: 300
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            ListView {
                id: groupedListView
                
                anchors {
                    fill: parent
                    margins: 10
                }
                
                // 性能优化
                cacheBuffer: 200
                reuseItems: true
                
                model: ListModel {
                    ListElement { section: "今天"; title: "会议"; time: "09:00"; type: "meeting" }
                    ListElement { section: "今天"; title: "午餐"; time: "12:00"; type: "meal" }
                    ListElement { section: "今天"; title: "项目评审"; time: "15:00"; type: "meeting" }
                    ListElement { section: "明天"; title: "培训"; time: "10:00"; type: "training" }
                    ListElement { section: "明天"; title: "客户拜访"; time: "14:00"; type: "visit" }
                    ListElement { section: "后天"; title: "团建活动"; time: "全天"; type: "activity" }
                }
                
                // 分组配置
                section {
                    property: "section"
                    criteria: ViewSection.FullString
                    delegate: SectionDelegate {
                        width: ListView.view.width
                        
                        required property string section
                    }
                }
                
                delegate: ScheduleDelegate {
                    width: ListView.view.width
                    
                    required property string title
                    required property string time
                    required property string type
                }
            }
        }
    // 产品委托组件
    component ProductDelegate: Rectangle {
        height: 60
        color: index % 2 === 0 ? "#f8f9fa" : "white"
        
        required property string name
        required property real price
        required property string category
        required property int index
        
        Row {
            anchors {
                fill: parent
                margins: 10
            }
            spacing: 10
            
            Rectangle {
                width: 40
                height: 40
                radius: 20
                color: category === "水果" ? "#4CAF50" : 
                       category === "蔬菜" ? "#FF9800" : "#2196F3"
                
                anchors.verticalCenter: parent.verticalCenter
                
                Text {
                    anchors.centerIn: parent
                    text: name.charAt(0)
                    color: "white"
                    
                    font {
                        bold: true
                        pixelSize: 18
                    }
                }
            }
            
            Column {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 2
                
                Text {
                    text: name
                    color: "#333"
                    
                    font {
                        pixelSize: 16
                        bold: true
                    }
                }
                
                Text {
                    text: category + " • ¥" + price
                    color: "#666"
                    
                    font {
                        pixelSize: 12
                    }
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
    
    // 联系人委托组件
    component ContactDelegate: Rectangle {
        height: 80
        color: mouseArea.containsMouse ? "#e3f2fd" : "transparent"
        radius: 8
        
        required property string name
        required property string phone
        required property string email
        required property string avatar
        required property bool online
        
        Row {
            anchors {
                fill: parent
                margins: 10
            }
            spacing: 15
            
            Rectangle {
                width: 60
                height: 60
                color: "#f0f0f0"
                radius: 30
                
                anchors.verticalCenter: parent.verticalCenter
                
                Text {
                    anchors.centerIn: parent
                    text: avatar
                    
                    font {
                        pixelSize: 32
                    }
                }
                
                Rectangle {
                    width: 16
                    height: 16
                    radius: 8
                    color: online ? "#4CAF50" : "#9E9E9E"
                    
                    anchors {
                        right: parent.right
                        bottom: parent.bottom
                    }
                    
                    border {
                        color: "white"
                        width: 2
                    }
                }
            }
            
            Column {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 4
                width: parent.width - 90
                
                Text {
                    text: name
                    color: "#333"
                    
                    font {
                        pixelSize: 16
                        bold: true
                    }
                }
                
                Text {
                    text: phone
                    color: "#666"
                    
                    font {
                        pixelSize: 14
                    }
                }
                
                Text {
                    text: email
                    width: parent.width
                    elide: Text.ElideRight
                    color: "#999"
                    
                    font {
                        pixelSize: 12
                    }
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
    
    // 照片委托组件
    component PhotoDelegate: Rectangle {
        color: model.color
        radius: 8
        
        required property string title
        required property string image
        required property string color
        
        Column {
            anchors.centerIn: parent
            spacing: 5
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: image
                
                font {
                    pixelSize: 32
                }
            }
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: title
                color: "white"
                
                font {
                    pixelSize: 12
                    bold: true
                }
            }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: {
                console.log("查看: " + title)
            }
        }
    }
    
    // 分组标题委托组件
    component SectionDelegate: Rectangle {
        height: 30
        color: "#f0f0f0"
        
        required property string section
        
        Text {
            anchors {
                left: parent.left
                leftMargin: 10
                verticalCenter: parent.verticalCenter
            }
            text: section
            color: "#666"
            
            font {
                pixelSize: 14
                bold: true
            }
        }
    }
    
    // 日程委托组件
    component ScheduleDelegate: Rectangle {
        height: 50
        color: "transparent"
        
        required property string title
        required property string time
        required property string type
        
        Row {
            anchors {
                fill: parent
                margins: 10
            }
            spacing: 10
            
            Rectangle {
                width: 30
                height: 30
                radius: 15
                color: type === "meeting" ? "#2196F3" :
                       type === "meal" ? "#4CAF50" :
                       type === "training" ? "#FF9800" :
                       type === "visit" ? "#9C27B0" : "#F44336"
                
                anchors.verticalCenter: parent.verticalCenter
                
                Text {
                    anchors.centerIn: parent
                    text: type === "meeting" ? "📅" :
                          type === "meal" ? "🍽️" :
                          type === "training" ? "📚" :
                          type === "visit" ? "🤝" : "🎉"
                    
                    font {
                        pixelSize: 16
                    }
                }
            }
            
            Column {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 2
                
                Text {
                    text: title
                    color: "#333"
                    
                    font {
                        pixelSize: 14
                        bold: true
                    }
                }
                
                Text {
                    text: time
                    color: "#666"
                    
                    font {
                        pixelSize: 12
                    }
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
    
    // 操作按钮组件
    component ActionButton: Rectangle {
        width: 80
        height: 30
        radius: 5
        
        property string text: ""
        property color color: "#4CAF50"
        signal clicked()
        
        Text {
            anchors.centerIn: parent
            text: parent.text
            color: "white"
            
            font {
                pixelSize: 12
            }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: {
                parent.clicked()
            }
        }
    }
}
