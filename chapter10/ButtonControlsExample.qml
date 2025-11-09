/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Qt Quick Controls按钮控件综合示例
 * 文件名:     ButtonControlsExample.qml
 * 模块功能:  
 * 			- 演示各种按钮控件的用法
 * 			- 展示选择控件(CheckBox、RadioButton、Switch)
 * 			- 演示特殊按钮(DelayButton、MenuButton)
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      全面展示Qt Quick Controls按钮控件
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 900
    height: 700
    visible: true
    title: qsTr("Qt Quick Controls 按钮控件示例")
    
    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            padding: 20
            spacing: 20
            
            // 标题文本
            Text {
                text: "Qt Quick Controls 按钮控件示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
            }
            
            // 主要内容区域 - 三列布局
            Row {
                width: parent.width - 40
                spacing: 20
                
                // 左侧：基本按钮控件
                Column {
                    width: 280
                    spacing: 15
                    
                    Text {
                        text: "基本按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    // Button控件组 - 标准按钮的各种状态
                    GroupBox {
                        title: "Button 按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 默认按钮 - 最基本的按钮样式
                            Button {
                                text: "默认按钮"
                                onClicked: {
                                    console.log("默认按钮被点击")
                                }
                            }
                            
                            // 禁用按钮 - 不可交互状态
                            Button {
                                text: "禁用按钮"
                                enabled: false
                            }
                            
                            // 高亮按钮 - 强调重要操作
                            Button {
                                text: "高亮按钮"
                                highlighted: true
                                onClicked: {
                                    console.log("高亮按钮被点击")
                                }
                            }
                            
                            // 扁平按钮 - 无背景样式
                            Button {
                                text: "扁平按钮"
                                flat: true
                                onClicked: {
                                    console.log("扁平按钮被点击")
                                }
                            }
                        }
                    }
                    
                    // RoundButton控件组 - 圆形按钮，适合图标操作
                    GroupBox {
                        title: "RoundButton 圆形按钮"
                        width: parent.width
                        
                        Row {
                            spacing: 10
                            
                            // 添加按钮
                            RoundButton {
                                text: "+"
                                onClicked: {
                                    console.log("添加按钮被点击")
                                }
                            }
                            
                            // 删除按钮
                            RoundButton {
                                text: "-"
                                onClicked: {
                                    console.log("删除按钮被点击")
                                }
                            }
                            
                            // 关闭按钮
                            RoundButton {
                                text: "×"
                                onClicked: {
                                    console.log("关闭按钮被点击")
                                }
                            }
                            
                            // 帮助按钮 - 高亮显示
                            RoundButton {
                                text: "?"
                                highlighted: true
                                onClicked: {
                                    console.log("帮助按钮被点击")
                                }
                            }
                        }
                    }
                    
                    // ToolButton控件组 - 工具栏按钮，通常用于工具栏
                    GroupBox {
                        title: "ToolButton 工具按钮"
                        width: parent.width
                        
                        Row {
                            spacing: 5
                            
                            // 文件工具按钮
                            ToolButton {
                                text: "文件"
                                onClicked: {
                                    console.log("文件工具按钮被点击")
                                }
                            }
                            
                            // 编辑工具按钮
                            ToolButton {
                                text: "编辑"
                                onClicked: {
                                    console.log("编辑工具按钮被点击")
                                }
                            }
                            
                            // 视图工具按钮
                            ToolButton {
                                text: "视图"
                                onClicked: {
                                    console.log("视图工具按钮被点击")
                                }
                            }
                            
                            // 帮助工具按钮
                            ToolButton {
                                text: "帮助"
                                onClicked: {
                                    console.log("帮助工具按钮被点击")
                                }
                            }
                        }
                    }
                }
                
                // 中间：选择控件
                Column {
                    width: 300
                    spacing: 15
                    
                    Text {
                        text: "选择按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    // CheckBox控件组 - 复选框，支持多选
                    GroupBox {
                        title: "CheckBox 复选框"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 默认选中的复选框
                            CheckBox {
                                text: "选项 1"
                                checked: true
                                onToggled: {
                                    console.log("选项 1: " + checked)
                                }
                            }
                            
                            // 未选中的复选框
                            CheckBox {
                                text: "选项 2"
                                onToggled: {
                                    console.log("选项 2: " + checked)
                                }
                            }
                            
                            // 禁用状态的复选框
                            CheckBox {
                                text: "选项 3 (禁用)"
                                enabled: false
                            }
                            
                            // 三态复选框 - 支持选中、未选中、部分选中三种状态
                            CheckBox {
                                text: "三态复选框"
                                tristate: true
                                checkState: Qt.PartiallyChecked
                                onToggled: {
                                    console.log("三态复选框状态: " + checkState)
                                }
                            }
                        }
                    }
                    
                    // RadioButton控件组 - 单选按钮，只能选择一个
                    GroupBox {
                        title: "RadioButton 单选按钮"
                        width: parent.width
                        
                        // 按钮组 - 管理单选按钮的互斥选择
                        ButtonGroup {
                            id: radioGroup
                        }
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 默认选中的单选按钮
                            RadioButton {
                                text: "选项 A"
                                checked: true
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 A")
                                }
                            }
                            
                            // 未选中的单选按钮
                            RadioButton {
                                text: "选项 B"
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 B")
                                }
                            }
                            
                            // 另一个选项
                            RadioButton {
                                text: "选项 C"
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 C")
                                }
                            }
                            
                            // 禁用状态的单选按钮
                            RadioButton {
                                text: "选项 D (禁用)"
                                enabled: false
                                ButtonGroup.group: radioGroup
                            }
                        }
                    }
                    
                    // Switch控件组 - 开关控件，类似移动设备的开关
                    GroupBox {
                        title: "Switch 开关"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // WiFi开关 - 默认关闭
                            Row {
                                spacing: 10
                                
                                Switch {
                                    id: switch1
                                    onToggled: {
                                        console.log("开关 1: " + checked)
                                    }
                                }
                                
                                Text {
                                    text: "WiFi " + (switch1.checked ? "开启" : "关闭")
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            
                            // 蓝牙开关 - 默认开启
                            Row {
                                spacing: 10
                                
                                Switch {
                                    id: switch2
                                    checked: true
                                    onToggled: {
                                        console.log("开关 2: " + checked)
                                    }
                                }
                                
                                Text {
                                    text: "蓝牙 " + (switch2.checked ? "开启" : "关闭")
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                            
                            // GPS开关 - 禁用状态
                            Row {
                                spacing: 10
                                
                                Switch {
                                    id: switch3
                                    enabled: false
                                }
                                
                                Text {
                                    text: "GPS (禁用)"
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: "#999"
                                }
                            }
                        }
                    }
                }
                
                // 右侧：特殊按钮控件
                Column {
                    width: 280
                    spacing: 15
                    
                    Text {
                        text: "特殊按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    // DelayButton控件组 - 延迟按钮，防止误操作
                    GroupBox {
                        title: "DelayButton 延迟按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 延迟按钮 - 需要长按指定时间才能激活
                            DelayButton {
                                text: "长按删除"
                                delay: 2000  // 延迟2秒
                                onActivated: {
                                    console.log("延迟按钮被激活")
                                }
                            }
                            
                            // 说明文本
                            Text {
                                text: "需要长按 2 秒才能激活"
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                    }
                    
                    // MenuButton控件组 - 带菜单的按钮
                    GroupBox {
                        title: "MenuButton 菜单按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 菜单按钮 - 点击显示上下文菜单
                            Button {
                                id: menuButton
                                text: "显示菜单"
                                onClicked: contextMenu.open()
                                
                                // 上下文菜单定义
                                Menu {
                                    id: contextMenu
                                    
                                    MenuItem {
                                        text: "新建"
                                        onTriggered: console.log("新建被点击")
                                    }
                                    MenuItem {
                                        text: "打开"
                                        onTriggered: console.log("打开被点击")
                                    }
                                    MenuItem {
                                        text: "保存"
                                        onTriggered: console.log("保存被点击")
                                    }
                                    MenuSeparator {}  // 菜单分隔符
                                    MenuItem {
                                        text: "退出"
                                        onTriggered: console.log("退出被点击")
                                    }
                                }
                            }
                        }
                    }
                    
                    // 按钮状态示例 - 演示按钮的动态状态变化
                    GroupBox {
                        title: "按钮状态示例"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            // 点击计数器
                            property int clickCount: 0
                            
                            // 计数按钮 - 显示点击次数
                            Button {
                                id: counterButton
                                text: "点击计数: " + parent.clickCount
                                onClicked: {
                                    parent.clickCount++
                                    console.log("按钮被点击 " + parent.clickCount + " 次")
                                }
                            }
                            
                            // 重置按钮 - 清零计数器
                            Button {
                                text: "重置计数"
                                onClicked: {
                                    parent.clickCount = 0
                                }
                            }
                            
                            // 切换按钮状态 - 启用/禁用计数按钮
                            Button {
                                text: counterButton.enabled ? "禁用计数按钮" : "启用计数按钮"
                                onClicked: {
                                    counterButton.enabled = !counterButton.enabled
                                }
                            }
                        }
                    }
                    
                    // 按钮组合示例 - 常见的对话框按钮布局
                    GroupBox {
                        title: "按钮组合示例"
                        width: parent.width
                        
                        Row {
                            spacing: 5
                            
                            // 确定按钮 - 主要操作，高亮显示
                            Button {
                                text: "确定"
                                highlighted: true
                                onClicked: {
                                    console.log("确定按钮被点击")
                                }
                            }
                            
                            // 取消按钮 - 次要操作
                            Button {
                                text: "取消"
                                onClicked: {
                                    console.log("取消按钮被点击")
                                }
                            }
                            
                            // 应用按钮 - 扁平样式
                            Button {
                                text: "应用"
                                flat: true
                                onClicked: {
                                    console.log("应用按钮被点击")
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}