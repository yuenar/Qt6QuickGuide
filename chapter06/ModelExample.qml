

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   动态模型操作示例
 * 文件名:     ModelExample.qml
 * 模块功能:
 * 			- 演示ListModel的动态操作
 * 			- 展示模型数据的增删改查
 * 			- 提供待办事项管理功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示如何动态操作ListModel，包括添加、删除、修改数据
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    // 窗口基本属性
    width: 500
    height: 700
    visible: true
    title: qsTr("动态模型操作示例")
    color: "#f5f5f5"

    // 主容器 - 垂直布局
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 页面标题
        Text {
            text: "待办事项列表"
            font.pixelSize: 24
            font.bold: true
        }

        // 输入区域 - 添加新任务
        Row {
            width: parent.width
            spacing: 10

            // 输入框容器
            Rectangle {
                width: parent.width - 90
                height: 45
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8

                // 任务输入框
                TextInput {
                    id: taskInput
                    anchors.fill: parent
                    anchors.margins: 15
                    font.pixelSize: 14
                    verticalAlignment: TextInput.AlignVCenter

                    // 占位符文本
                    Text {
                        text: "添加新任务..."
                        color: "#999"
                        font.pixelSize: 14
                        anchors.verticalCenter: parent.verticalCenter
                        visible: parent.text.length === 0
                    }

                    // 回车键添加任务
                    Keys.onReturnPressed: {
                        addTask()
                    }
                }
            }

            // 添加按钮
            Rectangle {
                width: 80
                height: 45
                color: "#2196F3"
                radius: 8

                Text {
                    text: "添加"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: addTask()
                }
            }
        }

        // 任务列表容器
        Rectangle {
            width: parent.width
            height: 550
            color: "white"
            radius: 10

            // 任务ListView
            ListView {
                id: taskListView
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8
                clip: true // 裁剪超出边界的内容

                // 任务数据模型 - 包含初始数据
                model: ListModel {
                    id: taskModel
                    ListElement {
                        task: "学习 QML 基础"
                        completed: false
                    }
                    ListElement {
                        task: "完成项目文档"
                        completed: false
                    }
                    ListElement {
                        task: "代码审查"
                        completed: true
                    }
                }

                // 任务项委托
                delegate: Rectangle {
                    width: taskListView.width - 20
                    height: 60
                    color: "#fafafa"
                    radius: 8

                    // 任务项内容布局
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15

                        // 完成状态复选框
                        Rectangle {
                            width: 30
                            height: 30
                            color: model.completed ? "#4CAF50" : "transparent"
                            border.color: model.completed ? "#4CAF50" : "#999"
                            border.width: 2
                            radius: 15
                            anchors.verticalCenter: parent.verticalCenter

                            // 完成标记
                            Text {
                                text: "✓"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 18
                                font.bold: true
                                visible: model.completed
                            }

                            // 点击切换完成状态
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    // 使用setProperty修改模型数据
                                    taskModel.setProperty(index, "completed",
                                                          !model.completed)
                                }
                            }
                        }

                        // 任务文本
                        Text {
                            text: model.task
                            font.pixelSize: 16
                            font.strikeout: model.completed // 已完成任务显示删除线
                            color: model.completed ? "#999" : "#333"
                            width: parent.width - 100
                            elide: Text.ElideRight // 文本过长时省略
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        // 删除按钮
                        Rectangle {
                            width: 35
                            height: 35
                            color: "#F44336"
                            radius: 18
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                text: "×"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 24
                            }

                            // 点击删除任务
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    // 从模型中删除指定索引的项
                                    taskModel.remove(index)
                                }
                            }
                        }
                    }
                }
            }
        }

        // 统计信息
        Row {
            width: parent.width
            spacing: 20

            // 总任务数
            Text {
                text: "总计: " + taskModel.count
                font.pixelSize: 14
                color: "#666"
            }

            // 已完成任务数
            Text {
                text: "已完成: " + getCompletedCount()
                font.pixelSize: 14
                color: "#4CAF50"
            }
        }
    }

    // 计算已完成任务数量
    function getCompletedCount() {
        var count = 0
        // 遍历模型中的所有项
        for (var i = 0; i < taskModel.count; i++) {
            if (taskModel.get(i).completed) {
                count++
            }
        }
        return count
    }

    // 添加新任务
    function addTask() {
        // 检查输入是否为空
        if (taskInput.text.trim().length > 0) {
            // 向模型追加
            taskModel.append({
                                 "task": taskInput.text,
                                 "completed": false
                             })
            // 清空输入框
            taskInput.text = ""
        }
    }
}
