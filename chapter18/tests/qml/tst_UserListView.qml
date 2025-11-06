import QtQuick
import QtTest
import Chapter18.MVVM

TestCase {
    id: testCase
    name: "UserListViewTests"
    width: 400
    height: 600
    when: windowShown
    
    Component {
        id: signalSpyComponent
        SignalSpy {}
    }

    UserModel {
        id: testModel
    }

    UserListView {
        id: userListView
        width: 400
        height: 600
        userModel: testModel

        // 测试信号
        signal testUserSelected(int index)
        signal testUserRemoved(int index)

        onUserSelected: testUserSelected(index)
        onUserRemoved: testUserRemoved(index)
    }

    function init() {
        testModel.clear()
        userListView.testUserSelected.connect(function() {})
        userListView.testUserRemoved.connect(function() {})
    }

    function test_empty_state() {
        // 测试空状态显示
        var emptyText = findChild(userListView, "//Text[contains(text(), '暂无用户数据')]")
        verify(emptyText !== null, "Empty state text should be visible")
        compare(emptyText.visible, true)
    }

    function test_user_list_display() {
        // 添加测试数据
        testModel.addUser("张三", "zhangsan@example.com")
        testModel.addUser("李四", "lisi@example.com")

        // 验证列表项数量
        var listView = findChild(userListView, "ListView")
        compare(listView.count, 2)

        // 验证标题显示用户数量
        verify(userListView.title.includes("2"), "Title should show user count")

        // 验证委托内容
        var firstDelegate = findChild(listView, "//Rectangle[1]")
        verify(firstDelegate !== null, "First delegate should exist")

        var nameText = findChild(firstDelegate, "//Text[contains(text(), '张三')]")
        verify(nameText !== null, "Should display user name")
        compare(nameText.text, "张三")

        var emailText = findChild(firstDelegate, "//Text[contains(text(), 'zhangsan@example.com')]")
        verify(emailText !== null, "Should display user email")
        compare(emailText.text, "zhangsan@example.com")
    }

    function test_user_selection() {
        testModel.addUser("测试用户", "test@example.com")

        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserSelected";

        // 模拟点击选择按钮
        var selectButton = findChild(userListView, "//Button[text='选择']")
        verify(selectButton !== null, "Select button should exist")
        mouseClick(selectButton)

        compare(signalSpy.count, 1, "User selected signal should be emitted")
    }

    function test_user_removal() {
        testModel.addUser("待删除用户", "delete@example.com")

        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserRemoved";

        // 模拟点击删除按钮
        var removeButton = findChild(userListView, "//Button[text='删除']")
        verify(removeButton !== null, "Remove button should exist")
        mouseClick(removeButton)

        compare(signalSpy.count, 1, "User removed signal should be emitted")
    }

    function test_double_click_selection() {
        testModel.addUser("双击测试用户", "doubleclick@example.com")

        var signalSpy = createTemporaryObject(signalSpyComponent, testCase);
        signalSpy.target = userListView;
        signalSpy.signalName = "testUserSelected";

        // 模拟双击列表项
        var delegate = findChild(userListView, "//Rectangle[1]")
        verify(delegate !== null, "Delegate should exist")

        var mouseArea = findChild(delegate, "MouseArea")
        verify(mouseArea !== null, "MouseArea should exist")

        // 模拟双击
        mouseDoubleClickSequence(delegate)

        compare(signalSpy.count, 1, "User selected signal should be emitted on double click")
    }

    function test_hover_effect() {
        testModel.addUser("悬停测试用户", "hover@example.com")

        var delegate = findChild(userListView, "//Rectangle[1]")
        var initialColor = delegate.color

        // 模拟鼠标悬停
        mouseMove(delegate)
        wait(100) // 等待悬停效果应用

        var hoverColor = delegate.color
        verify(hoverColor !== initialColor, "Delegate color should change on hover")
    }

    // 辅助函数：在组件中查找子对象
    function findChild(parent, objectName) {
        if (!parent) return null
        
        // 简单的查找逻辑，实际项目中可以使用更复杂的选择器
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
