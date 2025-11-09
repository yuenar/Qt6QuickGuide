
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   拖拽操作示例
 * 文件名:     DragDropExample.qml
 * 模块功能:   演示各种拖拽操作的实现方式
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    id: rootWindow

    // 窗口属性设置
    width: 900
    height: 1000
    visible: true
    title: qsTr("拖拽操作示例")
    color: "#f0f0f0" // 浅灰色背景

    // 主容器 - 垂直布局所有示例组件
    Column {
        anchors {
            fill: parent
            margins: 30 // 四周留白
        }
        spacing: 30 // 组件间距

        // 页面标题
        Text {
            text: "拖拽操作示例"

            font {
                pixelSize: 28
                bold: true
            }
            color: "#333"
        }

        // 基本拖拽示例 - 演示最简单的拖拽功能
        BasicDragSection {
            width: parent.width
        }

        // 限制拖拽范围示例 - 演示轴向限制和边界限制
        ConstrainedDragSection {
            width: parent.width
        }

        // 拖拽到目标区域示例 - 演示拖放操作
        DropTargetSection {
            width: parent.width
        }

        // 回弹拖拽效果示例 - 演示动画回弹效果
        BounceDragSection {
            width: parent.width
        }
    }

    // 基本拖拽组件 - 演示最基础的拖拽功能
    component BasicDragSection: Column {
        spacing: 15

        // 章节标题
        Text {
            text: "1. 基本拖拽操作"

            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        // 拖拽容器区域
        Rectangle {
            width: parent.width
            height: 200
            color: "white"
            radius: 8

            border {
                color: "#e0e0e0"
                width: 1
            }

            // 可拖拽的矩形元素
            Rectangle {
                id: basicDragItem

                // 尺寸和初始位置
                width: 80
                height: 80
                x: 50
                y: 60

                // 外观样式
                color: "#2196F3"
                radius: 8

                // 显示文本
                Text {
                    anchors.centerIn: parent
                    text: "拖动我"
                    color: "white"

                    font {
                        bold: true
                    }
                }

                // 鼠标交互区域 - 处理拖拽逻辑
                MouseArea {
                    anchors.fill: parent

                    // 拖拽配置
                    drag {
                        target: parent // 拖拽目标为父矩形
                        axis: Drag.XAndYAxis // 允许X和Y轴方向拖拽
                    }

                    // 按下时的视觉反馈
                    onPressed: {
                        parent.opacity = 0.7 // 降低透明度
                        parent.scale = 1.1 // 稍微放大
                    }

                    // 释放时恢复原状
                    onReleased: {
                        parent.opacity = 1.0 // 恢复透明度
                        parent.scale = 1.0 // 恢复大小
                    }
                }
            }

            // 说明文字
            Text {
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    margins: 10
                }
                text: "可以在整个区域内自由拖拽"
                color: "#666"

                font {
                    pixelSize: 12
                }
            }
        }
    }

    // 限制拖拽范围组件 - 演示轴向限制和边界限制
    component ConstrainedDragSection: Column {
        spacing: 15

        // 章节标题
        Text {
            text: "2. 限制拖拽范围"

            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        // 水平排列两个拖拽示例
        Row {
            spacing: 20

            // 水平拖拽容器 - 只能左右移动
            Rectangle {
                width: 300
                height: 100
                color: "#e8f5e9" // 浅绿色背景
                radius: 8

                border {
                    color: "#4CAF50"
                    width: 2
                }

                // 水平拖拽元素
                Rectangle {
                    id: horizontalDragItem

                    // 尺寸和初始位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20

                    // 外观样式
                    color: "#4CAF50"
                    radius: 8

                    // 方向指示文字
                    Text {
                        anchors.centerIn: parent
                        text: "←→"
                        color: "white"

                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }

                    // 鼠标交互 - 限制为水平拖拽
                    MouseArea {
                        anchors.fill: parent

                        drag {
                            target: parent
                            axis: Drag.XAxis // 只允许X轴拖拽
                            minimumX: 0 // 左边界
                            maximumX: parent.parent.width - parent.width // 右边界
                        }
                    }
                }

                // 说明文字
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅水平拖拽"
                    color: "#2E7D32"

                    font {
                        pixelSize: 10
                    }
                }
            }

            // 垂直拖拽容器 - 只能上下移动
            Rectangle {
                width: 100
                height: 200
                color: "#fff3e0" // 浅橙色背景
                radius: 8

                border {
                    color: "#FF9800"
                    width: 2
                }

                // 垂直拖拽元素
                Rectangle {
                    id: verticalDragItem

                    // 尺寸和初始位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20

                    // 外观样式
                    color: "#FF9800"
                    radius: 8

                    // 方向指示文字
                    Text {
                        anchors.centerIn: parent
                        text: "↕"
                        color: "white"

                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }

                    // 鼠标交互 - 限制为垂直拖拽
                    MouseArea {
                        anchors.fill: parent

                        drag {
                            target: parent
                            axis: Drag.YAxis // 只允许Y轴拖拽
                            minimumY: 0 // 上边界
                            maximumY: parent.parent.height - parent.width // 下边界
                        }
                    }
                }

                // 说明文字
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅垂直\n拖拽"
                    color: "#E65100"
                    horizontalAlignment: Text.AlignHCenter

                    font {
                        pixelSize: 10
                    }
                }
            }
        }
    }

    // 拖拽到目标区域组件 - 演示拖放操作和区域检测
    component DropTargetSection: Column {
        spacing: 15

        // 章节标题
        Text {
            text: "3. 拖拽到目标区域"

            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        // 水平排列源区域和目标区域
        Row {
            spacing: 30

            // 源区域 - 包含可拖拽的项目
            Rectangle {
                width: 200
                height: 150
                color: "#f3e5f5" // 浅紫色背景
                radius: 8

                border {
                    color: "#9C27B0"
                    width: 2
                }

                // 源区域标题
                Text {
                    anchors {
                        top: parent.top
                        horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
                    text: "源区域"
                    color: "#7B1FA2"

                    font {
                        bold: true
                    }
                }

                // 网格布局的可拖拽项目
                Grid {
                    anchors.centerIn: parent
                    columns: 3
                    spacing: 10

                    // 生成6个可拖拽的小方块
                    Repeater {
                        model: 6

                        Rectangle {
                            required property int index

                            width: 40
                            height: 40
                            color: "#9C27B0"
                            radius: 5

                            // 显示项目编号
                            Text {
                                anchors.centerIn: parent
                                text: parent.index + 1
                                color: "white"

                                font {
                                    bold: true
                                }
                            }

                            // 鼠标交互 - 处理拖拽和放置逻辑
                            MouseArea {
                                anchors.fill: parent
                                drag.target: parent

                                // 按下时提升层级和透明度
                                onPressed: {
                                    parent.z = 100 // 提升到最前面
                                    parent.opacity = 0.8 // 半透明效果
                                }

                                // 释放时检查是否在目标区域
                                onReleased: {
                                    parent.z = 0
                                    parent.opacity = 1.0

                                    // 检查是否在目标区域内
                                    checkDropTarget()
                                }

                                // 检查拖放目标的函数
                                function checkDropTarget() {
                                    var targetArea = dropTarget
                                    // 将当前项目坐标转换到目标区域坐标系
                                    var itemPos = parent.mapToItem(targetArea,
                                                                   0, 0)

                                    // 判断是否完全在目标区域内
                                    if (itemPos.x >= 0 && itemPos.y >= 0
                                            && itemPos.x <= targetArea.width - parent.width
                                            && itemPos.y <= targetArea.height - parent.height) {

                                        // 移动到目标区域
                                        parent.parent = targetArea
                                        parent.x = itemPos.x
                                        parent.y = itemPos.y

                                        console.log("项目", parent.index + 1,
                                                    "已放置到目标区域")
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // 目标区域 - 接收拖拽项目的区域
            Rectangle {
                id: dropTarget

                width: 200
                height: 150
                color: "#e1f5fe" // 浅蓝色背景
                radius: 8

                border {
                    color: "#03A9F4"
                    width: 2
                }

                // 目标区域标题
                Text {
                    anchors {
                        top: parent.top
                        horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
                    text: "目标区域"
                    color: "#0277BD"

                    font {
                        bold: true
                    }
                }

                // 提示文字 - 当区域为空时显示
                Text {
                    anchors.centerIn: parent
                    text: "将项目拖拽到这里"
                    color: "#0288D1"
                    visible: children.length <= 1 // 只有标题时显示

                    font {
                        pixelSize: 14
                    }
                }
            }
        }
    }

    // 回弹拖拽组件 - 演示动画回弹效果
    component BounceDragSection: Column {
        spacing: 15
        width: parent.width

        // 章节标题
        Text {
            text: "4. 回弹拖拽效果"
            font.pixelSize: 18
            font.bold: true
            color: "#2196F3"
        }

        // 回弹拖拽容器
        Rectangle {
            width: parent.width
            height: 150
            color: "white"
            border.color: "#e0e0e0"
            border.width: 1
            radius: 8

            // 生成3个回弹拖拽元素
            Repeater {
                model: 3

                Rectangle {
                    id: rectItem
                    width: 80
                    height: 80
                    color: Qt.hsla(index * 0.3, 0.7, 0.6, 1.0) // 根据索引生成不同颜色
                    radius: 40 // 圆形
                    x: 100 + index * 120 // 水平排列
                    y: 35

                    // 记录原始位置 - 用于回弹
                    property real originalX: x
                    property real originalY: y

                    // 显示文字
                    Text {
                        text: "弹性\n" + (index + 1)
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }

                    // X轴回弹动画 - 使用OutBack缓动实现回弹效果
                    Behavior on x {
                        NumberAnimation {
                            duration: 800 // 延长动画时间，使回弹更明显
                            easing.type: Easing.OutBack // 回弹缓动类型
                            easing.overshoot: 2.5 // 增加回弹幅度
                        }
                    }

                    // Y轴回弹动画 - 使用OutBack缓动实现回弹效果
                    Behavior on y {
                        NumberAnimation {
                            duration: 800 // 延长动画时间，使回弹更明显
                            easing.type: Easing.OutBack // 回弹缓动类型
                            easing.overshoot: 2.5 // 增加回弹幅度
                        }
                    }

                    // 鼠标交互 - 处理拖拽和回弹
                    MouseArea {
                        anchors.fill: parent
                        drag.target: rectItem

                        // 按下时放大
                        onPressed: {
                            rectItem.scale = 1.2
                            rectItem.originalX = rectItem.x
                            rectItem.originalY = rectItem.y
                        }

                        // 释放时回到原位置
                        onReleased: {
                            rectItem.scale = 1.0
                            rectItem.x = rectItem.originalX // 触发回弹动画
                            rectItem.y = rectItem.originalY // 触发回弹动画
                        }
                    }
                }
            }

            // 说明文字
            Text {
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 10
                text: "拖拽后会自动回到原位置"
                font.pixelSize: 12
                color: "#666"
            }
        }
    }
}
