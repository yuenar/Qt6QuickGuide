/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   状态和转换示例
 * 文件名:     StateExample.qml
 * 模块功能:   演示Qt Quick状态管理和转换动画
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
    width: 1200
    height: 800
    visible: true
    title: qsTr("第八章：状态和转换示例")
    color: "#f5f5f5"
    
    SwipeView {
        id: swipeView
        
        anchors.fill: parent
        currentIndex: 0
        
        // 8.1 红绿灯示例
        TrafficLightPage { }
        
        // 8.2 卡片翻转示例
        CardFlipPage { }
        
        // 8.3 面板展开示例
        PanelExpandPage { }
        
        // 8.4 when 属性示例
        WhenPropertyPage { }
    }
    
    // 页面指示器
    PageIndicator {
        id: indicator
        
        count: swipeView.count
        currentIndex: swipeView.currentIndex
        
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 10
        }
    }
    
    // 导航按钮
    Row {
        anchors {
            bottom: parent.bottom
            left: parent.left
            margins: 20
        }
        spacing: 10
        
        Button {
            text: "上一页"
            enabled: swipeView.currentIndex > 0
            
            onClicked: swipeView.currentIndex--
        }
        
        Button {
            text: "下一页"
            enabled: swipeView.currentIndex < swipeView.count - 1
            
            onClicked: swipeView.currentIndex++
        }
    }
    
    // 红绿灯页面组件
    component TrafficLightPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "#f5f5f5"
            
            Text {
                text: "8.1 红绿灯状态管理"
                
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: parent.top
                    topMargin: 30
                }
                color: "#333"
                
                font {
                    pixelSize: 28
                    bold: true
                }
            }
            
            TrafficLight {
                id: trafficLight
                
                anchors.centerIn: parent
            }
            
            Text {
                id: statusText
                
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: trafficLight.bottom
                    topMargin: 30
                }
                text: "停止"           color: "#F44336"
                
                font {
                    pixelSize: 36
                    bold: true
                }
                
                Behavior on color {
                    ColorAnimation { duration: 300 }
                }
            }
            
            TrafficLightControls {
                anchors {
                    bottom: parent.bottom
                    horizontalCenter: parent.horizontalCenter
                    bottomMargin: 50
                }
                
                trafficLight: trafficLight
            }
        }
    }
    
    // 卡片翻转页面组件
    component CardFlipPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "white"
            
            Text {
                text: "8.2 卡片翻转转换"
                
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: parent.top
                    topMargin: 30
                }
                color: "#333"
                
                font {
                    pixelSize: 28
                    bold: true
                }
            }
            
            FlipCard {
                anchors.centerIn: parent
            }
        }
    }
    
    // 面板展开页面组件
    component PanelExpandPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "#f5f5f5"
            
            Text {
                text: "8.3 复杂状态转换"
                
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: parent.top
                    topMargin: 30
                }
                color: "#333"
                
                font {
                    pixelSize: 28
                    bold: true
                }
            }
            
            ExpandablePanel {
                id: expandablePanel
                
                anchors.centerIn: parent
            }
            
            Text {
                text: "当前状态: " + expandablePanel.state + " (点击切换)"
                
                anchors {
                    bottom: parent.bottom
                    horizontalCenter: parent.horizontalCenter
                    bottomMargin: 50
                }
                color: "#666"
                
                font {
                    pixelSize: 18
                }
            }
        }
    }
    
    // when属性页面组件
    component WhenPropertyPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "white"
            
            Text {
                text: "8.4 when 属性与状态"
                
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: parent.top
                    topMargin: 30
                }
                color: "#333"
                
                font {
                    pixelSize: 28
                    bold: true
                }
            }
            
            DraggableBox {
                id: draggableBox
                
                anchors.centerIn: parent
            }
            
            Text {
                id: positionStatusText
                
                text: "左侧"
                color: "#2196F3"
                
                anchors {
                    top: draggableBox.bottom
                    horizontalCenter: parent.horizontalCenter
                    topMargin: 40
                }
                
                font {
                    pixelSize: 28
                    bold: true
                }
                
                Behavior on color {
                    ColorAnimation { duration: 300 }
                }
            }
        }
    // 红绿灯组件
    component TrafficLight: Rectangle {
        width: 120
        height: 320
        color: "#333"
        radius: 15
        
        state: "red"
        
        states: [
            State {
                name: "red"
                PropertyChanges { target: redLight; color: "#F44336"; scale: 1.2 }
                PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
            },
            State {
                name: "yellow"
                PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: yellowLight; color: "#FFEB3B"; scale: 1.2 }
                PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
            },
            State {
                name: "green"
                PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: greenLight; color: "#4CAF50"; scale: 1.2 }
            }
        ]
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            TrafficLightBulb {
                id: redLight
            }
            
            TrafficLightBulb {
                id: yellowLight
            }
            
            TrafficLightBulb {
                id: greenLight
            }
        }
        
        Timer {
            interval: 2000
            running: true
            repeat: true
            
            onTriggered: {
                if (parent.state === "red") {
                    parent.state = "green"
                } else if (parent.state === "green") {
                    parent.state = "yellow"
                } else {
                    parent.state = "red"
                }
            }
        }
    }
    
    // 红绿灯灯泡组件
    component TrafficLightBulb: Rectangle {
        width: 80
        height: 80
        radius: 40
        color: "#666"
        
        anchors.horizontalCenter: parent.horizontalCenter
        
        Behavior on color {
            ColorAnimation { duration: 300 }
        }
        
        Behavior on scale {
            NumberAnimation { duration: 300 }
        }
    }
    
    // 红绿灯控制组件
    component TrafficLightControls: Row {
        spacing: 15
        
        property var trafficLight
        
        StateButton {
            text: "红灯"
            color: "#F44336"
            
            onClicked: trafficLight.state = "red"
        }
        
        StateButton {
            text: "黄灯"
            color: "#FFEB3B"
            textColor: "#333"
            
            onClicked: trafficLight.state = "yellow"
        }
        
        StateButton {
            text: "绿灯"
            color: "#4CAF50"
            
            onClicked: trafficLight.state = "green"
        }
    }
    
    // 状态按钮组件
    component StateButton: Rectangle {
        width: 80
        height: 40
        radius: 5
        
        property string text: ""
        property color color: "#4CAF50"
        property color textColor: "white"
        signal clicked()
        
        Text {
            anchors.centerIn: parent
            text: parent.text
            color: parent.textColor
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: parent.clicked()
        }
    }
    
    // 翻转卡片组件
    component FlipCard: Rectangle {
        width: 300
        height: 400
        color: "#2196F3"
        radius: 15
        
        state: "front"
        
        states: [
            State {
                name: "front"
                PropertyChanges { target: parent; rotation: 0; color: "#2196F3" }
                PropertyChanges { target: frontContent; visible: true }
                PropertyChanges { target: backContent; visible: false }
            },
            State {
                name: "back"
                PropertyChanges { target: parent; rotation: 180; color: "#4CAF50" }
                PropertyChanges { target: frontContent; visible: false }
                PropertyChanges { target: backContent; visible: true }
            }
        ]
        
        transitions: [
            Transition {
                from: "front"
                to: "back"
                
                SequentialAnimation {
                    ParallelAnimation {
                        RotationAnimation {
                            target: parent
                            property: "rotation"
                            to: 90
                            duration: 300
                            easing.type: Easing.InQuad
                        }
                        
                        ColorAnimation {
                            target: parent
                            duration: 300
                        }
                    }
                    
                    PropertyAction {
                        target: frontContent
                        property: "visible"
                    }
                    
                    PropertyAction {
                        target: backContent
                        property: "visible"
                    }
                    
                    RotationAnimation {
                        target: parent
                        property: "rotation"
                        from: 90
                        to: 180
                        duration: 300
                        easing.type: Easing.OutQuad
                    }
                }
            },
            Transition {
                from: "back"
                to: "front"
                
                SequentialAnimation {
                    RotationAnimation {
                        target: parent
                        property: "rotation"
                        to: 90
                        duration: 300
                        easing.type: Easing.InQuad
                    }
                    
                    PropertyAction {
                        target: frontContent
                        property: "visible"
                    }
                    
                    PropertyAction {
                        target: backContent
                        property: "visible"
                    }
                    
                    ParallelAnimation {
                        RotationAnimation {
                            target: parent
                            property: "rotation"
                            from: 90
                            to: 0
                            duration: 300
                            easing.type: Easing.OutQuad
                        }
                        
                        ColorAnimation {
                            target: parent
                            duration: 300
                        }
                    }
                }
            }
        ]
        
        CardContent {
            id: frontContent
            
            icon: "🎴"
            title: "卡片正面"
            subtitle: "点击翻转"
        }
        
        CardContent {
            id: backContent
            
            visible: false
            icon: "✅"
            title: "卡片背面"
            subtitle: "再次点击返回"
            
            transform: Rotation {
                origin.x: parent.width / 2
                origin.y: parent.height / 2
                axis { x: 0; y: 1; z: 0 }
                angle: 180
            }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: {
                parent.state = parent.state === "front" ? "back" : "front"
            }
        }
    }
    
    // 卡片内容组件
    component CardContent: Item {
        anchors.fill: parent
        
        property string icon: "🎴"
        property string title: "标题"
        property string subtitle: "副标题"
        
        Column {
            anchors.centerIn: parent
            spacing: 30
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: parent.parent.icon
                
                font {
                    pixelSize: 100
                }
            }
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: parent.parent.title
                color: "white"
                
                font {
                    pixelSize: 28
                    bold: true
                }
            }
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: parent.parent.subtitle
                color: "white"
                opacity: 0.8
                
                font {
                    pixelSize: 16
                }
            }
        }
    }
    
    // 可展开面板组件
    component ExpandablePanel: Rectangle {
        width: 600
        height: 400
        color: "white"
        radius: 15
        
        state: "collapsed"
        
        states: [
            State {
                name: "collapsed"
                PropertyChanges {
                    target: parent
                    width: 100
                    height: 100
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 0
                    scale: 0
                }
                PropertyChanges {
                    target: headerText
                    text: "+"
                    font.pixelSize: 48
                }
            },
            State {
                name: "expanded"
                PropertyChanges {
                    target: parent
                    width: 600
                    height: 400
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 1
                    scale: 1
                }
                PropertyChanges {
                    target: headerText
                    text: "面板"
                    font.pixelSize: 28
                }
            },
            State {
                name: "maximized"
                PropertyChanges {
                    target: parent
                    width: 680
                    height: 580
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 1
                    scale: 1.1
                }
                PropertyChanges {
                    target: headerText
                    text: "最大化"
                    font.pixelSize: 32
                }
            }
        ]
        
        transitions: [
            Transition {
                from: "*"
                to: "*"
                
                ParallelAnimation {
                    NumberAnimation {
                        properties: "width,height,opacity,scale"
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }
                    
                    NumberAnimation {
                        target: headerText
                        property: "font.pixelSize"
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }
                }
            }
        ]
        
        Rectangle {
            id: header
            
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
            }
            height: 60
            color: "#2196F3"
            radius: parent.radius
            
            Text {
                id: headerText
                
                anchors.centerIn: parent
                color: "white"
                
                font {
                    bold: true
                }
            }
        }
        
        Item {
            id: contentArea
            
            anchors {
                top: header.bottom
                left: parent.left
                right: parent.right
                bottom: parent.bottom
                margins: 20
            }
            
            PanelContent { }
        }
        
        MouseArea {
            anchors.fill: parent
            
            onClicked: {
                if (parent.state === "collapsed") {
                    parent.state = "expanded"
                } else if (parent.state === "expanded") {
                    parent.state = "maximized"
                } else {
                    parent.state = "collapsed"
                }
            }
        }
    }
    
    // 面板内容组件
    component PanelContent: Column {
        anchors.fill: parent
        spacing: 20
        
        Text {
            text: "这是一个可扩展的面板"
            width: parent.width
            wrapMode: Text.WordWrap
            
            font {
                pixelSize: 18
            }
        }
        
        Rectangle {
            width: parent.width
            height: 150
            color: "#E3F2FD"
            radius: 8
            
            Text {
                anchors.centerIn: parent
                text: "内容区域"
                color: "#1976D2"
                
                font {
                    pixelSize: 24
                }
            }
        }
        
        Row {
            spacing: 15
            anchors.horizontalCenter: parent.horizontalCenter
            
            Repeater {
                model: 3
                
                Rectangle {
                    required property int index
                    
                    width: 80
                    height: 80
                    color: "#4CAF50"
                    radius: 10
                    
                    Text {
                        anchors.centerIn: parent
                        text: "项 " + (parent.index + 1)
                        color: "white"
                        
                        font {
                            pixelSize: 16
                        }
                    }
                }
            }
        }
    }
    
    // 可拖拽盒子组件
    component DraggableBox: Rectangle {
        width: 600
        height: 300
        color: "#f5f5f5"
        radius: 10
        
        Rectangle {
            id: draggableItem
            
            // 尺寸和位置
            width: 100
            height: 100
            x: 20
            y: 100
            
            // 外观
            color: "#2196F3"
            radius: 10
            
            Text {
                anchors.centerIn: parent
                text: "拖动我"
                color: "white"
            }
            
            MouseArea {
                id: dragArea
                
                anchors.fill: parent
                
                drag {
                    target: parent
                    axis: Drag.XAxis
                    minimumX: 0
                    maximumX: parent.parent.width - parent.width
                }
            }
            
            states: [
                State {
                    name: "left"
                    when: draggableItem.x < parent.width / 3
                    PropertyChanges {
                        target: draggableItem
                        color: "#2196F3"
                    }
                },
                State {
                    name: "center"
                    when: draggableItem.x >= parent.width / 3 && draggableItem.x < parent.width * 2 / 3
                    PropertyChanges {
                        target: draggableItem
                        color: "#FF9800"
                    }
                },
                State {
                    name: "right"
                    when: draggableItem.x >= parent.width * 2 / 3
                    PropertyChanges {
                        target: draggableItem
                        color: "#4CAF50"
                    }
                }
            ]
            
            transitions: Transition {
                ColorAnimation {
                    duration: 300
                }
            }
        }
        
        Row {
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
            }
            height: 40
            
            ZoneIndicator {
                width: parent.width / 3
                height: parent.height
                color: "#E3F2FD"
                text: "左侧区域"
            }
            
            ZoneIndicator {
                width: parent.width / 3
                height: parent.height
                color: "#FFF3E0"
                text: "中间区域"
            }
            
            ZoneIndicator {
                width: parent.width / 3
                height: parent.height
                color: "#E8F5E9"
                text: "右侧区域"
            }
        }
    }
    
    // 区域指示器组件
    component ZoneIndicator: Rectangle {
        property string text: ""
        
        Text {
            anchors.centerIn: parent
            text: parent.text
            
            font {
                pixelSize: 14
            }
        }
    }
}import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    width: 1200
    height: 800
    visible: true
    title: qsTr("第八章：状态和转换示例")
    color: "#f5f5f5"
    
    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0
        
        // 8.1 红绿灯示例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"
                
                Text {
                    text: "8.1 红绿灯状态管理"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    color: "#333"
                }
                
                Rectangle {
                    id: trafficLight
                    width: 120
                    height: 320
                    color: "#333"
                    radius: 15
                    anchors.centerIn: parent
                    
                    state: "red"
                    
                    states: [
                        State {
                            name: "red"
                            PropertyChanges { target: redLight; color: "#F44336"; scale: 1.2 }
                            PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: statusText; text: "停止"; color: "#F44336" }
                        },
                        State {
                            name: "yellow"
                            PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: yellowLight; color: "#FFEB3B"; scale: 1.2 }
                            PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: statusText; text: "准备"; color: "#FFEB3B" }
                        },
                        State {
                            name: "green"
                            PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                            PropertyChanges { target: greenLight; color: "#4CAF50"; scale: 1.2 }
                            PropertyChanges { target: statusText; text: "通行"; color: "#4CAF50" }
                        }
                    ]
                    
                    Column {
                        anchors.centerIn: parent
                        spacing: 20
                        
                        Rectangle {
                            id: redLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"
                            anchors.horizontalCenter: parent.horizontalCenter
                            
                            Behavior on color {
                                ColorAnimation { duration: 300 }
                            }
                            
                            Behavior on scale {
                                NumberAnimation { duration: 300 }
                            }
                        }
                        
                        Rectangle {
                            id: yellowLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"
                            anchors.horizontalCenter: parent.horizontalCenter
                            
                            Behavior on color {
                                ColorAnimation { duration: 300 }
                            }
                            
                            Behavior on scale {
                                NumberAnimation { duration: 300 }
                            }
                        }
                        
                        Rectangle {
                            id: greenLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"
                            anchors.horizontalCenter: parent.horizontalCenter
                            
                            Behavior on color {
                                ColorAnimation { duration: 300 }
                            }
                            
                            Behavior on scale {
                                NumberAnimation { duration: 300 }
                            }
                        }
                    }
                    
                    Timer {
                        interval: 2000
                        running: true
                        repeat: true
                        onTriggered: {
                            if (trafficLight.state === "red") {
                                trafficLight.state = "green"
                            } else if (trafficLight.state === "green") {
                                trafficLight.state = "yellow"
                            } else {
                                trafficLight.state = "red"
                            }
                        }
                    }
                }
                
                Text {
                    id: statusText
                    text: "停止"
                    font.pixelSize: 36
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: trafficLight.bottom
                    anchors.topMargin: 30
                    
                    Behavior on color {
                        ColorAnimation { duration: 300 }
                    }
                }
                
                Row {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 50
                    spacing: 15
                    
                    Rectangle {
                        width: 80
                        height: 40
                        color: "#F44336"
                        radius: 5
                        
                        Text {
                            text: "红灯"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: trafficLight.state = "red"
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 40
                        color: "#FFEB3B"
                        radius: 5
                        
                        Text {
                            text: "黄灯"
                            anchors.centerIn: parent
                            color: "#333"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: trafficLight.state = "yellow"
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 40
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "绿灯"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: trafficLight.state = "green"
                        }
                    }
                }
            }
        }
        
        // 8.2 卡片翻转示例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "white"
                
                Text {
                    text: "8.2 卡片翻转转换"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    color: "#333"
                }
                
                Rectangle {
                    id: card
                    width: 300
                    height: 400
                    color: "#2196F3"
                    radius: 15
                    anchors.centerIn: parent
                    
                    state: "front"
                    
                    states: [
                        State {
                            name: "front"
                            PropertyChanges { target: card; rotation: 0; color: "#2196F3" }
                            PropertyChanges { target: frontContent; visible: true }
                            PropertyChanges { target: backContent; visible: false }
                        },
                        State {
                            name: "back"
                            PropertyChanges { target: card; rotation: 180; color: "#4CAF50" }
                            PropertyChanges { target: frontContent; visible: false }
                            PropertyChanges { target: backContent; visible: true }
                        }
                    ]
                    
                    transitions: [
                        Transition {
                            from: "front"
                            to: "back"
                            
                            SequentialAnimation {
                                ParallelAnimation {
                                    RotationAnimation {
                                        target: card
                                        property: "rotation"
                                        to: 90
                                        duration: 300
                                        easing.type: Easing.InQuad
                                    }
                                    
                                    ColorAnimation {
                                        target: card
                                        duration: 300
                                    }
                                }
                                
                                PropertyAction {
                                    target: frontContent
                                    property: "visible"
                                }
                                
                                PropertyAction {
                                    target: backContent
                                    property: "visible"
                                }
                                
                                RotationAnimation {
                                    target: card
                                    property: "rotation"
                                    from: 90
                                    to: 180
                                    duration: 300
                                    easing.type: Easing.OutQuad
                                }
                            }
                        },
                        Transition {
                            from: "back"
                            to: "front"
                            
                            SequentialAnimation {
                                RotationAnimation {
                                    target: card
                                    property: "rotation"
                                    to: 90
                                    duration: 300
                                    easing.type: Easing.InQuad
                                }
                                
                                PropertyAction {
                                    target: frontContent
                                    property: "visible"
                                }
                                
                                PropertyAction {
                                    target: backContent
                                    property: "visible"
                                }
                                
                                ParallelAnimation {
                                    RotationAnimation {
                                        target: card
                                        property: "rotation"
                                        from: 90
                                        to: 0
                                        duration: 300
                                        easing.type: Easing.OutQuad
                                    }
                                    
                                    ColorAnimation {
                                        target: card
                                        duration: 300
                                    }
                                }
                            }
                        }
                    ]
                    
                    Item {
                        id: frontContent
                        anchors.fill: parent
                        
                        Column {
                            anchors.centerIn: parent
                            spacing: 30
                            
                            Text {
                                text: "🎴"
                                font.pixelSize: 100
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                            
                            Text {
                                text: "卡片正面"
                                font.pixelSize: 28
                                font.bold: true
                                color: "white"
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                            
                            Text {
                                text: "点击翻转"
                                font.pixelSize: 16
                                color: "white"
                                opacity: 0.8
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                    }
                    
                    Item {
                        id: backContent
                        anchors.fill: parent
                        visible: false
                        transform: Rotation {
                            origin.x: card.width / 2
                            origin.y: card.height / 2
                            axis { x: 0; y: 1; z: 0 }
                            angle: 180
                        }
                        
                        Column {
                            anchors.centerIn: parent
                            spacing: 30
                            
                            Text {
                                text: "✅"
                                font.pixelSize: 100
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                            
                            Text {
                                text: "卡片背面"
                                font.pixelSize: 28
                                font.bold: true
                                color: "white"
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                            
                            Text {
                                text: "再次点击返回"
                                font.pixelSize: 16
                                color: "white"
                                opacity: 0.8
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            card.state = card.state === "front" ? "back" : "front"
                        }
                    }
                }
            }
        }
        
        // 8.3 面板展开示例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"
                
                Text {
                    text: "8.3 复杂状态转换"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    color: "#333"
                }
                
                Rectangle {
                    id: panel
                    width: 600
                    height: 400
                    color: "white"
                    radius: 15
                    anchors.centerIn: parent
                    
                    state: "collapsed"
                    
                    states: [
                        State {
                            name: "collapsed"
                            PropertyChanges {
                                target: panel
                                width: 100
                                height: 100
                            }
                            PropertyChanges {
                                target: contentArea
                                opacity: 0
                                scale: 0
                            }
                            PropertyChanges {
                                target: headerText
                                text: "+"
                                font.pixelSize: 48
                            }
                        },
                        State {
                            name: "expanded"
                            PropertyChanges {
                                target: panel
                                width: 600
                                height: 400
                            }
                            PropertyChanges {
                                target: contentArea
                                opacity: 1
                                scale: 1
                            }
                            PropertyChanges {
                                target: headerText
                                text: "面板"
                                font.pixelSize: 28
                            }
                        },
                        State {
                            name: "maximized"
                            PropertyChanges {
                                target: panel
                                width: 680
                                height: 580
                            }
                            PropertyChanges {
                                target: contentArea
                                opacity: 1
                                scale: 1.1
                            }
                            PropertyChanges {
                                target: headerText
                                text: "最大化"
                                font.pixelSize: 32
                            }
                        }
                    ]
                    
                    transitions: [
                        Transition {
                            from: "*"
                            to: "*"
                            
                            ParallelAnimation {
                                NumberAnimation {
                                    properties: "width,height,opacity,scale"
                                    duration: 500
                                    easing.type: Easing.InOutQuad
                                }
                                
                                NumberAnimation {
                                    target: headerText
                                    property: "font.pixelSize"
                                    duration: 500
                                    easing.type: Easing.InOutQuad
                                }
                            }
                        }
                    ]
                    
                    Rectangle {
                        id: header
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 60
                        color: "#2196F3"
                        radius: panel.radius
                        
                        Text {
                            id: headerText
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    Item {
                        id: contentArea
                        anchors.top: header.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        anchors.margins: 20
                        
                        Column {
                            anchors.fill: parent
                            spacing: 20
                            
                            Text {
                                text: "这是一个可扩展的面板"
                                font.pixelSize: 18
                                width: parent.width
                                wrapMode: Text.WordWrap
                            }
                            
                            Rectangle {
                                width: parent.width
                                height: 150
                                color: "#E3F2FD"
                                radius: 8
                                
                                Text {
                                    anchors.centerIn: parent
                                    text: "内容区域"
                                    font.pixelSize: 24
                                    color: "#1976D2"
                                }
                            }
                            
                            Row {
                                spacing: 15
                                anchors.horizontalCenter: parent.horizontalCenter
                                
                                Repeater {
                                    model: 3
                                    Rectangle {
                                        width: 80
                                        height: 80
                                        color: "#4CAF50"
                                        radius: 10
                                        
                                        Text {
                                            text: "项 " + (index + 1)
                                            anchors.centerIn: parent
                                            color: "white"
                                            font.pixelSize: 16
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (panel.state === "collapsed") {
                                panel.state = "expanded"
                            } else if (panel.state === "expanded") {
                                panel.state = "maximized"
                            } else {
                                panel.state = "collapsed"
                            }
                        }
                    }
                }
                
                Text {
                    text: "当前状态: " + panel.state + " (点击切换)"
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 50
                    font.pixelSize: 18
                    color: "#666"
                }
            }
        }
        
        // 8.4 when 属性示例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "white"
                
                Text {
                    text: "8.4 when 属性与状态"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    color: "#333"
                }
                
                Rectangle {
                    id: container
                    width: 600
                    height: 300
                    anchors.centerIn: parent
                    color: "#f5f5f5"
                    radius: 10
                    
                    Rectangle {
                        id: box
                        width: 100
                        height: 100
                        color: "#2196F3"
                        radius: 10
                        x: 20
                        y: 100
                        
                        Text {
                            text: "拖动我"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            id: dragArea
                            anchors.fill: parent
                            drag.target: parent
                            drag.axis: Drag.XAxis
                            drag.minimumX: 0
                            drag.maximumX: container.width - box.width
                        }
                        
                        states: [
                            State {
                                name: "left"
                                when: box.x < container.width / 3
                                PropertyChanges {
                                    target: box
                                    color: "#2196F3"
                                }
                                PropertyChanges {
                                    target: statusText2
                                    text: "左侧"
                                    color: "#2196F3"
                                }
                            },
                            State {
                                name: "center"
                                when: box.x >= container.width / 3 && box.x < container.width * 2 / 3
                                PropertyChanges {
                                    target: box
                                    color: "#FF9800"
                                }
                                PropertyChanges {
                                    target: statusText2
                                    text: "中间"
                                    color: "#FF9800"
                                }
                            },
                            State {
                                name: "right"
                                when: box.x >= container.width * 2 / 3
                                PropertyChanges {
                                    target: box
                                    color: "#4CAF50"
                                }
                                PropertyChanges {
                                    target: statusText2
                                    text: "右侧"
                                    color: "#4CAF50"
                                }
                            }
                        ]
                        
                        transitions: Transition {
                            ColorAnimation {
                                duration: 300
                            }
                        }
                    }
                    
                    Row {
                        anchors.top: parent.top
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 40
                        
                        Rectangle {
                            width: parent.width / 3
                            height: parent.height
                            color: "#E3F2FD"
                            
                            Text {
                                text: "左侧区域"
                                anchors.centerIn: parent
                                font.pixelSize: 14
                            }
                        }
                        
                        Rectangle {
                            width: parent.width / 3
                            height: parent.height
                            color: "#FFF3E0"
                            
                            Text {
                                text: "中间区域"
                                anchors.centerIn: parent
                                font.pixelSize: 14
                            }
                        }
                        
                        Rectangle {
                            width: parent.width / 3
                            height: parent.height
                            color: "#E8F5E9"
                            
                            Text {
                                text: "右侧区域"
                                anchors.centerIn: parent
                                font.pixelSize: 14
                            }
                        }
                    }
                }
                
                Text {
                    id: statusText2
                    text: "左侧"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.top: container.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.topMargin: 40
                    
                    Behavior on color {
                        ColorAnimation { duration: 300 }
                    }
                }
            }
        }
    }
    
    // 页面指示器
    PageIndicator {
        id: indicator
        count: swipeView.count
        currentIndex: swipeView.currentIndex
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 10
    }
    
    // 导航按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 20
        spacing: 10
        
        Button {
            text: "上一页"
            enabled: swipeView.currentIndex > 0
            onClicked: swipeView.currentIndex--
        }
        
        Button {
            text: "下一页"
            enabled: swipeView.currentIndex < swipeView.count - 1
            onClicked: swipeView.currentIndex++
        }
    }
}