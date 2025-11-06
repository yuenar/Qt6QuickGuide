/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   动态组件2
 * 文件名:     Component2.qml
 * 模块功能:   演示动态加载的第二个组件
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick

Rectangle {
    id: root
    
    // 外观属性
    color: "#4CAF50"
    radius: 15
    
    // 主要内容区域
    Grid {
        anchors.centerIn: parent
        columns: 2
        spacing: 20
        
        // 左侧信息列
        ComponentInfo { }
        
        // 右侧项目列
        ItemList { }
    }
    
    // 底部装饰动画
    AnimatedDots {
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 20
        }
    }
    
    // 组件加载完成时的动画
    Component.onCompleted: {
        console.log("组件2已加载完成")
        rotationAnimation.start()
    }
    
    // 加载动画
    NumberAnimation {
        id: rotationAnimation
        
        target: root
        property: "rotation"
        from: -10
        to: 0
        duration: 400
        easing.type: Easing.OutElastic
    }
    
    // 组件信息区域
    component ComponentInfo: Column {
        spacing: 15
        
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "🎨"
            
            font {
                pixelSize: 48
            }
        }
        
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "组件 2"
            color: "white"
            
            font {
                pixelSize: 24
                bold: true
            }
        }
        
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "设计风格组件"
            color: "white"
            
            font {
                pixelSize: 14
            }
        }
    }
    
    // 项目列表
    component ItemList: Column {
        spacing: 10
        
        Repeater {
            model: 4
            
            ItemButton {
                required property int index
                
                text: "项目 " + (index + 1)
                
                onClicked: {
                    console.log("组件2 - 项目" + (index + 1) + "被点击")
                }
            }
        }
    }
    
    // 项目按钮
    component ItemButton: Rectangle {
        // 属性声明
        property string text: ""
        
        // 信号声明
        signal clicked()
        
        // 尺寸属性
        width: 80
        height: 30
        
        // 外观属性
        color: "#388E3C"
        radius: 15
        
        // 子对象
        Text {
            anchors.centerIn: parent
            text: parent.text
            color: "white"
            
            font {
                pixelSize: 12
            }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: parent.clicked()
        }
    }
    
    // 动画装饰点
    component AnimatedDots: Row {
        spacing: 5
        
        Repeater {
            model: 6
            
            AnimatedDot {
                required property int index
                
                animationDelay: index * 100
            }
        }
    }
    
    // 单个动画点
    component AnimatedDot: Rectangle {
        // 属性声明
        property int animationDelay: 0
        
        // 尺寸属性
        width: 8
        height: 8
        
        // 外观属性
        radius: 4
        color: "#2E7D32"
        
        // 动画
        SequentialAnimation {
            running: true
            loops: Animation.Infinite
            
            PauseAnimation { 
                duration: animationDelay 
            }
            
            NumberAnimation {
                target: parent
                property: "opacity"
                from: 0.3
                to: 1.0
                duration: 500
            }
            
            NumberAnimation {
                target: parent
                property: "opacity"
                from: 1.0
                to: 0.3
                duration: 500
            }
        }
    }
}