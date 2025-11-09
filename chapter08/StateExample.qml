
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   状态和转换示例
 * 文件名:     StateExample.qml
 * 模块功能:   演示Qt Quick状态管理和转换动画
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    // 窗口基本属性
    width: 1200
    height: 800
    visible: true
    title: qsTr("第八章：状态和转换示例")
    color: "#f5f5f5"

    // 主内容区域 - 使用SwipeView实现页面滑动切换
    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0

        // 8.1 红绿灯状态管理示例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"

                // 页面标题
                Text {
                    text: "8.1 红绿灯状态管理"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    color: "#333"
                }

                // 红绿灯主体
                Rectangle {
                    id: trafficLight
                    width: 120
                    height: 320
                    color: "#333"
                    radius: 15
                    anchors.centerIn: parent

                    state: "red"  // 初始状态为红灯

                    // 状态定义 - 定义红绿灯的三种状态
                    states: [
                        // 红灯状态
                        State {
                            name: "red"
                            // 红灯亮起，其他灯暗淡
                            PropertyChanges {
                                target: redLight
                                color: "#F44336"  // 红色
                                scale: 1.2        // 放大突出
                            }
                            PropertyChanges {
                                target: yellowLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            PropertyChanges {
                                target: greenLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            PropertyChanges {
                                target: statusText
                                text: "停止"
                                color: "#F44336"
                            }
                        },
                        // 黄灯状态
                        State {
                            name: "yellow"
                            PropertyChanges {
                                target: redLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            // 黄灯亮起
                            PropertyChanges {
                                target: yellowLight
                                color: "#FFEB3B"  // 黄色
                                scale: 1.2        // 放大突出
                            }
                            PropertyChanges {
                                target: greenLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            PropertyChanges {
                                target: statusText
                                text: "准备"
                                color: "#FFEB3B"
                            }
                        },
                        // 绿灯状态
                        State {
                            name: "green"
                            PropertyChanges {
                                target: redLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            PropertyChanges {
                                target: yellowLight
                                color: "#666"     // 暗淡
                                scale: 1.0
                            }
                            // 绿灯亮起
                            PropertyChanges {
                                target: greenLight
                                color: "#4CAF50"  // 绿色
                                scale: 1.2        // 放大突出
                            }
                            PropertyChanges {
                                target: statusText
                                text: "通行"
                                color: "#4CAF50"
                            }
                        }
                    ]

                    // 三个灯的垂直布局
                    Column {
                        anchors.centerIn: parent
                        spacing: 20

                        // 红灯
                        Rectangle {
                            id: redLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"  // 默认暗淡颜色
                            anchors.horizontalCenter: parent.horizontalCenter

                            // 颜色变化动画
                            Behavior on color {
                                ColorAnimation {
                                    duration: 300
                                }
                            }

                            // 缩放变化动画
                            Behavior on scale {
                                NumberAnimation {
                                    duration: 300
                                }
                            }
                        }

                        // 黄灯
                        Rectangle {
                            id: yellowLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"  // 默认暗淡颜色
                            anchors.horizontalCenter: parent.horizontalCenter

                            // 颜色变化动画
                            Behavior on color {
                                ColorAnimation {
                                    duration: 300
                                }
                            }

                            // 缩放变化动画
                            Behavior on scale {
                                NumberAnimation {
                                    duration: 300
                                }
                            }
                        }

                        // 绿灯
                        Rectangle {
                            id: greenLight
                            width: 80
                            height: 80
                            radius: 40
                            color: "#666"  // 默认暗淡颜色
                            anchors.horizontalCenter: parent.horizontalCenter

                            // 颜色变化动画
                            Behavior on color {
                                ColorAnimation {
                                    duration: 300
                                }
                            }

                            // 缩放变化动画
                            Behavior on scale {
                                NumberAnimation {
                                    duration: 300
                                }
                            }
                        }
                    }

                    // 自动切换定时器
                    Timer {
                        interval: 2000    // 2秒间隔
                        running: true     // 自动运行
                        repeat: true      // 重复执行
                        onTriggered: {
                            // 按照红->绿->黄->红的顺序循环切换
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

                // 状态显示文本
                Text {
                    id: statusText
                    text: "停止"
                    font.pixelSize: 36
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: trafficLight.bottom
                    anchors.topMargin: 30

                    // 文本颜色变化动画
                    Behavior on color {
                        ColorAnimation {
                            duration: 300
                        }
                    }
                }

                // 手动控制按钮
                Row {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 50
                    spacing: 15

                    // 红灯按钮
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

                    // 黄灯按钮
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

                    // 绿灯按钮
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
                            PropertyChanges {
                                target: card
                                rotation: 0
                                color: "#2196F3"
                            }
                            PropertyChanges {
                                target: frontContent
                                visible: true
                            }
                            PropertyChanges {
                                target: backContent
                                visible: false
                            }
                        },
                        State {
                            name: "back"
                            PropertyChanges {
                                target: card
                                rotation: 180
                                color: "#4CAF50"
                            }
                            PropertyChanges {
                                target: frontContent
                                visible: false
                            }
                            PropertyChanges {
                                target: backContent
                                visible: true
                            }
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
                            axis {
                                x: 0
                                y: 1
                                z: 0
                            }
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
                                when: box.x >= container.width / 3
                                      && box.x < container.width * 2 / 3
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
                        ColorAnimation {
                            duration: 300
                        }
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
