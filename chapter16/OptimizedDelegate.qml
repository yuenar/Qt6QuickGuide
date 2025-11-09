/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   优化的ListView委托组件
 * 文件名:     OptimizedDelegate.qml
 * 模块功能:  
 * 			- 高性能的列表项委托
 * 			- 条件动画控制
 * 			- 优化的重绘机制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      展示ListView委托的性能优化技巧
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic

Rectangle {
    id: root
    
    // 委托基本属性
    height: 80
    color: model.isActive ? "#e8f5e8" : "#f5f5f5"
    border.color: model.isActive ? "green" : "lightgray"
    border.width: 1

    // 动画控制属性，用于性能优化
    property bool animationEnabled: true

    Row {
        // 主要内容布局
        anchors.fill: parent
        anchors.margins: 10
        spacing: 15

        Rectangle {
            // 状态指示器
            width: 12
            height: 12
            radius: 6
            color: model.isActive ? "green" : "gray"
            anchors.verticalCenter: parent.verticalCenter

            SequentialAnimation on opacity {
                // 优化：只在需要时启用动画，避免不必要的CPU消耗
                running: root.animationEnabled && model.isActive
                loops: Animation.Infinite
                
                NumberAnimation {
                    // 淡出动画
                    to: 0.3
                    duration: 1000
                }
                NumberAnimation {
                    // 淡入动画
                    to: 1.0
                    duration: 1000
                }
            }
        }

        Column {
            // 文本信息区域
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5
            width: parent.width - 150

            Text {
                // 主标题
                text: model.title
                font.pixelSize: 16
                font.bold: true
                color: model.isActive ? "darkgreen" : "black"
                elide: Text.ElideRight
                width: parent.width
            }

            Text {
                // 描述文本
                text: model.description
                font.pixelSize: 12
                color: "gray"
                elide: Text.ElideRight
                width: parent.width
            }

            Text {
                // 分类信息
                text: "分类: " + model.category
                font.pixelSize: 10
                color: "darkgray"
            }
        }

        Column {
            // 进度显示区域
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5
            width: 100

            Text {
                // 进度百分比
                text: model.value + "%"
                font.pixelSize: 14
                anchors.horizontalCenter: parent.horizontalCenter
            }

            ProgressBar {
                // 进度条
                width: parent.width
                from: 0
                to: 100
                value: model.value

                background: Rectangle {
                    // 优化：简化背景，减少不必要的重绘
                    color: "#e0e0e0"
                    radius: 3
                }

                contentItem: Rectangle {
                    // 进度条内容，根据进度值动态着色
                    width: parent.visualPosition * parent.width
                    height: parent.height
                    radius: 3
                    color: model.value > 70 ? "green" : model.value > 40 ? "orange" : "red"
                }
            }
        }
    }

    MouseArea {
        // 鼠标交互区域
        anchors.fill: parent
        hoverEnabled: true

        onEntered: {
            // 鼠标悬停效果
            root.color = Qt.lighter(root.color, 1.1)
        }

        onExited: {
            // 恢复原始颜色
            root.color = model.isActive ? "#e8f5e8" : "#f5f5f5"
        }

        onClicked: {
            // 点击事件处理
            console.log("Clicked item:", model.title)
        }
    }
}
