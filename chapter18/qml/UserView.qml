import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: "用户详情"
    
    property var viewModel
    
    ColumnLayout {
        anchors.fill: parent
        spacing: 15
        
        Text {
            text: viewModel.currentUserName ? "编辑用户: " + viewModel.currentUserName : "添加新用户"
            font.pixelSize: 18
            font.bold: true
        }
        
        GridLayout {
            columns: 2
            columnSpacing: 10
            rowSpacing: 10
            Layout.fillWidth: true
            
            Text { text: "姓名:" }
            TextField {
                id: nameField
                objectName: "nameField"
                Layout.fillWidth: true
                placeholderText: "请输入姓名"
            }
            
            Text { text: "邮箱:" }
            TextField {
                id: emailField
                objectName: "emailField"
                Layout.fillWidth: true
                placeholderText: "请输入邮箱"
            }
        }
        
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 10
            
            Button {
                text: viewModel.currentUserName ? "更新用户" : "添加用户"
                enabled: nameField.text.length > 0 && emailField.text.length > 0
                onClicked: {
                    if (viewModel.currentUserName) {
                        viewModel.updateCurrentUser(nameField.text, emailField.text)
                    } else {
                        viewModel.addUser(nameField.text, emailField.text)
                        nameField.clear()
                        emailField.clear()
                    }
                }
            }
            
            Button {
                text: "清空"
                onClicked: {
                    nameField.clear()
                    emailField.clear()
                }
            }
        }
        
        Item { Layout.fillHeight: true }
        
        Text {
            text: "操作说明：\n" +
                  "• 填写姓名和邮箱后点击添加\n" +
                  "• 从列表选择用户进行编辑\n" +
                  "• 所有操作都通过ViewModel处理"
            font.pixelSize: 12
            color: "gray"
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
        }
    }
}