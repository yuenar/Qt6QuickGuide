import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "输入控件示例"
    
    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            spacing: 20
            padding: 20
            
            Text {
                text: "输入控件示例"
                font.pixelSize: 24
                font.bold: true
            }
            
            TextField {
                width: 300
                placeholderText: "请输入文本"
            }
            
            TextArea {
                width: 300
                height: 100
                placeholderText: "请输入多行文本"
                wrapMode: TextArea.Wrap
            }
            
            SpinBox {
                from: 0
                to: 100
                value: 50
            }
            
            Slider {
                width: 300
                from: 0
                to: 100
                value: 50
            }
            
            CheckBox {
                text: "复选框"
                checked: true
            }
            
            RadioButton {
                text: "单选按钮"
                checked: true
            }
        }
    }
}