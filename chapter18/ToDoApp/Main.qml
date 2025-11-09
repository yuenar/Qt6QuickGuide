/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   待办事项应用主界面
 * 文件名:     Main.qml
 * 模块功能:  
 *             - 待办事项管理的主界面
 *             - 实现MVVM架构模式
 *             - 支持任务的增删改查和过滤
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      待办事项应用，展示MVVM架构在实际项目中的应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import com.example.todo 1.0

ApplicationWindow {
    id: root
    visible: true
    width: 600
    height: 800
    title: "MVVM 待办事项"

    // ViewModel实例：业务逻辑和数据管理
    TodoViewModel {
        id: viewModel

        // 错误处理：当发生错误时显示对话框
        onErrorOccurred: function (message) {
            errorDialog.text = message
            errorDialog.open()
        }
    }

    // 错误对话框：显示错误信息
    Dialog {
        id: errorDialog
        property alias text: errorText.text

        modal: true
        anchors.centerIn: parent
        title: "错误"
        width: 350
        Label {
            id: errorText
            color: "#F44336"
            wrapMode: Text.WordWrap
        }

        standardButtons: Dialog.Ok
    }

    // 主布局：垂直排列的界面元素
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // 标题栏：应用标题显示区域
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: "#2196F3"

            Text {
                text: "待办事项"
                anchors.centerIn: parent
                font.pixelSize: 28
                font.bold: true
                color: "white"
            }
        }

        // 输入区域：新建待办事项的输入界面
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            color: "#F5F5F5"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 10

                // 标题输入框：待办事项的主要内容
                TextField {
                    id: titleInput
                    Layout.fillWidth: true
                    placeholderText: "添加新待办..."
                    font.pixelSize: 16

                    // 回车键快捷添加
                    Keys.onReturnPressed: addButton.clicked()
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    // 描述输入框：待办事项的详细描述
                    TextField {
                        id: descInput
                        Layout.fillWidth: true
                        placeholderText: "描述（可选）"
                        font.pixelSize: 14
                    }

                    // 添加按钮：创建新的待办事项
                    Button {
                        id: addButton
                        text: "添加"
                        highlighted: true

                        onClicked: {
                            // 调用ViewModel的添加命令
                            viewModel.addTodoCommand(titleInput.text,
                                                     descInput.text)
                            titleInput.clear()
                            descInput.clear()
                            titleInput.forceActiveFocus()
                        }
                    }
                }
            }
        }

        // 过滤按钮：待办事项的状态过滤器
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "white"

            RowLayout {
                anchors.centerIn: parent
                spacing: 10

                // 过滤按钮组：使用Repeater生成多个过滤选项
                Repeater {
                    model: [{
                            "text": "全部",
                            "filter": TodoViewModel.All
                        }, {
                            "text": "进行中",
                            "filter": TodoViewModel.Active
                        }, {
                            "text": "已完成",
                            "filter": TodoViewModel.Completed
                        }]

                    Button {
                        text: modelData.text
                        flat: viewModel.currentFilter !== modelData.filter
                        highlighted: viewModel.currentFilter === modelData.filter

                        // 切换过滤器
                        onClicked: {
                            viewModel.currentFilter = modelData.filter
                        }
                    }
                }
            }
        }

        // 列表视图：显示待办事项列表
        ListView {
            id: listView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            // 数据绑定：绑定到ViewModel的过滤模型
            model: viewModel.filteredModel

            // 待办事项委托：定义每个待办事项的显示样式
            delegate: ItemDelegate {
                width: ListView.view.width
                height: 80

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15

                    // 完成状态复选框
                    CheckBox {
                        checked: model.completed
                        onToggled: {
                            viewModel.toggleCompletedCommand(index)
                        }
                    }

                    // 待办事项内容：标题和描述
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 5

                        // 待办事项标题
                        Text {
                            text: model.title
                            font.pixelSize: 16
                            font.strikeout: model.completed    // 完成时显示删除线
                            color: model.completed ? "#999" : "#333"
                            Layout.fillWidth: true
                            wrapMode: Text.WordWrap
                        }

                        // 待办事项描述
                        Text {
                            text: model.description
                            font.pixelSize: 12
                            color: "#666"
                            visible: text.length > 0
                            Layout.fillWidth: true
                            wrapMode: Text.WordWrap
                        }
                    }

                    // 删除按钮：移除待办事项
                    Button {
                        text: "删除"
                        flat: true

                        onClicked: {
                            viewModel.removeTodoCommand(index)
                        }
                    }
                }
            }

            // 空状态提示：当没有待办事项时显示
            Label {
                anchors.centerIn: parent
                text: "暂无待办事项\n点击上方添加新任务"
                horizontalAlignment: Text.AlignHCenter
                color: "#999"
                font.pixelSize: 16
                visible: listView.count === 0
            }
        }

        // 底部状态栏：显示统计信息和操作按钮
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "#F5F5F5"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 15

                // 状态文本：显示待办事项统计信息
                Text {
                    // 数据绑定：绑定到ViewModel的状态文本
                    text: viewModel.statusText
                    color: "#666"
                    font.pixelSize: 14
                }

                // 占位空间：将清除按钮推到右侧
                Item {
                    Layout.fillWidth: true
                }

                // 清除已完成按钮：批量删除已完成的待办事项
                Button {
                    text: "清除已完成"
                    flat: true
                    visible: viewModel.model.completedCount > 0

                    onClicked: {
                        viewModel.clearCompletedCommand()
                    }
                }
            }
        }
    }
}
