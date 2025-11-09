/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义对话框组件
 * 文件名:     CustomDialog.qml
 * 模块功能:  
 * 			- 提供可复用的对话框组件
 * 			- 支持自定义标题、消息和按钮
 * 			- 支持显示/隐藏动画效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      提供模态对话框功能
 ***************************************************************************/

import QtQuick

Item {
    id: root
    
    // 对话框属性 - 外部可配置的对话框属性
    property string title: "标题"              // 对话框标题
    property string message: "消息内容"         // 对话框消息
    property string confirmText: "确认"        // 确认按钮文本
    property string cancelText: "取消"         // 取消按钮文本
    property bool showCancel: true            // 是否显示取消按钮
    property bool dialogVisible: false        // 对话框是否可见
    
    // 信号定义 - 对话框交互事件
    signal confirmed()  // 确认信号
    signal cancelled()  // 取消信号
    
    // 覆盖整个父窗口 - 模态对话框
    anchors.fill: parent
    z: 1000  // 确保在最顶层显示
    visible: root.dialogVisible
    
    // 背景遮罩 - 半透明黑色背景
    Rectangle {
        anchors.fill: parent
        color: "#80000000"  // 50%透明度的黑色
        opacity: root.dialogVisible ? 1 : 0
        
        // 透明度变化动画
        Behavior on opacity {
            NumberAnimation {
                duration: 200
            }
        }
        
        // 背景点击区域 - 防止误触关闭
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // 点击背景不做任何操作，避免误触
            }
        }
    }
    
    // 对话框主体 - 白色圆角矩形
    Rectangle {
        id: dialog
        
        width: 400
        height: 200
        anchors.centerIn: parent
        color: "white"
        radius: 12
        
        // 显示/隐藏动画效果
        scale: root.dialogVisible ? 1 : 0.8
        opacity: root.dialogVisible ? 1 : 0
        
        // 缩放动画 - 弹出效果
        Behavior on scale {
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutBack
            }
        }
        
        // 透明度动画
        Behavior on opacity {
            NumberAnimation {
                duration: 200
            }
        }
        
        // 阻止点击事件传播到背景
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // 阻止事件传播
            }
        }
    
        // 阴影效果 - 简单的阴影模拟
        Rectangle {
            anchors.fill: parent
            anchors.margins: -2
            color: "#20000000"
            radius: parent.radius + 2
            z: -1
        }
        
        // 对话框内容布局
        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 20
            
            // 标题文本
            Text {
                text: root.title
                font.pixelSize: 20
                font.bold: true
                color: "#333"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 消息内容文本
            Text {
                text: root.message
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 按钮区域 - 右对齐的按钮组
            Row {
                anchors.right: parent.right
                spacing: 10
                
                // 取消按钮 - 边框样式
                Rectangle {
                    width: 80
                    height: 36
                    color: "transparent"
                    border.color: "#999"
                    border.width: 1
                    radius: 6
                    visible: root.showCancel  // 根据属性控制显示
                    
                    Text {
                        text: root.cancelText
                        anchors.centerIn: parent
                        color: "#666"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.dialogVisible = false
                            root.cancelled()
                        }
                        // 阻止事件传播到背景
                        propagateComposedEvents: false
                    }
                }
                
                // 确认按钮 - 填充样式
                Rectangle {
                    width: 80
                    height: 36
                    color: "#2196F3"
                    radius: 6
                    
                    Text {
                        text: root.confirmText
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.dialogVisible = false
                            root.confirmed()
                        }
                        // 阻止事件传播到背景
                        propagateComposedEvents: false
                    }
                }
            }
        }
    }
}