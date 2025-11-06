/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   键盘事件处理示例
 * 文件名:     KeyboardExample.qml
 * 模块功能:   演示键盘事件处理和快捷键功能
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    id: rootWindow
    
    // 窗口属性
    width: 800
    height: 700
    visible: true
    title: qsTr("键盘事件处理示例")
    color: "#f5f5f5"
    
    // 键盘状态属性
    property string lastKey: "无"
    property string keyInfo: ""
    property int keyCount: 0
    
    // 主容器Item，用于处理键盘事件
    Item {
        id: mainContainer
        
        anchors.fill: parent
        focus: true
        
        Flickable {
            anchors.fill: parent
            contentHeight: mainColumn.height + 60

            Column {
                id: mainColumn
                
                anchors {
                    left: parent.left
                    right: parent.right
                    margins: 30
                }
                spacing: 30

                // 标题
                Text {
                    text: "键盘事件处理示例"
                    
                    font {
                        pixelSize: 28
                        bold: true
                    }
                    color: "#333"
                }

                // 说明文字
                Text {
                    text: "点击窗口获得焦点，然后按键盘上的任意键"
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#666"
                    
                    font {
                        pixelSize: 16
                    }
                }

                // 全局键盘事件显示
                GlobalKeyboardSection {
                    width: parent.width
                }

                // 方向键控制
                ArrowKeyControlSection {
                    width: parent.width
                }

                // 特殊键检测
                SpecialKeySection {
                    width: parent.width
                }

                // 文本输入模拟
                TextInputSection {
                    width: parent.width
                }

                // 快捷键示例
                ShortcutSection {
                    width: parent.width
                }
            }

            // 键盘事件处理
            Keys.onPressed: function(event) {
                handleKeyPress(event)
            }

            // 鼠标点击获得焦点
            MouseArea {
                anchors.fill: parent
                z: -1
                
                onClicked: {
                    mainContainer.forceActiveFocus()
                }
    }
    
    // 键盘事件处理函数
    function handleKeyPress(event) {
        rootWindow.keyCount++
        rootWindow.lastKey = event.text || "特殊键"

        // 获取修饰键信息
        var modifiers = []
        if (event.modifiers & Qt.ControlModifier) modifiers.push("Ctrl")
        if (event.modifiers & Qt.AltModifier) modifiers.push("Alt")
        if (event.modifiers & Qt.ShiftModifier) modifiers.push("Shift")
        if (event.modifiers & Qt.MetaModifier) modifiers.push("Meta")

        var modifierText = modifiers.length > 0 ? modifiers.join(" + ") : "无"

        // 处理特殊键
        var specialKey = getSpecialKeyName(event.key)
        
        if (specialKey) {
            rootWindow.keyInfo = "键码: " + event.key + " (特殊键)"
        } else {
            rootWindow.keyInfo = "键码: " + event.key + " 字符: '" + event.text + "'"
        }

        console.log("按键事件: " + event.key + ", 文本: " + event.text + ", 修饰键: " + modifierText)
    }
    
    // 获取特殊键名称
    function getSpecialKeyName(key) {
        switch (key) {
        case Qt.Key_Escape: return "Escape"
        case Qt.Key_Tab: return "Tab"
        case Qt.Key_Return:
        case Qt.Key_Enter: return "Enter"
        case Qt.Key_Space: return "Space"
        case Qt.Key_Backspace: return "Backspace"
        case Qt.Key_Delete: return "Delete"
        case Qt.Key_F1: return "F1"
        case Qt.Key_F2: return "F2"
        case Qt.Key_F3: return "F3"
        case Qt.Key_F4: return "F4"
        case Qt.Key_F5: return "F5"
        case Qt.Key_Control: return "Ctrl"
        case Qt.Key_Alt: return "Alt"
        case Qt.Key_Shift: return "Shift"
        case Qt.Key_CapsLock: return "Caps Lock"
        default: return ""
        }
    }
    
    // 全局键盘事件组件
    component GlobalKeyboardSection: Column {
        spacing: 15

        Text {
            text: "1. 全局键盘事件"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        Rectangle {
            width: parent.width
            height: 120
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }

            Column {
                anchors.centerIn: parent
                spacing: 10

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "最后按下的键: " + rootWindow.lastKey
                    color: "#2196F3"
                    
                    font {
                        pixelSize: 18
                        bold: true
                            }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: rootWindow.keyInfo
                    color: "#666"
                    
                    font {
                        pixelSize: 14
                    }
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "总按键次数: " + rootWindow.keyCount
                    color: "#999"
                    
                    font {
                        pixelSize: 12
                    }
                }
            }
        }
    }
    
    // 方向键控制组件
    component ArrowKeyControlSection: Column {
        spacing: 15

        Text {
            text: "2. 方向键控制移动"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        Rectangle {
            width: parent.width
            height: 200
            color: "#e8f5e9"
            radius: 8
            
            border {
                color: "#4CAF50"
                width: 1
            }

            Rectangle {
                id: movableBox
                
                // 尺寸和位置
                width: 50
                height: 50
                x: parent.width / 2 - width / 2
                y: parent.height / 2 - height / 2
                
                // 外观
                color: "#4CAF50"
                radius: 8

                Text {
                    anchors.centerIn: parent
                    text: "📦"
                    
                    font {
                        pixelSize: 24
                    }
                }

                // 移动动画
                Behavior on x {
                    NumberAnimation { duration: 150 }
                }

                Behavior on y {
                    NumberAnimation { duration: 150 }
                }
            }

            Text {
                anchors {
                    bottom: parent.bottom
                    horizontalCenter: parent.horizontalCenter
                    bottomMargin: 10
                }
                text: "使用方向键 ↑↓←→ 移动方块"
                color: "#2E7D32"
                
                font {
                    pixelSize: 12
                }
            }
        }
    }
    
    // 特殊键检测组件
    component SpecialKeySection: Column {
        spacing: 15
        
        property string modifierInfo: ""
        property string specialKeyInfo: ""

        Text {
            text: "3. 特殊键和组合键检测"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        Rectangle {
            width: parent.width
            height: 150
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }

            Column {
                anchors {
                    fill: parent
                    margins: 20
                }
                spacing: 15

                Text {
                    text: "修饰键状态:"
                    color: "#333"
                    
                    font {
                        pixelSize: 14
                        bold: true
                    }
                }

                Text {
                    text: parent.parent.parent.modifierInfo || "无修饰键按下"
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#666"
                    
                    font {
                        pixelSize: 12
                    }
                }

                Text {
                    text: "特殊键:"
                    color: "#333"
                    
                    font {
                        pixelSize: 14
                        bold: true
                    }
                }

                Text {
                    text: parent.parent.parent.specialKeyInfo || "按下 Ctrl、Alt、Shift 等特殊键试试"
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#666"
                    
                    font {
                        pixelSize: 12
                    }
                }
            }
        }
    }
    
    // 文本输入组件
    component TextInputSection: Column {
        spacing: 15
        
        property string inputText: ""

        Text {
            text: "4. 简单文本输入模拟"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        Rectangle {
            width: parent.width
            height: 100
            color: "#fff3e0"
            radius: 8
            
            border {
                color: "#FF9800"
                width: 1
            }

            Column {
                anchors {
                    fill: parent
                    margins: 20
                }
                spacing: 10

                Text {
                    text: "输入的文本:"
                    color: "#E65100"
                    
                    font {
                        pixelSize: 14
                        bold: true
                    }
                }

                Rectangle {
                    width: parent.width - 40
                    height: 40
                    color: "white"
                    radius: 4
                    
                    border {
                        color: "#FFB74D"
                        width: 1
                    }

                    Text {
                        anchors {
                            left: parent.left
                            leftMargin: 10
                            verticalCenter: parent.verticalCenter
                        }
                        text: parent.parent.parent.parent.inputText || "开始输入..."
                        color: parent.parent.parent.parent.inputText ? "#333" : "#999"
                        
                        font {
                            pixelSize: 14
                        }
                    }

                    Rectangle {
                        id: cursor
                        
                        // 尺寸和位置
                        width: 2
                        height: 20
                        
                        anchors {
                            right: parent.right
                            rightMargin: 10
                            verticalCenter: parent.verticalCenter
                        }
                        
                        // 外观
                        color: "#FF9800"

                        SequentialAnimation {
                            running: true
                            loops: Animation.Infinite
                            
                            NumberAnimation {
                                target: cursor
                                property: "opacity"
                                from: 1
                                to: 0
                                duration: 500
                            }
                            
                            NumberAnimation {
                                target: cursor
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
    
    // 快捷键组件
    component ShortcutSection: Column {
        spacing: 15
        
        property string shortcutInfo: "尝试按下快捷键"

        Text {
            text: "5. 快捷键示例"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }

        Rectangle {
            width: parent.width
            height: 120
            color: "#f3e5f5"
            radius: 8
            
            border {
                color: "#9C27B0"
                width: 1
            }

            Column {
                anchors {
                    fill: parent
                    margins: 20
                }
                spacing: 10

                Text {
                    text: "快捷键: Ctrl+S (保存), Ctrl+O (打开), Ctrl+N (新建), F1 (帮助)"
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#7B1FA2"
                    
                    font {
                        pixelSize: 12
                    }
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: parent.parent.parent.shortcutInfo
                    color: "#4A148C"
                    
                    font {
                        pixelSize: 16
                        bold: true
                    }
                }
            }
        }
    }
}
    }
}
