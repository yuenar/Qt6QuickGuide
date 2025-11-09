/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   MVVM架构模式示例
 * 文件名:     MVVMExample.qml
 * 模块功能:  
 *             - 演示MVVM(Model-View-ViewModel)架构模式
 *             - 展示数据绑定和视图分离
 *             - 实现用户管理的完整示例
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      MVVM架构演示应用，展示现代Qt Quick应用的架构设计
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import MVVMExample 1.0

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第18章：MVVM架构模式演示"

    // ViewModel：业务逻辑和数据管理层
    ViewModel {
        id: viewModel
    }

    // 主布局：垂直排列的界面元素
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 标题文字
        Text {
            text: "MVVM架构模式演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        // 状态栏：显示应用状态和加载指示器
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
                
                // 状态消息：绑定到ViewModel的状态
                Text {
                    text: "状态: " + viewModel.statusMessage
                    Layout.fillWidth: true
                }
                
                // 加载指示器：根据ViewModel的加载状态显示
                BusyIndicator {
                    running: viewModel.isLoading
                    implicitWidth: 20
                    implicitHeight: 20
                }
            }
        }

        // 主内容区域：左右分栏布局
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 20

            // 用户列表视图：左侧面板，显示用户列表
            UserListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width * 0.6
                
                // 数据绑定：绑定到ViewModel的用户模型
                userModel: viewModel.userModel
                // 用户选择事件：通知ViewModel选中的用户
                onUserSelected: function(index) {
                    viewModel.selectUser(index)
                }
                // 用户删除事件：通知ViewModel删除用户
                onUserRemoved: function(index) {
                    viewModel.removeUser(index)
                }
            }

            // 用户详情视图：右侧面板，显示选中用户的详细信息
            UserView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width * 0.4
                
                // ViewModel绑定：传递ViewModel实例
                viewModel: viewModel
            }
        }

        // 控制按钮：操作用户数据的功能按钮
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            
            // 加载用户按钮：触发数据加载
            Button {
                text: "加载用户"
                enabled: !viewModel.isLoading    // 加载时禁用
                onClicked: viewModel.loadUsers()
            }
            
            // 清空列表按钮：清除所有用户数据
            Button {
                text: "清空列表"
                enabled: !viewModel.isLoading && viewModel.userModel.count > 0
                onClicked: viewModel.userModel.clear()
            }
        }

        // 说明文字：介绍MVVM架构的优势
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
