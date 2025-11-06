/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   动态组件1
 * 文件名:     Component1.qml
 * 模块功能:   演示动态加载的第一个组件
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick

Rectangle {
    id: root
    
    // 外观属性
    color: "#2196F3"
    radius: 10
    
    // 主要内容区域
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        // 图标
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "📱"
            
            font {
                pixelSize: 64
            }
        }
        
        // 标题
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "组件 1"
            color: "white"
            
            font {
                pixelSize: 28
                bold: true
            }
        }
        
        // 描述文字
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "这是第一个动态加载的组件"
            color: "white"
            
            font {
                pixelSize: 16
            }
        }
        
        // 按钮
        ComponentButton {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "组件1按钮"
            
            onClicked: {
                console.log("组件1按钮被点击")
            }
        }
        
        // 装饰点
        IndicatorDots {
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
    
    // 组件加载完成时的动画
    Component.onCompleted: {
        console.log("组件1已加载完成")
        scaleAnimation.start()
    }
    
    // 加载动画
    NumberAnimation {
        id: scaleAnimation
        
        target: root
        property: "scale"
        from: 0.5
        to: 1.0
        duration: 300
        easing.type: Easing.OutBack
    }
    
    // 组件按钮
    component ComponentButton: Rectangle {
        // 属性声明
        property string text: ""
        
        // 信号声明
        signal clicked()
        
        // 尺寸属性
        width: 150
        height: 50
        
        // 外观属性
        color: "#1976D2"
        radius: 8
        
        // 子对象
        Text {
            anchors.centerIn: parent
            text: parent.text
            color: "white"
            
            font {
                bold: true
            }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: parent.clicked()
        }
    }
    
    // 指示器点
    component IndicatorDots: Row {
        spacing: 10
        
        Repeater {
            model: 3
            
            Rectangle {
                width: 20
                height: 20
                radius: 10
                color: "#1976D2"
            }
        }
    }
}