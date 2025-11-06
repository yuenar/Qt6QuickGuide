import QtQuick
import QtTest
import Chapter18.MVVM

TestCase {
    id: testCase
    name: "UserViewTests"
    width: 300
    height: 400
    when: windowShown

    ViewModel {
        id: testViewModel
    }

    UserView {
        id: userView
        width: 300
        height: 400
        viewModel: testViewModel
    }

    function init() {
        testViewModel.userModel.clear()
        testViewModel.selectUser(-1)
        
        // 清空输入字段
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        if (nameField) nameField.text = ""
        if (emailField) emailField.text = ""
    }

    function test_initial_state() {
        // 验证初始标题
        var titleText = findChild(userView, "//Text[contains(text(), '添加新用户')]")
        verify(titleText !== null, "Should show 'Add new user' title initially")
    }

    function test_user_selection_state() {
        // 添加并选择用户
        testViewModel.userModel.addUser("测试用户", "test@example.com")
        testViewModel.selectUser(0)

        // 验证标题更新
        var titleText = findChild(userView, "//Text[contains(text(), '编辑用户')]")
        verify(titleText !== null, "Should show 'Edit user' title when user selected")
        verify(titleText.text.includes("测试用户"), "Title should include selected user name")
    }

    function test_add_user_functionality() {
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        var addButton = findChild(userView, "//Button[contains(text(), '添加用户')]")

        verify(nameField !== null, "Name field should exist")
        verify(emailField !== null, "Email field should exist")
        verify(addButton !== null, "Add button should exist")

        // 初始状态下添加按钮应该禁用
        verify(!addButton.enabled, "Add button should be disabled initially")

        // 输入有效数据
        nameField.text = "新用户"
        emailField.text = "new@example.com"

        // 验证按钮状态
        verify(addButton.enabled, "Add button should be enabled with valid data")

        // 模拟点击添加按钮
        var initialCount = testViewModel.userModel.count
        mouseClick(addButton)

        // 验证用户被添加
        compare(testViewModel.userModel.count, initialCount + 1)
        
        // 验证输入字段被清空
        compare(nameField.text, "")
        compare(emailField.text, "")
    }

    function test_update_user_functionality() {
        // 先添加并选择用户
        testViewModel.userModel.addUser("旧用户", "old@example.com")
        testViewModel.selectUser(0)

        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        var updateButton = findChild(userView, "//Button[contains(text(), '更新用户')]")

        verify(updateButton !== null, "Update button should exist when user selected")

        // 修改数据
        nameField.text = "更新后的用户"
        emailField.text = "updated@example.com"

        // 点击更新按钮
        mouseClick(updateButton)

        // 验证用户数据更新
        var updatedName = testViewModel.userModel.data(testViewModel.userModel.index(0), UserModel.NameRole)
        compare(updatedName, "更新后的用户")
    }

    function test_clear_functionality() {
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        var clearButton = findChild(userView, "//Button[text='清空']")

        verify(clearButton !== null, "Clear button should exist")

        // 输入一些数据
        nameField.text = "测试数据"
        emailField.text = "test@example.com"

        // 点击清空按钮
        mouseClick(clearButton)

        // 验证字段被清空
        compare(nameField.text, "")
        compare(emailField.text, "")
    }

    function test_validation() {
        var nameField = findChild(userView, "nameField")
        var emailField = findChild(userView, "emailField")
        var addButton = findChild(userView, "//Button[contains(text(), '添加用户')]")

        // 测试空名称
        nameField.text = ""
        emailField.text = "test@example.com"
        verify(!addButton.enabled, "Button should be disabled with empty name")

        // 测试空邮箱
        nameField.text = "测试用户"
        emailField.text = ""
        verify(!addButton.enabled, "Button should be disabled with empty email")

        // 测试有效数据
        nameField.text = "测试用户"
        emailField.text = "test@example.com"
        verify(addButton.enabled, "Button should be enabled with valid data")
    }

    function test_help_text() {
        var helpText = findChild(userView, "//Text[contains(text(), '操作说明')]")
        verify(helpText !== null, "Help text should be visible")
        verify(helpText.text.length > 0, "Help text should contain instructions")
    }

    // 辅助函数：在组件中查找子对象
    function findChild(parent, objectName) {
        if (!parent) return null
        
        // 简单的查找逻辑
        for (var i = 0; i < parent.children.length; i++) {
            var child = parent.children[i]
            if (child.objectName === objectName) {
                return child
            }
            var result = findChild(child, objectName)
            if (result) return result
        }
        return null
    }
}