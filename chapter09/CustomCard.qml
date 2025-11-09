/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义卡片组件
 * 文件名:     CustomCard.qml
 * 模块功能:  
 * 			- 提供可复用的卡片组件
 * 			- 支持图片、标题、描述和操作按钮
 * 			- 支持悬停效果和阴影
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      提供Material Design风格的卡片组件
 ***************************************************************************/

import QtQuick

Rectangle {
    id: root
    
    // 公共属性 - 外部可配置的卡片属性
    property string title: "标题"                   // 卡片标题
    property string subtitle: "副标题"              // 卡片副标题
    property string description: "这是卡片的描述内容"  // 卡片描述
    property string image: ""                       // 图片内容(可以是emoji或图片路径)
    property color cardColor: "white"               // 卡片背景色
    property bool elevated: true                    // 是否显示阴影效果
    
    // 信号定义 - 卡片交互事件
    signal clicked()        // 取消按钮点击信号
    signal actionClicked()  // 操作按钮点击信号
    
    // 基本尺寸和外观
    width: 300
    height: 400
    color: cardColor
    radius: 12
    
    // 阴影效果 - 使用layer实现卡片阴影
    layer.enabled: elevated
    layer.effect: ShaderEffect {
        property real shadowOpacity: 0.3
    }
    
    // 卡片内容布局 - 垂直排列
    Column {
        anchors.fill: parent
        spacing: 0
        
        // 图片区域 - 卡片顶部的图片展示区
        Rectangle {
            width: parent.width
            height: 180
            color: "#E3F2FD"
            radius: root.radius
            
            // 图片或占位符显示
            Text {
                text: root.image.length > 0 ? root.image : "🖼️"
                anchors.centerIn: parent
                font.pixelSize: 64
            }
            
            // 只保留顶部圆角 - 覆盖底部圆角
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: parent.radius
                color: parent.color
            }
        }
        
        // 内容区域 - 标题、副标题和描述文本
        Column {
            width: parent.width
            padding: 20
            spacing: 10
            
            // 主标题
            Text {
                text: root.title
                font.pixelSize: 22
                font.bold: true
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            // 副标题
            Text {
                text: root.subtitle
                font.pixelSize: 14
                color: "#666"
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            // 描述文本 - 限制最大行数并支持省略
            Text {
                text: root.description
                font.pixelSize: 14
                color: "#333"
                width: parent.width - 40
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
            }
        }
        
        // 操作按钮区域 - 卡片底部的操作按钮
        Item {
            width: parent.width
            height: 60
            
            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 20
                spacing: 10
                
                // 取消按钮 - 边框样式
                Rectangle {
                    width: 80
                    height: 36
                    color: "transparent"
                    border.color: "#2196F3"
                    border.width: 2
                    radius: 18
                    
                    Text {
                        text: "取消"
                        anchors.centerIn: parent
                        color: "#2196F3"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.clicked()
                    }
                }
                
                // 操作按钮 - 填充样式
                Rectangle {
                    width: 80
                    height: 36
                    color: "#2196F3"
                    radius: 18
                    
                    Text {
                        text: "操作"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.actionClicked()
                    }
                }
            }
        }
    }
    
    // 鼠标悬停效果 - 整个卡片的交互反馈
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        propagateComposedEvents: true  // 允许事件传递给子元素
        
        // 鼠标进入时放大
        onEntered: {
            root.scale = 1.02
        }
        
        // 鼠标离开时恢复
        onExited: {
            root.scale = 1.0
        }
    }
    
    // 缩放动画 - 平滑的悬停效果
    Behavior on scale {
        NumberAnimation {
            duration: 200
            easing.type: Easing.OutQuad
        }
    }
}