import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 900
    height: 700
    visible: true
    title: qsTr("Qt Quick Controls 按钮控件示例")
    
    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            padding: 20
            spacing: 20
            
            Text {
                text: "Qt Quick Controls 按钮控件示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
            }
            
            Row {
                width: parent.width - 40
                spacing: 20
                
                // 左侧：基本按钮
                Column {
                    width: 280
                    spacing: 15
                    
                    Text {
                        text: "基本按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    GroupBox {
                        title: "Button 按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            Button {
                                text: "默认按钮"
                                onClicked: {
                                    console.log("默认按钮被点击")
                                }
                            }
                            
                            Button {
                                text: "禁用按钮"
                                enabled: false
                            }
                            
                            Button {
                                text: "高亮按钮"
                                highlighted: true
                                onClicked: {
                                    console.log("高亮按钮被点击")
                                }
                            }
                            
                            Button {
                                text: "扁平按钮"
                                flat: true
                                onClicked: {
                                    console.log("扁平按钮被点击")
                                }
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "RoundButton 圆形按钮"
                        width: parent.width
                        
                        Row {
                            spacing: 10
                            
                            RoundButton {
                                text: "+"
                                onClicked: {
                                    console.log("添加按钮被点击")
                                }
                            }
                            
                            RoundButton {
                                text: "-"
                                onClicked: {
                                    console.log("删除按钮被点击")
                                }
                            }
                            
                            RoundButton {
                                text: "×"
                                onClicked: {
                                    console.log("关闭按钮被点击")
                                }
                            }
                            
                            RoundButton {
                                text: "?"
                                highlighted: true
                                onClicked: {
                                    console.log("帮助按钮被点击")
                                }
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "ToolButton 工具按钮"
                        width: parent.width
                        
                        Row {
                            spacing: 5
                            
                            ToolButton {
                                text: "文件"
                                onClicked: {
                                    console.log("文件工具按钮被点击")
                                }
                            }
                            
                            ToolButton {
                                text: "编辑"
                                onClicked: {
                                    console.log("编辑工具按钮被点击")
                                }
                            }
                            
                            ToolButton {
                                text: "视图"
                                onClicked: {
                                    console.log("视图工具按钮被点击")
                                }
                            }
                            
                            ToolButton {
                                text: "帮助"
                                onClicked: {
                                    console.log("帮助工具按钮被点击")
                                }
                            }
                        }
                    }
                }
                
                // 中间：选择按钮
                Column {
                    width: 300
                    spacing: 15
                    
                    Text {
                        text: "选择按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    GroupBox {
                        title: "CheckBox 复选框"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            CheckBox {
                                text: "选项 1"
                                checked: true
                                onToggled: {
                                    console.log("选项 1: " + checked)
                                }
                            }
                            
                            CheckBox {
                                text: "选项 2"
                                onToggled: {
                                    console.log("选项 2: " + checked)
                                }
                            }
                            
                            CheckBox {
                                text: "选项 3 (禁用)"
                                enabled: false
                            }
                            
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
                    
                    GroupBox {
                        title: "RadioButton 单选按钮"
                        width: parent.width
                        
                        ButtonGroup {
                            id: radioGroup
                        }
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            RadioButton {
                                text: "选项 A"
                                checked: true
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 A")
                                }
                            }
                            
                            RadioButton {
                                text: "选项 B"
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 B")
                                }
                            }
                            
                            RadioButton {
                                text: "选项 C"
                                ButtonGroup.group: radioGroup
                                onToggled: {
                                    if (checked) console.log("选择了选项 C")
                                }
                            }
                            
                            RadioButton {
                                text: "选项 D (禁用)"
                                enabled: false
                                ButtonGroup.group: radioGroup
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "Switch 开关"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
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
                
                // 右侧：特殊按钮
                Column {
                    width: 280
                    spacing: 15
                    
                    Text {
                        text: "特殊按钮控件"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#2196F3"
                    }
                    
                    GroupBox {
                        title: "DelayButton 延迟按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            DelayButton {
                                text: "长按删除"
                                delay: 2000
                                onActivated: {
                                    console.log("延迟按钮被激活")
                                }
                            }
                            
                            Text {
                                text: "需要长按 2 秒才能激活"
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "MenuButton 菜单按钮"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            Button {
                                id: menuButton
                                text: "显示菜单"
                                onClicked: contextMenu.open()
                                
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
                                    MenuSeparator {}
                                    MenuItem {
                                        text: "退出"
                                        onTriggered: console.log("退出被点击")
                                    }
                                }
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "按钮状态示例"
                        width: parent.width
                        
                        Column {
                            spacing: 10
                            width: parent.width
                            
                            property int clickCount: 0
                            
                            Button {
                                id: counterButton
                                text: "点击计数: " + parent.clickCount
                                onClicked: {
                                    parent.clickCount++
                                    console.log("按钮被点击 " + parent.clickCount + " 次")
                                }
                            }
                            
                            Button {
                                text: "重置计数"
                                onClicked: {
                                    parent.clickCount = 0
                                }
                            }
                            
                            Button {
                                text: counterButton.enabled ? "禁用计数按钮" : "启用计数按钮"
                                onClicked: {
                                    counterButton.enabled = !counterButton.enabled
                                }
                            }
                        }
                    }
                    
                    GroupBox {
                        title: "按钮组合示例"
                        width: parent.width
                        
                        Row {
                            spacing: 5
                            
                            Button {
                                text: "确定"
                                highlighted: true
                                onClicked: {
                                    console.log("确定按钮被点击")
                                }
                            }
                            
                            Button {
                                text: "取消"
                                onClicked: {
                                    console.log("取消按钮被点击")
                                }
                            }
                            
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