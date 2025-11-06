/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   按钮控件示例
 * 文件名:     ButtonExample.qml
 * 模块功能:   演示各种Button控件的使用方式
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: rootWindow
    
    // 窗口属性
    visible: true
    width: 600
    height: 500
    title: "Button 示例"
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        // 基本按钮
        BasicButton {
            text: "普通按钮"
            
            onClicked: {
                console.log("按钮被点击")
            }
        }
        
        // 带图标的按钮
        IconButton {
            text: "刷新"
            iconSource: "refresh.png"
            
            onClicked: {
                console.log("刷新")
            }
        }
        
        // 扁平按钮
        FlatButton {
            text: "扁平按钮"
            
            onClicked: {
                console.log("扁平按钮点击")
            }
        }
        
        // 高亮按钮
        HighlightedButton {
            text: "高亮按钮"
            
            onClicked: {
                console.log("高亮按钮点击")
            }
        }
        
        // 禁用按钮
        DisabledButton {
            text: "禁用按钮"
        }
        
        // 自定义样式按钮
        CustomStyledButton {
            text: "自定义样式"
        }
        
        // 圆形按钮
        CircularButton {
            text: "+"
        }
        
        // 按钮组
        ButtonGroupExample { }
    }
    
    // 基本按钮组件
    component BasicButton: Button {
        // 基本按钮，使用默认样式
    }
    
    // 图标按钮组件
    component IconButton: Button {
        property string iconSource: ""
        
        icon {
            source: iconSource
            color: "transparent"
        }
    }
    
    // 扁平按钮组件
    component FlatButton: Button {
        flat: true
    }
    
    // 高亮按钮组件
    component HighlightedButton: Button {
        highlighted: true
    }
    
    // 禁用按钮组件
    component DisabledButton: Button {
        enabled: false
    }
    
    // 自定义样式按钮组件
    component CustomStyledButton: Button {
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
            
            font {
                pixelSize: 16
            }
        }
    }
    
    // 圆形按钮组件
    component CircularButton: Button {
        width: 60
        height: 60
        
        font {
            pixelSize: 24
        }
        
        background: Rectangle {
            color: parent.pressed ? "#388E3C" : "#4CAF50"
            radius: 30
        }
        
        contentItem: Text {
            text: parent.text
            color: "white"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            
            font {
                pixelSize: parent.font.pixelSize
            }
        }
    }
    
    // 按钮组示例组件
    component ButtonGroupExample: Row {
        spacing: 10
        
        ToggleButton {
            text: "左"
            ButtonGroup.group: buttonGroup
        }
        
        ToggleButton {
            text: "中"
            ButtonGroup.group: buttonGroup
        }
        
        ToggleButton {
            text: "右"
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
    
    // 切换按钮组件
    component ToggleButton: Button {
        checkable: true
    }
}import QtQuick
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