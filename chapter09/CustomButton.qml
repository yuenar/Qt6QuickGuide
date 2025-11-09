/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义按钮组件
 * 文件名:     CustomButton.qml
 * 模块功能:  
 * 			- 提供可复用的自定义按钮组件
 * 			- 支持多种状态和交互效果
 * 			- 支持图标和文本显示
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      提供简洁易用的按钮组件
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick

Rectangle {
    id: root
    
    // 公共属性 - 外部可配置的按钮属性
    property string text: "Button"                  // 按钮文本
    property color backgroundColor: "#2196F3"       // 默认背景色
    property color hoverColor: "#1976D2"           // 悬停背景色
    property color pressedColor: "#0D47A1"         // 按下背景色
    property color textColor: "white"              // 文本颜色
    property int fontSize: 14                      // 字体大小
    property bool enabled: true                    // 是否启用
    property string icon: ""                       // 图标文本(可以是emoji或字符)
    // 信号定义 - 按钮交互事件
    signal clicked()    // 点击信号
    signal pressed()    // 按下信号
    signal released()   // 释放信号
    
    // 基本尺寸和外观
    width: 120
    height: 40
    radius: 8
    
    // 动态颜色 - 根据状态改变背景色
    color: {
        if (!enabled) return "#BDBDBD"              // 禁用状态为灰色
        if (mouseArea.pressed) return pressedColor   // 按下状态
        if (mouseArea.containsMouse) return hoverColor  // 悬停状态
        return backgroundColor                       // 默认状态
    }
    
    // 边框设置 - 比背景色稍深的边框
    border.color: Qt.darker(color, 1.2)
    border.width: 1
    
    // 颜色变化动画 - 平滑的颜色过渡
    Behavior on color {
        PropertyAnimation { duration: 150 }
    }
    
    // 内容布局 - 图标和文本的水平排列
    Row {
        anchors.centerIn: parent
        spacing: 8
        
        // 图标文本 - 可选显示
        Text {
            text: root.icon
            font.pixelSize: root.fontSize + 2  // 图标比文本稍大
            color: root.textColor
            visible: root.icon !== ""          // 只有设置了图标才显示
            anchors.verticalCenter: parent.verticalCenter
        }
        
        // 按钮文本 - 主要显示内容
        Text {
            text: root.text
            font.pixelSize: root.fontSize
            font.bold: true
            color: root.textColor
            anchors.verticalCenter: parent.verticalCenter
        }
    }
    
    // 鼠标交互区域 - 处理用户交互
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true          // 启用悬停检测
        enabled: root.enabled       // 跟随按钮的启用状态
        
        // 信号转发 - 将鼠标事件转发为按钮信号
        onClicked: root.clicked()
        onPressed: root.pressed()
        onReleased: root.released()
    }
    
    // 按下效果 - 按下时轻微缩放
    scale: mouseArea.pressed ? 0.95 : 1.0
    Behavior on scale {
        PropertyAnimation { duration: 100 }
    }
    
    // 禁用状态透明度 - 视觉上表示不可用
    opacity: enabled ? 1.0 : 0.6
}