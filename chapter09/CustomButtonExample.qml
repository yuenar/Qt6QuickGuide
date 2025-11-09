/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义组件开发示例
 * 文件名:     CustomButtonExample.qml
 * 模块功能:  
 * 			- 演示自定义按钮组件的使用
 * 			- 展示自定义卡片组件的实现
 * 			- 演示自定义输入组件的开发
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示自定义组件开发的最佳实践
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("自定义组件开发示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        // 页面标题
        Text {
            text: "自定义组件开发示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }
        
        // 主要内容区域 - 三列布局展示不同的自定义组件
        Row {
            width: parent.width
            height: parent.height - 60
            spacing: 20
            
            // 左侧：自定义按钮组件示例
            Column {
                width: 280
                height: parent.height
                spacing: 15
                
                Text {
                    text: "自定义按钮组件"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                // 按钮展示容器
                Rectangle {
                    width: parent.width
                    height: 400
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 20
                        
                        // 基本按钮示例
                        Text {
                            text: "基本按钮"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#666"
                        }
                        
                        // 默认样式的自定义按钮
                        CustomButton {
                            text: "默认按钮"
                            onClicked: {
                                console.log("默认按钮被点击")
                            }
                        }
                        
                        // 不同颜色主题的按钮
                        Text {
                            text: "不同颜色的按钮"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#666"
                        }
                        
                        Row {
                            spacing: 10
                            
                            // 成功主题按钮 - 绿色系
                            CustomButton {
                                text: "成功"
                                backgroundColor: "#4CAF50"
                                hoverColor: "#45A049"
                                pressedColor: "#3E8E41"
                                onClicked: {
                                    console.log("成功按钮被点击")
                                }
                            }
                            
                            // 警告主题按钮 - 橙色系
                            CustomButton {
                                text: "警告"
                                backgroundColor: "#FF9800"
                                hoverColor: "#F57C00"
                                pressedColor: "#E65100"
                                onClicked: {
                                    console.log("警告按钮被点击")
                                }
                            }
                        }
                        
                        Row {
                            spacing: 10
                            
                            // 危险主题按钮 - 红色系
                            CustomButton {
                                text: "危险"
                                backgroundColor: "#F44336"
                                hoverColor: "#D32F2F"
                                pressedColor: "#B71C1C"
                                onClicked: {
                                    console.log("危险按钮被点击")
                                }
                            }
                            
                            // 信息主题按钮 - 紫色系
                            CustomButton {
                                text: "信息"
                                backgroundColor: "#9C27B0"
                                hoverColor: "#7B1FA2"
                                pressedColor: "#4A148C"
                                onClicked: {
                                    console.log("信息按钮被点击")
                                }
                            }
                        }
                        
                        // 带图标的按钮示例
                        Text {
                            text: "带图标的按钮"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#666"
                        }
                        
                        Row {
                            spacing: 10
                            
                            // 下载按钮 - 带下载图标
                            CustomButton {
                                text: "下载"
                                icon: "⬇️"
                                backgroundColor: "#607D8B"
                                hoverColor: "#455A64"
                                pressedColor: "#263238"
                                onClicked: {
                                    console.log("下载按钮被点击")
                                }
                            }
                            
                            // 设置按钮 - 带设置图标
                            CustomButton {
                                text: "设置"
                                icon: "⚙️"
                                backgroundColor: "#795548"
                                hoverColor: "#5D4037"
                                pressedColor: "#3E2723"
                                onClicked: {
                                    console.log("设置按钮被点击")
                                }
                            }
                        }
                        
                        // 禁用状态示例
                        Text {
                            text: "禁用状态"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#666"
                        }
                        
                        // 禁用状态的按钮
                        CustomButton {
                            text: "禁用按钮"
                            enabled: false
                        }
                    }
                }
            }
            
            // 中间：自定义卡片组件示例
            Column {
                width: 300
                height: parent.height
                spacing: 15
                
                Text {
                    text: "自定义卡片组件"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                // 卡片展示容器
                Rectangle {
                    width: parent.width
                    height: 400
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        // 简单卡片 - 基础卡片布局
                        Rectangle {
                            id: simpleCard
                            width: parent.width
                            height: 100
                            color: "white"
                            radius: 8
                            border.color: "#e0e0e0"
                            border.width: 1
                            
                            property bool hovered: false
                            
                            // 阴影效果 - 模拟卡片阴影
                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: -2
                                color: "transparent"
                                radius: parent.radius + 2
                                border.color: "#000"
                                border.width: 1
                                opacity: parent.hovered ? 0.1 : 0.05
                                z: -1
                                
                                Behavior on opacity {
                                    PropertyAnimation { duration: 200 }
                                }
                            }
                            
                            // 卡片内容
                            Column {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 8
                                
                                Text {
                                    text: "简单卡片"
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }
                                
                                Text {
                                    text: "这是一个简单的卡片组件示例，展示了基本的卡片布局和样式。"
                                    font.pixelSize: 12
                                    color: "#666"
                                    width: parent.width
                                    wrapMode: Text.WordWrap
                                }
                            }
                            
                            // 鼠标交互
                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: parent.hovered = true
                                onExited: parent.hovered = false
                                onClicked: {
                                    console.log("简单卡片被点击")
                                }
                            }
                            
                            // 悬停缩放效果
                            scale: hovered ? 1.02 : 1.0
                            Behavior on scale {
                                PropertyAnimation { duration: 200 }
                            }
                        }
                        
                        // 带头像的卡片
                        Rectangle {
                            id: avatarCard
                            width: parent.width
                            height: 120
                            color: "white"
                            radius: 8
                            border.color: "#e0e0e0"
                            border.width: 1
                            
                            property bool hovered: false
                            
                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: -2
                                color: "transparent"
                                radius: parent.radius + 2
                                border.color: "#000"
                                border.width: 1
                                opacity: parent.hovered ? 0.1 : 0.05
                                z: -1
                                
                                Behavior on opacity {
                                    PropertyAnimation { duration: 200 }
                                }
                            }
                            
                            Row {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 15
                                
                                Rectangle {
                                    width: 60
                                    height: 60
                                    color: "#2196F3"
                                    radius: 30
                                    anchors.verticalCenter: parent.verticalCenter
                                    
                                    Text {
                                        text: "👤"
                                        anchors.centerIn: parent
                                        font.pixelSize: 32
                                    }
                                }
                                
                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 5
                                    width: parent.width - 90
                                    
                                    Text {
                                        text: "用户卡片"
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#333"
                                    }
                                    
                                    Text {
                                        text: "这是一个带头像的用户卡片，可以显示用户信息和状态。"
                                        font.pixelSize: 12
                                        color: "#666"
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }
                                    
                                    Text {
                                        text: "在线"
                                        font.pixelSize: 10
                                        color: "#4CAF50"
                                        font.bold: true
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: parent.hovered = true
                                onExited: parent.hovered = false
                                onClicked: {
                                    console.log("用户卡片被点击")
                                }
                            }
                            
                            scale: hovered ? 1.02 : 1.0
                            Behavior on scale {
                                PropertyAnimation { duration: 200 }
                            }
                        }
                        
                        // 带操作按钮的卡片
                        Rectangle {
                            id: actionCard
                            width: parent.width
                            height: 140
                            color: "white"
                            radius: 8
                            border.color: "#e0e0e0"
                            border.width: 1
                            
                            property bool hovered: false
                            
                            Rectangle {
                                anchors.fill: parent
                                anchors.margins: -2
                                color: "transparent"
                                radius: parent.radius + 2
                                border.color: "#000"
                                border.width: 1
                                opacity: parent.hovered ? 0.1 : 0.05
                                z: -1
                                
                                Behavior on opacity {
                                    PropertyAnimation { duration: 200 }
                                }
                            }
                            
                            Column {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 10
                                
                                Text {
                                    text: "操作卡片"
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333"
                                }
                                
                                Text {
                                    text: "这个卡片包含了操作按钮，用户可以执行相关操作。"
                                    font.pixelSize: 12
                                    color: "#666"
                                    width: parent.width
                                    wrapMode: Text.WordWrap
                                }
                                
                                Row {
                                    spacing: 10
                                    
                                    CustomButton {
                                        text: "编辑"
                                        width: 60
                                        height: 30
                                        fontSize: 10
                                        backgroundColor: "#4CAF50"
                                        onClicked: {
                                            console.log("编辑按钮被点击")
                                        }
                                    }
                                    
                                    CustomButton {
                                        text: "删除"
                                        width: 60
                                        height: 30
                                        fontSize: 10
                                        backgroundColor: "#F44336"
                                        onClicked: {
                                            console.log("删除按钮被点击")
                                        }
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: parent.hovered = true
                                onExited: parent.hovered = false
                                propagateComposedEvents: true
                            }
                            
                            scale: hovered ? 1.02 : 1.0
                            Behavior on scale {
                                PropertyAnimation { duration: 200 }
                            }
                        }
                    }
                }
            }
            
            // 右侧：自定义输入框
            Column {
                width: 280
                height: parent.height
                spacing: 15
                
                Text {
                    text: "自定义输入组件"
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
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 20
                        
                        // 自定义文本输入框
                        Column {
                            spacing: 8
                            width: parent.width
                            
                            Text {
                                text: "自定义文本输入框"
                                font.pixelSize: 14
                                font.bold: true
                                color: "#666"
                            }
                            
                            Rectangle {
                                id: customInput
                                width: parent.width
                                height: 50
                                color: "white"
                                border.color: textInput.activeFocus ? "#2196F3" : "#e0e0e0"
                                border.width: 2
                                radius: 8
                                
                                property alias text: textInput.text
                                property string placeholder: "请输入文本..."
                                
                                Row {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 10
                                    
                                    Text {
                                        text: "📝"
                                        font.pixelSize: 20
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                    
                                    TextInput {
                                        id: textInput
                                        width: parent.width - 40
                                        height: parent.height
                                        font.pixelSize: 14
                                        verticalAlignment: TextInput.AlignVCenter
                                        color: "#333"
                                        
                                        Text {
                                            text: customInput.placeholder
                                            color: "#999"
                                            font.pixelSize: 14
                                            anchors.verticalCenter: parent.verticalCenter
                                            visible: parent.text.length === 0 && !parent.activeFocus
                                        }
                                    }
                                }
                                
                                Behavior on border.color {
                                    PropertyAnimation { duration: 200 }
                                }
                            }
                            
                            Text {
                                text: "输入内容: " + customInput.text
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                        
                        // 自定义搜索框
                        Column {
                            spacing: 8
                            width: parent.width
                            
                            Text {
                                text: "自定义搜索框"
                                font.pixelSize: 14
                                font.bold: true
                                color: "#666"
                            }
                            
                            Rectangle {
                                id: searchBox
                                width: parent.width
                                height: 50
                                color: "#f8f9fa"
                                border.color: searchInput.activeFocus ? "#2196F3" : "transparent"
                                border.width: 2
                                radius: 25
                                
                                property alias text: searchInput.text
                                
                                Row {
                                    anchors.fill: parent
                                    anchors.margins: 15
                                    spacing: 10
                                    
                                    Text {
                                        text: "🔍"
                                        font.pixelSize: 18
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                    
                                    TextInput {
                                        id: searchInput
                                        width: parent.width - 60
                                        height: parent.height
                                        font.pixelSize: 14
                                        verticalAlignment: TextInput.AlignVCenter
                                        color: "#333"
                                        
                                        Text {
                                            text: "搜索..."
                                            color: "#999"
                                            font.pixelSize: 14
                                            anchors.verticalCenter: parent.verticalCenter
                                            visible: parent.text.length === 0 && !parent.activeFocus
                                        }
                                    }
                                    
                                    Rectangle {
                                        width: 20
                                        height: 20
                                        color: "transparent"
                                        anchors.verticalCenter: parent.verticalCenter
                                        visible: searchInput.text.length > 0
                                        
                                        Text {
                                            text: "✕"
                                            anchors.centerIn: parent
                                            color: "#999"
                                            font.pixelSize: 14
                                        }
                                        
                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: {
                                                searchInput.text = ""
                                            }
                                        }
                                    }
                                }
                                
                                Behavior on border.color {
                                    PropertyAnimation { duration: 200 }
                                }
                            }
                            
                            Text {
                                text: "搜索内容: " + searchBox.text
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                        
                        // 自定义开关
                        Column {
                            spacing: 8
                            width: parent.width
                            
                            Text {
                                text: "自定义开关组件"
                                font.pixelSize: 14
                                font.bold: true
                                color: "#666"
                            }
                            
                            Rectangle {
                                id: customSwitch
                                width: 80
                                height: 40
                                color: isOn ? "#4CAF50" : "#e0e0e0"
                                radius: 20
                                
                                property bool isOn: false
                                
                                Rectangle {
                                    id: switchHandle
                                    width: 32
                                    height: 32
                                    radius: 16
                                    color: "white"
                                    x: customSwitch.isOn ? 44 : 4
                                    y: 4
                                    
                                    border.color: "#ddd"
                                    border.width: 1
                                    
                                    Behavior on x {
                                        PropertyAnimation { duration: 200 }
                                    }
                                }
                                
                                Behavior on color {
                                    PropertyAnimation { duration: 200 }
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        customSwitch.isOn = !customSwitch.isOn
                                    }
                                }
                            }
                            
                            Text {
                                text: "开关状态: " + (customSwitch.isOn ? "开启" : "关闭")
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                    }
                }
            }
        }
    }
}