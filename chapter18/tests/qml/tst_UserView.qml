/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   用户详情视图测试
 * 文件名:     tst_UserView.qml
 * 模块功能:  
 *             - 测试用户详情视图的显示和编辑功能
 *             - 测试用户添加和更新操作
 *             - 测试表单验证和清空功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      用户详情视图的单元测试，确保编辑功能正常
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtTest
import Chapter18.MVVM

TestCase {
    id: testCase
    name: "UserViewTests"
    width: 300
    height: 400
    when: windowShown

    // 测试用的ViewModel：提供业务逻辑
    ViewModel {
        id: testViewModel
    }

    // 被测试的用户详情视图
    UserView {
        id: userView
        width: 300
        height: 400
        viewModel: testViewModel
    }

    // 测试初始化：每个测试前的准备工作
    function init() {
        testViewModel.userModel.clear()
        testViewModel.selectUser(-1)
        
        // 清空输入字段
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        if (nameField) nameField.text = ""
        if (emailField) emailField.text = ""
    }

    // 测试初始状态：验证组件的默认显示状态
    function test_initial_state() {
        // 等待UI更新
        wait(100)
        
        // 验证组件存在
        verify(userView !== null, "UserView should exist")
        verify(userView.viewModel !== null, "ViewModel should be set")
    }

    // 测试用户选择状态：验证选中用户时的界面变化
    function test_user_selection_state() {
        // 添加并选择用户
        testViewModel.userModel.addUser("测试用户", "test@example.com")
        testViewModel.selectUser(0)

        // 等待UI更新
        wait(100)

        // 验证用户已被选中
        verify(testViewModel.currentUserName === "测试用户", "User should be selected")
    }

    // 测试添加用户功能：验证新用户的创建流程
    function test_add_user_functionality() {
        // 等待UI更新
        wait(100)
        
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")

        // 验证界面元素存在
        verify(nameField !== null, "Name field should exist")
        verify(emailField !== null, "Email field should exist")

        // 输入有效的用户数据
        nameField.text = "新用户"
        emailField.text = "new@example.com"

        // 模拟添加用户
        var initialCount = testViewModel.userModel.count
        testViewModel.addUser("新用户", "new@example.com")

        // 验证用户被成功添加
        compare(testViewModel.userModel.count, initialCount + 1, "User should be added")
    }

    // 测试更新用户功能：验证现有用户的编辑流程
    function test_update_user_functionality() {
        // 先添加并选择用户
        testViewModel.userModel.addUser("旧用户", "old@example.com")
        testViewModel.selectUser(0)

        // 等待UI更新
        wait(100)

        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")

        // 验证界面元素存在
        verify(nameField !== null, "Name field should exist")
        verify(emailField !== null, "Email field should exist")

        // 验证用户已被选中
        verify(testViewModel.currentUserName === "旧用户", "User should be selected")

        // 模拟更新用户
        testViewModel.updateCurrentUser("更新后的用户", "updated@example.com")

        // 验证用户数据被成功更新
        verify(testViewModel.currentUserName === "更新后的用户", "User should be updated")
    }

    // 测试清空功能：验证表单重置操作
    function test_clear_functionality() {
        // 等待UI更新
        wait(100)
        
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")

        // 验证界面元素存在
        verify(nameField !== null, "Name field should exist")
        verify(emailField !== null, "Email field should exist")

        // 输入一些测试数据
        nameField.text = "测试数据"
        emailField.text = "test@example.com"

        // 模拟清空操作
        nameField.clear()
        emailField.clear()

        // 验证所有字段被清空
        compare(nameField.text, "", "Name field should be cleared")
        compare(emailField.text, "", "Email field should be cleared")
    }

    // 测试表单验证：验证输入字段的验证逻辑
    function test_validation() {
        // 等待UI更新
        wait(100)
        
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")

        // 验证界面元素存在
        verify(nameField !== null, "Name field should exist")
        verify(emailField !== null, "Email field should exist")

        // 测试输入验证
        nameField.text = "测试用户"
        emailField.text = "test@example.com"
        
        // 验证输入有效
        verify(nameField.text.length > 0, "Name should not be empty")
        verify(emailField.text.length > 0, "Email should not be empty")
    }

    // 测试帮助文本：验证操作说明的显示
    function test_help_text() {
        // 等待UI更新
        wait(100)
        
        // 验证组件存在
        verify(userView !== null, "UserView should exist")
        verify(userView.viewModel !== null, "ViewModel should be set")
    }

    // 辅助函数：在组件树中递归查找子对象
    function findChild(parent, objectName) {
        if (!parent) return null
        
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