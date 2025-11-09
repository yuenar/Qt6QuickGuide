/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   用户详情视图
 * 文件名:     UserView.qml
 * 模块功能:  
 *             - 显示和编辑用户详细信息
 *             - 支持添加新用户和更新现有用户
 *             - 与ViewModel进行数据绑定
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      用户详情视图组件，用于MVVM示例中的用户编辑功能
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

GroupBox {
    title: "用户详情"
    
    // ViewModel绑定：连接到业务逻辑层
    property var viewModel
    
    // 主布局：垂直排列的用户编辑界面
    ColumnLayout {
        anchors.fill: parent
        spacing: 15
        
        // 标题文字：根据当前状态显示不同标题
        Text {
            text: viewModel.currentUserName ? "编辑用户: " + viewModel.currentUserName : "添加新用户"
            font.pixelSize: 18
            font.bold: true
        }
        
        // 表单布局：用户信息输入表单
        GridLayout {
            columns: 2
            columnSpacing: 10
            rowSpacing: 10
            Layout.fillWidth: true
            
            // 姓名输入
            Text { text: "姓名:" }
            TextField {
                id: nameField
                objectName: "nameField"
                Layout.fillWidth: true
                placeholderText: "请输入姓名"
            }
            
            // 邮箱输入
            Text { text: "邮箱:" }
            TextField {
                id: emailField
                objectName: "emailField"
                Layout.fillWidth: true
                placeholderText: "请输入邮箱"
            }
        }
        
        // 操作按钮：用户数据的保存和清空功能
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 10
            
            // 主操作按钮：根据当前状态显示添加或更新
            Button {
                text: viewModel.currentUserName ? "更新用户" : "添加用户"
                enabled: nameField.text.length > 0 && emailField.text.length > 0    // 表单验证
                onClicked: {
                    if (viewModel.currentUserName) {
                        // 更新现有用户
                        viewModel.updateCurrentUser(nameField.text, emailField.text)
                    } else {
                        // 添加新用户
                        viewModel.addUser(nameField.text, emailField.text)
                        nameField.clear()
                        emailField.clear()
                    }
                }
            }
            
            // 清空按钮：重置表单内容
            Button {
                text: "清空"
                onClicked: {
                    nameField.clear()
                    emailField.clear()
                }
            }
        }
        
        // 占位空间：将说明文字推到底部
        Item { Layout.fillHeight: true }
        
        // 操作说明：介绍界面的使用方法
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