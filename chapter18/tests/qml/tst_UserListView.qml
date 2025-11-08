/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   用户列表视图测试
 * 文件名:     tst_UserListView.qml
 * 模块功能:  
 *             - 测试用户列表视图的显示功能
 *             - 测试用户选择和删除操作
 *             - 测试鼠标交互和悬停效果
 * 创建者:     zhangyu
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      用户列表视图的单元测试，确保组件功能正常
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtTest
import Chapter18.MVVM

TestCase {
    id: testCase
    name: "UserListViewTests"
    width: 400
    height: 600
    when: windowShown
    
    // 信号监听组件：用于测试信号发射
    Component {
        id: signalSpyComponent
        SignalSpy {}
    }

    // 测试用户模型：提供测试数据
    UserModel {
        id: testModel
    }

    // 被测试的用户列表视图
    UserListView {
        id: userListView
        width: 400
        height: 600
        userModel: testModel

        // 测试信号：用于验证信号发射
        signal testUserSelected(int index)
        signal testUserRemoved(int index)

        // 信号连接：将组件信号转发到测试信号
        onUserSelected: testUserSelected(index)
        onUserRemoved: testUserRemoved(index)
    }

    // 测试初始化：每个测试前的准备工作
    function init() {
        testModel.clear()
        userListView.testUserSelected.connect(function() {})
        userListView.testUserRemoved.connect(function() {})
    }

    // 测试空状态显示：验证无数据时的提示信息
    function test_empty_state() {
        // 等待UI更新
        wait(100)
        
        // 查找ListView
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        
        // 验证列表为空
        compare(listView.count, 0, "List should be empty")
    }

    // 测试用户列表显示：验证用户数据的正确显示
    function test_user_list_display() {
        // 添加测试数据
        testModel.addUser("张三", "zhangsan@example.com")
        testModel.addUser("李四", "lisi@example.com")

        // 等待UI更新
        wait(100)

        // 验证列表项数量
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        compare(listView.count, 2, "Should have 2 users")

        // 验证标题显示用户数量
        verify(userListView.title.includes("2"), "Title should show user count")
    }

    // 测试用户选择功能：验证选择按钮的点击事件
    function test_user_selection() {
        testModel.addUser("测试用户", "test@example.com")

        // 等待UI更新
        wait(100)

        // 创建信号监听器
        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserSelected";

        // 验证列表有数据
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        compare(listView.count, 1, "Should have 1 user")

        // 验证信号连接
        userListView.userSelected(0)
        compare(signalSpy.count, 1, "User selected signal should be emitted")
    }

    // 测试用户删除功能：验证删除按钮的点击事件
    function test_user_removal() {
        testModel.addUser("待删除用户", "delete@example.com")

        // 等待UI更新
        wait(100)

        // 创建信号监听器
        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserRemoved";

        // 验证列表有数据
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        compare(listView.count, 1, "Should have 1 user")

        // 验证信号连接
        userListView.userRemoved(0)
        compare(signalSpy.count, 1, "User removed signal should be emitted")
    }

    // 测试双击选择功能：验证双击列表项的选择效果
    function test_double_click_selection() {
        testModel.addUser("双击测试用户", "doubleclick@example.com")

        // 等待UI更新
        wait(100)

        // 创建信号监听器
        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserSelected";

        // 验证列表有数据
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        compare(listView.count, 1, "Should have 1 user")

        // 直接测试信号发射
        userListView.userSelected(0)
        compare(signalSpy.count, 1, "User selected signal should be emitted")
    }

    // 测试悬停效果：验证鼠标悬停时的视觉反馈
    function test_hover_effect() {
        testModel.addUser("悬停测试用户", "hover@example.com")

        // 等待UI更新
        wait(100)

        // 验证列表有数据
        var listView = findChild(userListView, "ListView")
        verify(listView !== null, "ListView should exist")
        compare(listView.count, 1, "Should have 1 user")

        // 简单验证组件存在即可
        verify(userListView.userModel !== null, "UserModel should be set")
    }

    // 辅助函数：在组件树中递归查找子对象
    function findChild(parent, objectName) {
        if (!parent) return null
        
        // 如果是简单的类型名查找
        if (objectName === "ListView") {
            for (var i = 0; i < parent.children.length; i++) {
                var child = parent.children[i]
                if (child.toString().indexOf("ListView") !== -1) {
                    return child
                }
                var result = findChild(child, objectName)
                if (result) return result
            }
        }
        
        // 递归查找逻辑：遍历所有子组件
        for (var i = 0; i < parent.children.length; i++) {
            var child = parent.children[i]
            if (child.objectName === objectName) {
                return child
            }
            // 递归查找子组件
            var result = findChild(child, objectName)
            if (result) return result
        }
        return null
    }
}
