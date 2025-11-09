/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Button控件示例
 * 文件名:     ButtonExample.qml
 * 模块功能:  
 * 			- 演示Button控件的基本用法
 * 			- 展示不同样式的按钮
 * 			- 演示按钮组的使用
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示Button控件的各种用法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic

ApplicationWindow {
    visible: true
    width: 600
    height: 800
    title: "Button 示例"

    Column {
        anchors.centerIn: parent
        spacing: 20

        // 基本按钮 - 最简单的按钮用法
        Button {
            text: "普通按钮"
            onClicked: {
                console.log("按钮被点击")
            }
        }

        // 带图标的按钮 - 可以添加图标增强视觉效果
        Button {
            text: "刷新"

            // 移除图标，因为图片文件不存在
            // icon.source: "refresh.png"
            // icon.color: "transparent"
            onClicked: {
                console.log("刷新")
            }
        }

        // 扁平按钮 - 无背景的按钮样式
        Button {
            text: "扁平按钮"
            flat: true  // 设置为扁平样式，无背景

            onClicked: {
                console.log("扁平按钮点击")
            }
        }

        // 高亮按钮 - 突出显示的按钮
        Button {
            text: "高亮按钮"
            highlighted: true  // 高亮显示，通常用于主要操作

            onClicked: {
                console.log("高亮按钮点击")
            }
        }

        // 禁用按钮 - 不可点击的按钮状态
        Button {
            text: "禁用按钮"
            enabled: false  // 禁用按钮，用户无法点击
        }

        // 自定义样式按钮 - 完全自定义外观
        Button {
            text: "自定义样式"

            // 自定义背景
            background: Rectangle {
                // 根据按钮状态改变颜色
                color: parent.pressed ? "#1976D2" : parent.hovered ? "#42A5F5" : "#2196F3"
                radius: 8

                // 颜色变化动画
                Behavior on color {
                    ColorAnimation {
                        duration: 150
                    }
                }
            }

            // 自定义文本内容
            contentItem: Text {
                text: parent.text
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
            }
        }

        // 圆形按钮 - 特殊形状的按钮
        Button {
            width: 60
            height: 60
            text: "+"
            font.pixelSize: 24

            // 圆形背景
            background: Rectangle {
                color: parent.pressed ? "#388E3C" : "#4CAF50"
                radius: 30  // 半径为宽度的一半，形成圆形
            }

            // 居中显示文本
            contentItem: Text {
                text: parent.text
                color: "white"
                font.pixelSize: parent.font.pixelSize
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }

        // 按钮组 - 互斥选择的按钮组合
        Row {
            spacing: 10

            // 左按钮
            Button {
                text: "左"
                checkable: true  // 可选中状态
                ButtonGroup.group: buttonGroup  // 加入按钮组
            }

            // 中按钮
            Button {
                text: "中"
                checkable: true
                ButtonGroup.group: buttonGroup
            }

            // 右按钮
            Button {
                text: "右"
                checkable: true
                checked: true  // 默认选中
                ButtonGroup.group: buttonGroup
            }

            // 按钮组定义 - 管理互斥选择
            ButtonGroup {
                id: buttonGroup
                exclusive: true  // 互斥选择，只能选中一个

                // 处理选择事件
                onClicked: function (button) {
                    console.log("选中:", button.text)
                }
            }
        }
    }
}
