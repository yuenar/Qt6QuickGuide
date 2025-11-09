
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   键盘事件处理示例
 * 文件名:     KeyboardExample.qml
 * 模块功能:   演示键盘事件处理和快捷键功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    id: root
    width: 800
    height: 1000
    visible: true
    title: qsTr("键盘事件处理示例")
    color: "#f5f5f5"

    // 将属性定义在Window上
    property string lastKey: "无"
    property string keyInfo: ""
    property int keyCount: 0

    // 使用一个不可见的Item作为键盘事件的主要接收者
    // Keys附加属性必须作用于Item或其子类
    Item {
        id: keyboardHandler
        // 占据整个窗口
        anchors.fill: parent
        // 确保它能接收键盘事件
        focus: true

        // 键盘事件处理
        Keys.onPressed: function (event) {
            // 确保处理逻辑中的引用（如root.lastKey）仍然指向Window
            root.keyCount++
            // 如果 event.text 为空（例如特殊键），则显示"特殊键"
            root.lastKey = event.text || "特殊键"

            // --- 1. 获取修饰键信息 ---
            var modifiers = []
            if (event.modifiers & Qt.ControlModifier)
                modifiers.push("Ctrl")
            if (event.modifiers & Qt.AltModifier)
                modifiers.push("Alt")
            if (event.modifiers & Qt.ShiftModifier)
                modifiers.push("Shift")
            if (event.modifiers & Qt.MetaModifier)
                modifiers.push("Meta") // Windows/Command Key

            var modifierText = modifiers.length > 0 ? modifiers.join(
                                                          " + ") : "无"

            // 更新修饰键信息到对应的Rectangle
            specialKeyRect.modifierInfo = "修饰键: " + modifierText

            // --- 2. 处理特殊键和全局信息 ---
            var specialKey = ""
            switch (event.key) {
            case Qt.Key_Escape:
                specialKey = "Escape"
                break
            case Qt.Key_Tab:
                specialKey = "Tab"
                break
            case Qt.Key_Return:
            case Qt.Key_Enter:
                specialKey = "Enter"
                break
            case Qt.Key_Space:
                specialKey = "Space"
                break
            case Qt.Key_Backspace:
                specialKey = "Backspace"
                break
            case Qt.Key_Delete:
                specialKey = "Delete"
                break
            case Qt.Key_F1:
                specialKey = "F1"
                break
            case Qt.Key_F2:
                specialKey = "F2"
                break
            case Qt.Key_F3:
                specialKey = "F3"
                break
            case Qt.Key_F4:
                specialKey = "F4"
                break
            case Qt.Key_F5:
                specialKey = "F5"
                break
            case Qt.Key_Control:
                specialKey = "Ctrl"
                break
            case Qt.Key_Alt:
                specialKey = "Alt"
                break
            case Qt.Key_Shift:
                specialKey = "Shift"
                break
            case Qt.Key_CapsLock:
                specialKey = "Caps Lock"
                break
                // 添加方向键，确保它们也被识别为特殊键
            case Qt.Key_Left:
                specialKey = "Left Arrow"
                break
            case Qt.Key_Right:
                specialKey = "Right Arrow"
                break
            case Qt.Key_Up:
                specialKey = "Up Arrow"
                break
            case Qt.Key_Down:
                specialKey = "Down Arrow"
                break
            default:
                // 如果不是已定义的特殊键且 event.text 为空，则保持默认
                if (!event.text) {
                    specialKey = "其他特殊键: " + event.key
                }
            }

            if (specialKey && event.text === "") {
                specialKeyRect.specialKeyInfo = "特殊键: " + specialKey
                root.keyInfo = "键码: " + event.key + " (" + specialKey + ")"
            } else {
                // 如果是可打印字符，清除特殊键信息
                specialKeyRect.specialKeyInfo = ""
                root.keyInfo = "键码: " + event.key + " 字符: '" + (event.text
                                                                || "无") + "'"
            }

            // --- 3. 方向键控制 ---
            var step = 20
            var container = movementContainer // 使用ID
            var box = movableBox // 使用ID

            switch (event.key) {
            case Qt.Key_Left:
                if (box.x > 0)
                    box.x -= step
                event.accepted = true
                break
            case Qt.Key_Right:
                if (box.x < container.width - box.width)
                    box.x += step
                event.accepted = true
                break
            case Qt.Key_Up:
                if (box.y > 0)
                    box.y -= step
                event.accepted = true
                break
            case Qt.Key_Down:
                if (box.y < container.height - box.height)
                    box.y += step
                event.accepted = true
                break
            }

            // --- 4. 文本输入模拟 ---
            if (event.key === Qt.Key_Backspace) {
                if (textInputRect.inputText.length > 0) {
                    textInputRect.inputText = textInputRect.inputText.slice(0,
                                                                            -1)
                }
                // 必须接受事件，防止 Backspace 触发其他默认行为
                event.accepted = true
            } else if (event.text && event.text.length > 0
                       && event.text !== "\r" && event.text !== "\n") {
                // 排除回车/换行等
                textInputRect.inputText += event.text
                event.accepted = true
            }

            // --- 5. 快捷键处理 ---
            if (event.modifiers & Qt.ControlModifier) {
                switch (event.key) {
                case Qt.Key_S:
                    shortcutRect.shortcutInfo = "执行保存操作 (Ctrl+S)"
                    event.accepted = true
                    break
                case Qt.Key_O:
                    shortcutRect.shortcutInfo = "执行打开操作 (Ctrl+O)"
                    event.accepted = true
                    break
                case Qt.Key_N:
                    shortcutRect.shortcutInfo = "执行新建操作 (Ctrl+N)"
                    event.accepted = true
                    break
                }
            } else if (event.key === Qt.Key_F1) {
                shortcutRect.shortcutInfo = "显示帮助信息 (F1)"
                event.accepted = true
            }

            // 如果事件被接受，它就不会继续向上传播
            if (!event.accepted) {
                console.log("Key event not handled by specific logic.")
            }

            console.log("Key event: " + event.key + ", text: " + event.text
                        + ", modifiers: " + modifierText)
        }

        // 鼠标点击确保 Item 获得焦点
        MouseArea {
            anchors.fill: parent
            // 点击时将焦点强制给 keyboardHandler
            onClicked: {
                keyboardHandler.forceActiveFocus()
            }
        }
    }

    // 将 Flickable 放在 keyboardHandler 之后，确保它能看到 keyboardHandler
    // 但 Z 序无关紧要，因为 keyboardHandler 没有视觉内容，但覆盖了区域以接收事件。
    Flickable {
        id: flickable
        anchors.fill: parent
        contentHeight: column.height + 60

        Column {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            spacing: 30

            Text {
                text: "键盘事件处理示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }

            Text {
                text: "点击窗口任意位置获得焦点，然后按键盘上的任意键"
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }

            // 全局键盘事件显示
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "1. 全局键盘事件"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    width: parent.width
                    height: 120
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    Column {
                        anchors.centerIn: parent
                        spacing: 10

                        Text {
                            text: "最后按下的键: " + root.lastKey
                            font.pixelSize: 18
                            font.bold: true
                            color: "#2196F3"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: root.keyInfo
                            font.pixelSize: 14
                            color: "#666"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "总按键次数: " + root.keyCount
                            font.pixelSize: 12
                            color: "#999"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }
            }

            // 方向键控制
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "2. 方向键控制移动"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    id: movementContainer // 添加 ID
                    width: parent.width
                    height: 200
                    color: "#e8f5e9"
                    border.color: "#4CAF50"
                    border.width: 1
                    radius: 8

                    Rectangle {
                        id: movableBox // 添加 ID
                        width: 50
                        height: 50
                        color: "#4CAF50"
                        radius: 8
                        x: parent.width / 2 - width / 2
                        y: parent.height / 2 - height / 2

                        Text {
                            text: "📦"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                        }

                        Behavior on x {
                            NumberAnimation {
                                duration: 150
                            }
                        }

                        Behavior on y {
                            NumberAnimation {
                                duration: 150
                            }
                        }
                    }

                    Text {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 10
                        text: "使用方向键 ↑↓←→ 移动方块"
                        font.pixelSize: 12
                        color: "#2E7D32"
                    }
                }
            }

            // 特殊键检测
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "3. 特殊键和组合键检测"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    id: specialKeyRect // 添加 ID
                    width: parent.width
                    height: 150
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8

                    property string modifierInfo: ""
                    property string specialKeyInfo: ""

                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 15

                        Text {
                            text: "修饰键状态:"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#333"
                        }

                        Text {
                            // 直接引用上层 Rect 的属性
                            text: specialKeyRect.modifierInfo || "无修饰键按下"
                            font.pixelSize: 12
                            color: "#666"
                            width: parent.width
                            wrapMode: Text.WordWrap
                        }

                        Text {
                            text: "特殊键:"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#333"
                        }

                        Text {
                            // 直接引用上层 Rect 的属性
                            text: specialKeyRect.specialKeyInfo
                                  || "按下 Ctrl、Alt、Shift 等特殊键试试"
                            font.pixelSize: 12
                            color: "#666"
                            width: parent.width
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            // 文本输入模拟
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "4. 简单文本输入模拟"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    id: textInputRect // 添加 ID
                    width: parent.width
                    height: 100
                    color: "#fff3e0"
                    border.color: "#FF9800"
                    border.width: 1
                    radius: 8

                    property string inputText: ""

                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 10

                        Text {
                            text: "输入的文本:"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#E65100"
                        }

                        Rectangle {
                            width: parent.width - 40
                            height: 40
                            color: "white"
                            border.color: "#FFB74D"
                            border.width: 1
                            radius: 4

                            Text {
                                // 直接引用上层 Rect 的属性
                                text: textInputRect.inputText || "开始输入..."
                                anchors.left: parent.left
                                anchors.leftMargin: 10
                                anchors.verticalCenter: parent.verticalCenter
                                font.pixelSize: 14
                                color: textInputRect.inputText ? "#333" : "#999"
                            }

                            Rectangle {
                                id: testRect
                                width: 2
                                height: 20
                                color: "#FF9800"
                                anchors.right: parent.right
                                anchors.rightMargin: 10
                                anchors.verticalCenter: parent.verticalCenter

                                SequentialAnimation {
                                    running: true
                                    loops: Animation.Infinite
                                    NumberAnimation {
                                        target: testRect
                                        property: "opacity"
                                        from: 1
                                        to: 0
                                        duration: 500
                                    }
                                    NumberAnimation {
                                        target: testRect
                                        property: "opacity"
                                        from: 0
                                        to: 1
                                        duration: 500
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // 快捷键示例
            Column {
                spacing: 15
                width: parent.width

                Text {
                    text: "5. 快捷键示例"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }

                Rectangle {
                    id: shortcutRect // 添加 ID
                    width: parent.width
                    height: 120
                    color: "#f3e5f5"
                    border.color: "#9C27B0"
                    border.width: 1
                    radius: 8

                    property string shortcutInfo: "尝试按下快捷键"

                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 10

                        Text {
                            text: "快捷键: Ctrl+S (保存), Ctrl+O (打开), Ctrl+N (新建), F1 (帮助)"
                            font.pixelSize: 12
                            color: "#7B1FA2"
                            width: parent.width
                            wrapMode: Text.WordWrap
                        }

                        Text {
                            // 直接引用上层 Rect 的属性
                            text: shortcutRect.shortcutInfo
                            font.pixelSize: 16
                            font.bold: true
                            color: "#4A148C"
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }
            }
        }
    }
}
