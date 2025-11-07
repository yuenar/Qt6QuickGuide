// main.qml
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

    // ViewModel 实例
    TodoViewModel {
        id: viewModel

        onErrorOccurred: function (message) {
            errorDialog.text = message
            errorDialog.open()
        }
    }

    // 错误对话框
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

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // 标题栏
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

        // 输入区域
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            color: "#F5F5F5"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 10

                TextField {
                    id: titleInput
                    Layout.fillWidth: true
                    placeholderText: "添加新待办..."
                    font.pixelSize: 16

                    Keys.onReturnPressed: addButton.clicked()
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    TextField {
                        id: descInput
                        Layout.fillWidth: true
                        placeholderText: "描述（可选）"
                        font.pixelSize: 14
                    }

                    Button {
                        id: addButton
                        text: "添加"
                        highlighted: true

                        onClicked: {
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

        // 过滤按钮
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "white"

            RowLayout {
                anchors.centerIn: parent
                spacing: 10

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

                        onClicked: {
                            viewModel.currentFilter = modelData.filter
                        }
                    }
                }
            }
        }

        // 列表视图
        ListView {
            id: listView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            // 绑定到 ViewModel 的过滤模型
            model: viewModel.filteredModel

            delegate: ItemDelegate {
                width: ListView.view.width
                height: 80

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15

                    CheckBox {
                        checked: model.completed
                        onToggled: {
                            viewModel.toggleCompletedCommand(index)
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 5

                        Text {
                            text: model.title
                            font.pixelSize: 16
                            font.strikeout: model.completed
                            color: model.completed ? "#999" : "#333"
                            Layout.fillWidth: true
                            wrapMode: Text.WordWrap
                        }

                        Text {
                            text: model.description
                            font.pixelSize: 12
                            color: "#666"
                            visible: text.length > 0
                            Layout.fillWidth: true
                            wrapMode: Text.WordWrap
                        }
                    }

                    Button {
                        text: "删除"
                        flat: true

                        onClicked: {
                            viewModel.removeTodoCommand(index)
                        }
                    }
                }
            }

            // 空状态
            Label {
                anchors.centerIn: parent
                text: "暂无待办事项\n点击上方添加新任务"
                horizontalAlignment: Text.AlignHCenter
                color: "#999"
                font.pixelSize: 16
                visible: listView.count === 0
            }
        }

        // 底部状态栏
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "#F5F5F5"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 15

                Text {
                    // 绑定到 ViewModel 的状态文本
                    text: viewModel.statusText
                    color: "#666"
                    font.pixelSize: 14
                }

                Item {
                    Layout.fillWidth: true
                }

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
