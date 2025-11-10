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
import QtQuick.Controls.Material

ApplicationWindow {
    visible: true
    width: 600
    height: 800
    title: "Button 示例"

    Column {
        anchors.centerIn: parent
        spacing: 30

        // 普通按钮
        Button {
            text: "普通按钮"
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                console.log("按钮被点击")
            }
        }

        // 刷新按钮
        Button {
            text: "刷新"
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                console.log("刷新")
            }
        }

        // 扁平按钮
        Button {
            text: "扁平按钮"
            flat: true
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                console.log("扁平按钮点击")
            }
        }

        // 高亮按钮
        Button {
            text: "高亮按钮"
            highlighted: true
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                console.log("高亮按钮点击")
            }
        }

        // 禁用按钮
        Button {
            text: "禁用按钮"
            enabled: false
            anchors.horizontalCenter: parent.horizontalCenter
        }

        // 自定义样式按钮
        Button {
            text: "自定义样式"
            anchors.horizontalCenter: parent.horizontalCenter
            background: Rectangle {
                color: parent.pressed ? "#1976D2" : parent.hovered ? "#42A5F5" : "#2196F3"
                radius: 8
                Behavior on color {
                    ColorAnimation {
                        duration: 150
                    }
                }
            }
            contentItem: Text {
                text: parent.text
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
            }
        }

        // 圆形按钮
        Button {
            width: 60
            height: 60
            text: "+"
            font.pixelSize: 24
            anchors.horizontalCenter: parent.horizontalCenter
            background: Rectangle {
                color: parent.pressed ? "#388E3C" : "#4CAF50"
                radius: 30
            }
            contentItem: Text {
                text: parent.text
                color: "white"
                font.pixelSize: parent.font.pixelSize
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }

        // 按钮组
        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter

            Button {
                text: "左"
                checkable: true
                ButtonGroup.group: buttonGroup
            }

            Button {
                text: "中"
                checkable: true
                checked: true
                ButtonGroup.group: buttonGroup
            }

            Button {
                text: "右"
                checkable: true
                ButtonGroup.group: buttonGroup
            }

            ButtonGroup {
                id: buttonGroup
                exclusive: true
            }
        }
    }
}
