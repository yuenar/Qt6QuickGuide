/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   复选框和单选按钮示例
 * 文件名:     CheckBoxExample.qml
 * 模块功能:  
 * 			- 演示CheckBox复选框的各种用法
 * 			- 演示RadioButton单选按钮的使用
 * 			- 展示ButtonGroup的分组管理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示选择控件的基本用法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 500
    height: 800
    title: "复选框和单选按钮"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        // CheckBox 示例 - 复选框支持多选
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "复选框示例"
                font.pixelSize: 20
                font.bold: true
            }
            
            // 基本复选框 - 默认未选中
            CheckBox {
                text: "接受条款和条件"
                checked: false
                
                onCheckedChanged: {
                    console.log("接受条款:", checked)
                }
            }
            
            // 默认选中的复选框
            CheckBox {
                text: "接收邮件通知"
                checked: true
            }
            
            // 三态复选框 - 支持未选中、部分选中、全选中三种状态
            CheckBox {
                text: "三态复选框"
                tristate: true
                checkState: Qt.PartiallyChecked
                
                onCheckStateChanged: {
                    if (checkState === Qt.Unchecked) {
                        console.log("未选中")
                    } else if (checkState === Qt.PartiallyChecked) {
                        console.log("部分选中")
                    } else {
                        console.log("全选中")
                    }
                }
            }
            
            // 禁用状态的复选框
            CheckBox {
                text: "禁用的复选框"
                enabled: false
                checked: true
            }
            
            // 多选示例 - 演示复选框的多选特性
            Column {
                spacing: 10
                
                Text {
                    text: "选择你喜欢的水果："
                    font.pixelSize: 14
                }
                
                // 苹果选项
                CheckBox {
                    id: appleBox
                    text: "苹果 🍎"
                }
                
                // 香蕉选项
                CheckBox {
                    id: bananaBox
                    text: "香蕉 🍌"
                }
                
                // 橙子选项
                CheckBox {
                    id: orangeBox
                    text: "橙子 🍊"
                }
                
                // 查看选择结果的按钮
                Button {
                    text: "查看选择"
                    
                    onClicked: {
                        var selected = []
                        if (appleBox.checked) selected.push("苹果")
                        if (bananaBox.checked) selected.push("香蕉")
                        if (orangeBox.checked) selected.push("橙子")
                        console.log("选择的水果:", selected.join(", "))
                    }
                }
            }
        }
        
        // 分隔线
        Rectangle {
            width: parent.width
            height: 1
            color: "#E0E0E0"
        }
        
        // RadioButton 示例 - 单选按钮只能选择一个
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "单选按钮示例"
                font.pixelSize: 20
                font.bold: true
            }
            
            Text {
                text: "选择你的性别："
                font.pixelSize: 14
            }
            
            // 性别选择按钮组 - 管理互斥选择
            ButtonGroup {
                id: genderGroup
                
                onCheckedButtonChanged: {
                    console.log("选择:", checkedButton.text)
                }
            }
            
            // 男性选项 - 默认选中
            RadioButton {
                text: "男"
                ButtonGroup.group: genderGroup
                checked: true
            }
            
            // 女性选项
            RadioButton {
                text: "女"
                ButtonGroup.group: genderGroup
            }
            
            // 其他选项
            RadioButton {
                text: "其他"
                ButtonGroup.group: genderGroup
            }
            
            // 另一组单选按钮 - 支付方式选择
            Text {
                text: "选择支付方式："
                font.pixelSize: 14
            }
            
            Column {
                spacing: 8
                
                // 支付宝选项
                RadioButton {
                    text: "支付宝 💰"
                    ButtonGroup.group: paymentGroup
                }
                
                // 微信支付选项 - 默认选中
                RadioButton {
                    text: "微信支付 💳"
                    ButtonGroup.group: paymentGroup
                    checked: true
                }
                
                // 银行卡选项
                RadioButton {
                    text: "银行卡 🏦"
                    ButtonGroup.group: paymentGroup
                }
                
                // 支付方式按钮组
                ButtonGroup {
                    id: paymentGroup
                }
            }
        }
    }
}
