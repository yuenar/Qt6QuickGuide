/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   MVVM架构主界面
 * 文件名:     main.qml
 * 模块功能:  
 *             - MVVM架构模式的主界面实现
 *             - 集成用户列表和详情视图
 *             - 演示数据绑定和异步操作
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      MVVM架构演示的主入口界面
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Chapter18.MVVM

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第18章：MVVM架构模式演示 - Qt6"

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
            text: "MVVM架构模式演示 - Qt6.8.3"
            font.pixelSize: 28
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        // 状态栏：显示应用状态和加载指示器
        Rectangle {
            Layout.fillWidth: true
            height: 50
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
                    font.pixelSize: 14
                }
                
                // 加载指示器：显示加载和异步处理状态
                BusyIndicator {
                    running: viewModel.isLoading || viewModel.asyncService.isProcessing
                    implicitWidth: 30
                    implicitHeight: 30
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
            spacing: 15
            
            // 加载用户按钮：触发示例数据加载
            Button {
                text: "加载示例用户"
                enabled: !viewModel.isLoading
                onClicked: viewModel.loadUsers()
            }
            
            // 清空列表按钮：清除所有用户数据
            Button {
                text: "清空列表"
                enabled: !viewModel.isLoading && viewModel.userModel.count > 0
                onClicked: viewModel.userModel.clear()
            }
            
            // 异步操作测试按钮：演示异步编程
            Button {
                text: "测试异步操作"
                enabled: !viewModel.asyncService.isProcessing
                onClicked: viewModel.testAsyncOperation()
            }
        }

        // 说明文字：介绍MVVM架构的优势
        Text {
            text: "MVVM架构优势：\n" +
                  "• 视图与业务逻辑分离\n" +
                  "• 数据绑定简化UI更新\n" +
                  "• 便于单元测试\n" +
                  "• 代码可维护性高\n" +
                  "• 支持异步编程模式"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}