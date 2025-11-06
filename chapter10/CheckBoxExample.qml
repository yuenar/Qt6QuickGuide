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
        
        // CheckBox 示例
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "复选框示例"
                font.pixelSize: 20
                font.bold: true
            }
            
            CheckBox {
                text: "接受条款和条件"
                checked: false
                
                onCheckedChanged: {
                    console.log("接受条款:", checked)
                }
            }
            
            CheckBox {
                text: "接收邮件通知"
                checked: true
            }
            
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
            
            CheckBox {
                text: "禁用的复选框"
                enabled: false
                checked: true
            }
            
            // 多选示例
            Column {
                spacing: 10
                
                Text {
                    text: "选择你喜欢的水果："
                    font.pixelSize: 14
                }
                
                CheckBox {
                    id: appleBox
                    text: "苹果 🍎"
                }
                
                CheckBox {
                    id: bananaBox
                    text: "香蕉 🍌"
                }
                
                CheckBox {
                    id: orangeBox
                    text: "橙子 🍊"
                }
                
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
        
        Rectangle {
            width: parent.width
            height: 1
            color: "#E0E0E0"
        }
        
        // RadioButton 示例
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
            
            ButtonGroup {
                id: genderGroup
                
                onCheckedButtonChanged: {
                    console.log("选择:", checkedButton.text)
                }
            }
            
            RadioButton {
                text: "男"
                ButtonGroup.group: genderGroup
                checked: true
            }
            
            RadioButton {
                text: "女"
                ButtonGroup.group: genderGroup
            }
            
            RadioButton {
                text: "其他"
                ButtonGroup.group: genderGroup
            }
            
            // 另一组单选按钮
            Text {
                text: "选择支付方式："
                font.pixelSize: 14
            }
            
            Column {
                spacing: 8
                
                RadioButton {
                    text: "支付宝 💰"
                    ButtonGroup.group: paymentGroup
                }
                
                RadioButton {
                    text: "微信支付 💳"
                    ButtonGroup.group: paymentGroup
                    checked: true
                }
                
                RadioButton {
                    text: "银行卡 🏦"
                    ButtonGroup.group: paymentGroup
                }
                
                ButtonGroup {
                    id: paymentGroup
                }
            }
        }
    }
}
