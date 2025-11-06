import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 600
    height: 500
    title: "Button 示例"
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        // 基本按钮
        Button {
            text: "普通按钮"
            onClicked: {
                console.log("按钮被点击")
            }
        }
        
        // 带图标的按钮
        Button {
            text: "刷新"
            icon.source: "refresh.png"
            icon.color: "transparent"
            
            onClicked: {
                console.log("刷新")
            }
        }
        
        // 扁平按钮
        Button {
            text: "扁平按钮"
            flat: true
            
            onClicked: {
                console.log("扁平按钮点击")
            }
        }
        
        // 高亮按钮
        Button {
            text: "高亮按钮"
            highlighted: true
            
            onClicked: {
                console.log("高亮按钮点击")
            }
        }
        
        // 禁用按钮
        Button {
            text: "禁用按钮"
            enabled: false
        }
        
        // 自定义样式按钮
        Button {
            text: "自定义样式"
            
            background: Rectangle {
                color: parent.pressed ? "#1976D2" :
                       parent.hovered ? "#42A5F5" : "#2196F3"
                radius: 8
                
                Behavior on color {
                    ColorAnimation { duration: 150 }
                }
            }
            
            contentItem: Text {
                text: parent.text
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
            }
        }
        
        // 圆形按钮
        Button {
            width: 60
            height: 60
            text: "+"
            font.pixelSize: 24
            
            background: Rectangle {
                color: parent.pressed ? "#388E3C" : "#4CAF50"
                radius: 30
            }
            
            contentItem: Text {
                text: parent.text
                color: "white"
                font.pixelSize: parent.font.pixelSize
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
        
        // 按钮组
        Row {
            spacing: 10
            
            Button {
                text: "左"
                checkable: true
                ButtonGroup.group: buttonGroup
            }
            
            Button {
                text: "中"
                checkable: true
                ButtonGroup.group: buttonGroup
            }
            
            Button {
                text: "右"
                checkable: true
                checked: true
                ButtonGroup.group: buttonGroup
            }
            
            ButtonGroup {
                id: buttonGroup
                exclusive: true
                
                onClicked: function(button) {
                    console.log("选中:", button.text)
                }
            }
        }
    }
}