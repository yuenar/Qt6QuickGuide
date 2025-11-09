
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   PathView 路径视图示例
 * 文件名:     PathViewExample.qml
 * 模块功能:
 * 			- 演示路径视图的基本用法
 * 			- 展示3D 轮播效果的使用
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      PathView需要path
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 600
    visible: true
    title: qsTr("PathView 路径视图示例")
    color: "#212121"

    Column {
        anchors.centerIn: parent
        spacing: 30

        Text {
            text: "3D 轮播效果"
            font.pixelSize: 32
            font.bold: true
            color: "white"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        PathView {
            id: pathView
            width: 700
            height: 400

            model: ListModel {
                ListElement {
                    title: "卡片 1"
                    color: "#F44336"
                }
                ListElement {
                    title: "卡片 2"
                    color: "#E91E63"
                }
                ListElement {
                    title: "卡片 3"
                    color: "#9C27B0"
                }
                ListElement {
                    title: "卡片 4"
                    color: "#673AB7"
                }
                ListElement {
                    title: "卡片 5"
                    color: "#3F51B5"
                }
                ListElement {
                    title: "卡片 6"
                    color: "#2196F3"
                }
                ListElement {
                    title: "卡片 7"
                    color: "#03A9F4"
                }
                ListElement {
                    title: "卡片 8"
                    color: "#00BCD4"
                }
            }

            delegate: Rectangle {
                id: delegateItem
                width: 250
                height: 350
                color: model.color
                radius: 15

                scale: PathView.iconScale
                opacity: PathView.iconOpacity
                z: PathView.iconZ

                Column {
                    anchors.centerIn: parent
                    spacing: 20

                    Text {
                        text: "📱"
                        font.pixelSize: 100
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: model.title
                        font.pixelSize: 28
                        font.bold: true
                        color: "white"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "点击查看详情"
                        font.pixelSize: 14
                        color: "white"
                        opacity: 0.7
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pathView.currentIndex = index
                    }
                }

                transform: Rotation {
                    origin.x: delegateItem.width / 2
                    origin.y: delegateItem.height / 2
                    axis {
                        x: 0
                        y: 1
                        z: 0
                    }
                    angle: delegateItem.PathView.iconAngle
                }
            }

            // 路径定义 - 创建3D轮播路径
            path: Path {
                // 路径起点（左侧）
                startX: -100
                startY: 200

                // 左侧卡片属性（最小、最透明、最倾斜）
                PathAttribute {
                    name: "iconScale"
                    value: 0.6  // 缩放60%
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.4  // 透明度40%
                }
                PathAttribute {
                    name: "iconZ"
                    value: 0    // 最底层
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 70   // 向右倾斜70度
                }

                // 移动到左中位置
                PathLine {
                    x: 200
                    y: 150
                }

                // 左中卡片属性（中等大小和透明度）
                PathAttribute {
                    name: "iconScale"
                    value: 0.8  // 缩放80%
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.7  // 透明度70%
                }
                PathAttribute {
                    name: "iconZ"
                    value: 10   // 中间层
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 40   // 向右倾斜40度
                }

                // 移动到中心位置
                PathLine {
                    x: 350
                    y: 200
                }

                // 中心卡片属性（最大、完全不透明、无倾斜）
                PathAttribute {
                    name: "iconScale"
                    value: 1.0  // 原始大小
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 1.0  // 完全不透明
                }
                PathAttribute {
                    name: "iconZ"
                    value: 100  // 最顶层
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 0    // 无旋转
                }

                // 移动到右中位置
                PathLine {
                    x: 500
                    y: 150
                }

                // 右中卡片属性（中等大小和透明度）
                PathAttribute {
                    name: "iconScale"
                    value: 0.8  // 缩放80%
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.7  // 透明度70%
                }
                PathAttribute {
                    name: "iconZ"
                    value: 10   // 中间层
                }
                PathAttribute {
                    name: "iconAngle"
                    value: -40  // 向左倾斜40度
                }

                // 移动到右侧终点
                PathLine {
                    x: 800
                    y: 200
                }

                // 右侧卡片属性（最小、最透明、最倾斜）
                PathAttribute {
                    name: "iconScale"
                    value: 0.6  // 缩放60%
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.4  // 透明度40%
                }
                PathAttribute {
                    name: "iconZ"
                    value: 0    // 最底层
                }
                PathAttribute {
                    name: "iconAngle"
                    value: -70  // 向左倾斜70度
                }
            }

            // PathView配置
            pathItemCount: 7                    // 路径上同时显示的项目数
            preferredHighlightBegin: 0.5        // 高亮区域开始位置（中心）
            preferredHighlightEnd: 0.5          // 高亮区域结束位置（中心）
        }

        // 页面指示器
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            // 使用Repeater创建指示点
            Repeater {
                model: pathView.count

                // 指示点
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: pathView.currentIndex === index ? "white" : "#666"

                    // 颜色变化动画
                    Behavior on color {
                        ColorAnimation {
                            duration: 200
                        }
                    }

                    // 点击切换到对应卡片
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            pathView.currentIndex = index
                        }
                    }
                }
            }
        }
    }
}
