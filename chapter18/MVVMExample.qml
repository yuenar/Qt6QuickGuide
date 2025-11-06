import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Chapter18.MVVM 1.0

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第18章：MVVM架构模式演示"

    ViewModel {
        id: viewModel
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "MVVM架构模式演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        // 状态栏
        Rectangle {
            Layout.fillWidth: true
            height: 40
            color: "#f0f0f0"
            border.color: "gray"
            border.width: 1
            radius: 5
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                
                Text {
                    text: "状态: " + viewModel.statusMessage
                    Layout.fillWidth: true
                }
                
                BusyIndicator {
                    running: viewModel.isLoading
                    implicitWidth: 20
                    implicitHeight: 20
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 20

            // 用户列表视图
            UserListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width * 0.6
                
                userModel: viewModel.userModel
                onUserSelected: function(index) {
                    viewModel.selectUser(index)
                }
                onUserRemoved: function(index) {
                    viewModel.removeUser(index)
                }
            }

            // 用户详情视图
            UserView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width * 0.4
                
                viewModel: viewModel
            }
        }

        // 控制按钮
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            
            Button {
                text: "加载用户"
                enabled: !viewModel.isLoading
                onClicked: viewModel.loadUsers()
            }
            
            Button {
                text: "清空列表"
                enabled: !viewModel.isLoading && viewModel.userModel.count > 0
                onClicked: viewModel.userModel.clear()
            }
        }

        Text {
            text: "MVVM架构优势：\n" +
                  "• 视图与业务逻辑分离\n" +
                  "• 数据绑定简化UI更新\n" +
                  "• 便于单元测试\n" +
                  "• 代码可维护性高"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
       horizontalAlignment: Text.AlignHCenter
        }
    }
}