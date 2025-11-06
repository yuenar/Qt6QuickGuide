/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   动画系统完整示例
 * 文件名:     AllAnimationExample.qml
 * 模块功能:   演示Qt Quick动画系统的各种功能和用法
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: rootWindow
    
    // 窗口属性
    visible: true
    width: 1200
    height: 800
    title: qsTr("第七章：动画系统完整示例")
    
    // 标签页切换
    TabBar {
        id: tabBar
        
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        
        TabButton { text: "7.1 属性动画" }
        TabButton { text: "7.2 Behavior" }
        TabButton { text: "7.3 顺序动画" }
        TabButton { text: "7.4 并行动画" }
        TabButton { text: "7.5 动画对比" }
        TabButton { text: "7.6 路径动画" }
        TabButton { text: "7.7 综合案例" }
    }
    
    StackLayout {
        anchors {
            top: tabBar.bottom
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        currentIndex: tabBar.currentIndex
        
        // 7.1 属性动画
        PropertyAnimationPage { }
        
        // 7.2 Behavior
        BehaviorAnimationPage { }
        
        // 7.3 顺序动画
        SequentialAnimationPage { }
        
        // 7.4 并行动画
        ParallelAnimationPage { }
        
        // 7.5 动画对比
        AnimationComparisonPage { }
        
        // 7.6 路径动画
        PathAnimationPage { }
        
        // 7.7 综合案例
        ComprehensivePage { }
    }
    
    // 属性动画页面组件
    component PropertyAnimationPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "#f5f5f5"
            
            Column {
                anchors.centerIn: parent
                spacing: 50
                
                // 基本属性动画
                AnimatedBox {
                    id: moveBox
                    
                    color: "#2196F3"
                    buttonText: "点击移动"
                    
                    PropertyAnimation {
                        id: moveAnimation
                        
                        target: moveBox
                        property: "x"
                        from: 0
                        to: 500
                        duration: 2000
                        easing.type: Easing.InOutQuad
                    }
                    
                    onClicked: {
                        if (moveAnimation.running) {
                            moveAnimation.stop()
                            x = 0
                        } else {
                            moveAnimation.start()
                        }
                    }
                }
                
                // 颜色动画
                AnimatedBox {
                    id: colorBox
                    
                    color: "#4CAF50"
                    buttonText: "点击变色"
                    
                    ColorAnimation {
                        id: colorAnimation
                        
                        target: colorBox
                        property: "color"
                        from: "#4CAF50"
                        to: "#F44336"
                        duration: 1000
                    }
                    
                    onClicked: colorAnimation.start()
                }
                
                // 旋转动画
                AnimatedBox {
                    id: rotationBox
                    
                    color: "#FF9800"
                    buttonText: "点击旋转"
                    
                    RotationAnimation {
                        id: rotationAnimation
                        
                        target: rotationBox
                        property: "rotation"
                        from: 0
                        to: 360
                        duration: 1000
                        direction: RotationAnimation.Clockwise
                    }
                    
                    onClicked: rotationAnimation.start()
                }
            }
        }
    }
    
    // Behavior动画页面组件
    component BehaviorAnimationPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "white"
            
            Column {
                anchors {
                    fill: parent
                    margins: 50
                }
                spacing: 40
                
                Text {
                    text: "Behavior 动画示例"
                    
                    font {
                        pixelSize: 28
                        bold: true
                    }
                }
                
                // 位置行为动画
                BehaviorFollowBox { }
                
                // 大小行为动画
                BehaviorSizeBox { }
                
                // 不透明度行为动画
                BehaviorOpacityRow { }
                
                // 颜色行为动画
                BehaviorColorBox { }
            }
        }
    }
    
    // 顺序动画页面组件
    component SequentialAnimationPage: Item {
        Rectangle {
            anchors.fill: parent
            color: "#f5f5f5"
            
            Rectangle {
                id: sequentialBox
                
                // 尺寸和位置
                width: 100
                height: 100
                x: 50
                y: 250
                
                // 外观
                color: "#2196F3"
                radius: 10
                
                Text {
                    anchors.centerIn: parent
                    text: "点击开始"
                    color: "white"
                    
                    font {
                        pixelSize: 14
                    }
                }
                
                SequentialAnimation {
                    id: sequenceAnimation
                    
                    running: false
                    
                    PropertyAnimation {
                        target: sequentialBox
                        property: "x"
                        to: 650
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }
                    
                    ColorAnimation {
                        target: sequentialBox
                        property: "color"
                        to: "#4CAF50"
                        duration: 500
                    }
                    
                    PropertyAnimation {
                        target: sequentialBox
                        property: "y"
                        to: 450
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }
                    
                    RotationAnimation {
                        target: sequentialBox
                        property: "rotation"
                        to: 360
                        duration: 800
                    }
                    
                    PropertyAnimation {
                        target: sequentialBox
                        property: "x"
                        to: 50
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }
                    
                    ParallelAnimation {
                        ColorAnimation {
                            target: sequentialBox
                            property: "color"
                            to: "#FF9800"
                            duration: 500
                        }
                        
                        PropertyAnimation {
                            target: sequentialBox
                            property: "y"
                            to: 250
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                    }
                    
                    ParallelAnimation {
                        PropertyAnimation {
                            target: sequentialBox
                            property: "rotation"
                            to: 0
                            duration: 500
                        }
                        
                        ColorAnimation {
                            target: sequentialBox
                            property: "color"
                            to: "#2196F3"
                            duration: 500
                        }
                    }
                    
                    onFinished: {
                        console.log("动画完成")
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    
                    onClicked: {
                        if (!sequenceAnimation.running) {
                            sequenceAnimation.start()
                        }
                    }
                }
            }
            
            // 控制按钮
            AnimationControlButtons {
                anchors {
                    bottom: parent.bottom
                    horizontalCenter: parent.horizontalCenter
                    bottomMargin: 30
                }
                
                animation: sequenceAnimation
                resetTarget: sequentialBox
            }
        }
    }
}import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    visible: true
    width: 1200
    height: 800
    title: qsTr("第七章：动画系统完整示例")
    
    // 标签页切换
    TabBar {
        id: tabBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        
        TabButton { text: "7.1 属性动画" }
        TabButton { text: "7.2 Behavior" }
        TabButton { text: "7.3 顺序动画" }
        TabButton { text: "7.4 并行动画" }
        TabButton { text: "7.5 动画对比" }
        TabButton { text: "7.6 路径动画" }
        TabButton { text: "7.7 综合案例" }
    }
    
    StackLayout {
        anchors.top: tabBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        currentIndex: tabBar.currentIndex
        
        // 7.1 属性动画
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"
                
                Column {
                    anchors.centerIn: parent
                    spacing: 50
                    
                    // 基本属性动画
                    Rectangle {
                        id: box1
                        width: 100
                        height: 100
                        color: "#2196F3"
                        radius: 10
                        
                        PropertyAnimation {
                            id: moveAnimation
                            target: box1
                            property: "x"
                            from: 0
                            to: 500
                            duration: 2000
                            easing.type: Easing.InOutQuad
                        }
                        
                        Text {
                            text: "点击移动"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (moveAnimation.running) {
                                    moveAnimation.stop()
                                    box1.x = 0
                                } else {
                                    moveAnimation.start()
                                }
                            }
                        }
                    }
                    
                    // 颜色动画
                    Rectangle {
                        id: box2
                        width: 100
                        height: 100
                        color: "#4CAF50"
                        radius: 10
                        
                        ColorAnimation {
                            id: colorAnimation
                            target: box2
                            property: "color"
                            from: "#4CAF50"
                            to: "#F44336"
                            duration: 1000
                        }
                        
                        Text {
                            text: "点击变色"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: colorAnimation.start()
                        }
                    }
                    
                    // 旋转动画
                    Rectangle {
                        id: box3
                        width: 100
                        height: 100
                        color: "#FF9800"
                        radius: 10
                        
                        RotationAnimation {
                            id: rotationAnimation
                            target: box3
                            property: "rotation"
                            from: 0
                            to: 360
                            duration: 1000
                            direction: RotationAnimation.Clockwise
                        }
                        
                        Text {
                            text: "点击旋转"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: rotationAnimation.start()
                        }
                    }
                }
            }
        }
        
        // 7.2 Behavior
        Item {
            Rectangle {
                anchors.fill: parent
                color: "white"
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 50
                    spacing: 40
                    
                    Text {
                        text: "Behavior 动画示例"
                        font.pixelSize: 28
                        font.bold: true
                    }
                    
                    // 位置行为动画
                    Rectangle {
                        id: positionBox
                        width: 80
                        height: 80
                        color: "#2196F3"
                        radius: 10
                        x: 0
                        
                        Behavior on x {
                            NumberAnimation {
                                duration: 500
                                easing.type: Easing.OutBack
                            }
                        }
                        
                        Text {
                            text: "跟随"
                            anchors.centerIn: parent
                            color: "white"
                        }
                    }
                    
                    Rectangle {
                        width: 700
                        height: 100
                        color: "#f0f0f0"
                        radius: 10
                        
                        Text {
                            text: "在此区域点击"
                            anchors.centerIn: parent
                            color: "#999"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: function(mouse) {
                                positionBox.x = mouse.x - positionBox.width / 2
                            }
                        }
                    }
                    
                    // 大小行为动画
                    Rectangle {
                        id: sizeBox
                        width: 100
                        height: 100
                        color: "#4CAF50"
                        radius: 10
                        
                        property bool enlarged: false
                        
                        Behavior on width {
                            NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }
                        }
                        
                        Behavior on height {
                            NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }
                        }
                        
                        Text {
                            text: parent.enlarged ? "缩小" : "放大"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                parent.enlarged = !parent.enlarged
                                parent.width = parent.enlarged ? 150 : 100
                                parent.height = parent.enlarged ? 150 : 100
                            }
                        }
                    }
                    
                    // 不透明度行为动画
                    Row {
                        spacing: 20
                        
                        Repeater {
                            model: 5
                            
                            Rectangle {
                                width: 60
                                height: 60
                                color: "#FF9800"
                                radius: 30
                                opacity: mouseArea.containsMouse ? 1.0 : 0.3
                                
                                Behavior on opacity {
                                    NumberAnimation { duration: 200 }
                                }
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.pixelSize: 20
                                    font.bold: true
                                }
                                
                                MouseArea {
                                    id: mouseArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                }
                            }
                        }
                    }
                    
                    // 颜色行为动画
                    Rectangle {
                        id: colorBox
                        width: 200
                        height: 80
                        color: "#9C27B0"
                        radius: 10
                        
                        Behavior on color {
                            ColorAnimation { duration: 500 }
                        }
                        
                        Text {
                            text: "悬停变色"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: parent.color = "#E91E63"
                            onExited: parent.color = "#9C27B0"
                        }
                    }
                }
            }
        }
        
        // 7.3 顺序动画
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"
                
                Rectangle {
                    id: animatedBox
                    width: 100
                    height: 100
                    color: "#2196F3"
                    radius: 10
                    x: 50
                    y: 250
                    
                    Text {
                        text: "点击开始"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    SequentialAnimation {
                        id: sequenceAnim
                        running: false
                        
                        PropertyAnimation {
                            target: animatedBox
                            property: "x"
                            to: 650
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        ColorAnimation {
                            target: animatedBox
                            property: "color"
                            to: "#4CAF50"
                            duration: 500
                        }
                        
                        PropertyAnimation {
                            target: animatedBox
                            property: "y"
                            to: 450
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        RotationAnimation {
                            target: animatedBox
                            property: "rotation"
                            to: 360
                            duration: 800
                        }
                        
                        PropertyAnimation {
                            target: animatedBox
                            property: "x"
                            to: 50
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        ParallelAnimation {
                            ColorAnimation {
                                target: animatedBox
                                property: "color"
                                to: "#FF9800"
                                duration: 500
                            }
                            
                            PropertyAnimation {
                                target: animatedBox
                                property: "y"
                                to: 250
                                duration: 1000
                                easing.type: Easing.InOutQuad
                            }
                        }
                        
                        ParallelAnimation {
                            PropertyAnimation {
                                target: animatedBox
                                property: "rotation"
                                to: 0
                                duration: 500
                            }
                            
                            ColorAnimation {
                                target: animatedBox
                                property: "color"
                                to: "#2196F3"
                                duration: 500
                            }
                        }
                        
                        onFinished: {
                            console.log("动画完成")
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (!sequenceAnim.running) {
                                sequenceAnim.start()
                            }
                        }
                    }
                }
                
                // 控制按钮
                Row {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 30
                    spacing: 15
                    
                    Rectangle {
                        width: 100
                        height: 40
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "开始"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: sequenceAnim.start()
                        }
                    }
                    
                    Rectangle {
                        width: 100
                        height: 40
                        color: "#FF9800"
                        radius: 5
                        
                        Text {
                            text: sequenceAnim.paused ? "继续" : "暂停"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: sequenceAnim.paused = !sequenceAnim.paused
                        }
                    }
                    
                    Rectangle {
                        width: 100
                        height: 40
                        color: "#F44336"
                        radius: 5
                        
                        Text {
                            text: "停止"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                sequenceAnim.stop()
                                animatedBox.x = 50
                                animatedBox.y = 250
                                animatedBox.rotation = 0
                                animatedBox.color = "#2196F3"
                            }
                        }
                    }
                }
            }
        }
        
        // 7.4 并行动画
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#212121"
                
                Rectangle {
                    id: parallBox
                    width: 120
                    height: 120
                    color: "#2196F3"
                    radius: 10
                    anchors.centerIn: parent
                    
                    Text {
                        text: "并行动画"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    ParallelAnimation {
                        id: parallelAnim
                        
                        PropertyAnimation {
                            target: parallBox
                            property: "scale"
                            from: 1.0
                            to: 1.5
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        RotationAnimation {
                            target: parallBox
                            property: "rotation"
                            from: 0
                            to: 360
                            duration: 1000
                        }
                        
                        ColorAnimation {
                            target: parallBox
                            property: "color"
                            from: "#2196F3"
                            to: "#E91E63"
                            duration: 1000
                        }
                        
                        SequentialAnimation {
                            PropertyAnimation {
                                target: parallBox
                                property: "opacity"
                                from: 1.0
                                to: 0.5
                                duration: 500
                            }
                            
                            PropertyAnimation {
                                target: parallBox
                                property: "opacity"
                                from: 0.5
                                to: 1.0
                                duration: 500
                                easing.type: Easing.InOutQuad
                            }
                        }
                        
                        onFinished: {
                            reverseAnim.start()
                        }
                    }
                    
                    ParallelAnimation {
                        id: reverseAnim
                        
                        PropertyAnimation {
                            target: parallBox
                            property: "scale"
                            to: 1.0
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        RotationAnimation {
                            target: parallBox
                            property: "rotation"
                            to: 0
                            duration: 1000
                        }
                        
                        ColorAnimation {
                            target: parallBox
                            property: "color"
                            to: "#2196F3"
                            duration: 1000
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (!parallelAnim.running && !reverseAnim.running) {
                                parallelAnim.start()
                            }
                        }
                    }
                }
            }
        }
        
        // 7.5 动画对比
        Item {
            Rectangle {
                anchors.fill: parent
                color: "white"
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 40
                    spacing: 50
                    
                    Text {
                        text: "动画类型对比"
                        font.pixelSize: 24
                        font.bold: true
                    }
                    
                    // NumberAnimation
                    Column {
                        spacing: 15
                        
                        Text {
                            text: "NumberAnimation(标准动画)"
                            font.pixelSize: 16
                        }
                        
                        Rectangle {
                            width: 720
                            height: 80
                            color: "#f0f0f0"
                            radius: 8
                            
                            Rectangle {
                                id: numberBox
                                width: 60
                                height: 60
                                color: "#2196F3"
                                radius: 5
                                y: 10
                                
                                Behavior on x {
                                    NumberAnimation {
                                        duration: 500
                                        easing.type: Easing.InOutQuad
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: function(mouse) {
                                    numberBox.x = mouse.x - numberBox.width / 2
                                }
                            }
                        }
                    }
                    
                    // SmoothedAnimation
                    Column {
                        spacing: 15
                        
                        Text {
                            text: "SmoothedAnimation(平滑跟随)"
                            font.pixelSize: 16
                        }
                        
                        Rectangle {
                            width: 720
                            height: 80
                            color: "#f0f0f0"
                            radius: 8
                            
                            Rectangle {
                                id: smoothBox
                                width: 60
                                height: 60
                                color: "#4CAF50"
                                radius: 5
                                y: 10
                                
                                Behavior on x {
                                    SmoothedAnimation {
                                        velocity: 400
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: function(mouse) {
                                    smoothBox.x = mouse.x - smoothBox.width / 2
                                }
                            }
                        }
                    }
                    
                    // SpringAnimation
                    Column {
                        spacing: 15
                        
                        Text {
                            text: "SpringAnimation(弹簧效果)"
                            font.pixelSize: 16
                        }
                        
                        Rectangle {
                            width: 720
                            height: 80
                            color: "#f0f0f0"
                            radius: 8
                            
                            Rectangle {
                                id: springBox
                                width: 60
                                height: 60
                                color: "#FF9800"
                                radius: 5
                                y: 10
                                
                                Behavior on x {
                                    SpringAnimation {
                                        spring: 2
                                        damping: 0.2
                                        epsilon: 0.25
                                    }
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: function(mouse) {
                                    springBox.x = mouse.x - springBox.width / 2
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 720
                        height: 120
                        color: "#E3F2FD"
                        radius: 8
                        
                        Column {
                            anchors.fill: parent
                            anchors.margins: 15
                            spacing: 5
                            
                            Text {
                                text: "使用说明:"
                                font.pixelSize: 14
                                font.bold: true
                            }
                            
                            Text {
                                text: "• NumberAnimation:固定时长,适合简单动画"
                                font.pixelSize: 12
                                width: parent.width
                                wrapMode: Text.WordWrap
                            }
                            
                            Text {
                                text: "• SmoothedAnimation:恒定速度,适合跟随鼠标"
                                font.pixelSize: 12
                                width: parent.width
                                wrapMode: Text.WordWrap
                            }
                            
                            Text {
                                text: "• SpringAnimation:弹性效果,更自然的物理运动"
                                font.pixelSize: 12
                                width: parent.width
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }
        }
        
        // 7.6 路径动画
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#f5f5f5"
                
                Canvas {
                    anchors.fill: parent
                    
                    onPaint: {
                        var ctx = getContext("2d")
                        ctx.strokeStyle = "#e0e0e0"
                        ctx.lineWidth = 2
                        ctx.setLineDash([5, 5])
                        
                        ctx.beginPath()
                        ctx.moveTo(100, 500)
                        ctx.bezierCurveTo(100, 200, 700, 200, 700, 500)
                        ctx.stroke()
                    }
                }
                
                Rectangle {
                    id: pathBox
                    width: 60
                    height: 60
                    color: "#2196F3"
                    radius: 30
                    
                    Text {
                        text: "🚀"
                        anchors.centerIn: parent
                        font.pixelSize: 32
                    }
                    
                    PathAnimation {
                        id: pathAnim
                        target: pathBox
                        duration: 3000
                        easing.type: Easing.InOutQuad
                        
                        orientation: PathAnimation.RightFirst
                        anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
                        
                        path: Path {
                            startX: 100
                            startY: 500
                            
                            PathCubic {
                                x: 700
                                y: 500
                                control1X: 100
                                control1Y: 200
                                control2X: 700
                                control2Y: 200
                            }
                        }
                    }
                    
                    SequentialAnimation {
                        id: loopAnim
                        loops: Animation.Infinite
                        
                        PathAnimation {
                            target: pathBox
                            duration: 3000
                            easing.type: Easing.InOutQuad
                            orientation: PathAnimation.RightFirst
                            anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
                            
                            path: Path {
                                startX: 100
                                startY: 500
                                
                                PathCubic {
                                    x: 700
                                    y: 500
                                    control1X: 100
                                    control1Y: 200
                                    control2X: 700
                                    control2Y: 200
                                }
                            }
                        }
                        
                        PathAnimation {
                            target: pathBox
                            duration: 3000
                            easing.type: Easing.InOutQuad
                            orientation: PathAnimation.RightFirst
                            anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
                            
                            path: Path {
                                startX: 700
                                startY: 500
                                
                                PathCubic {
                                    x: 100
                                    y: 500
                                    control1X: 700
                                    control1Y: 200
                                    control2X: 100
                                    control2Y: 200
                                }
                            }
                        }
                    }
                }
                
                Row {
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.topMargin: 30
                    spacing: 15
                    
                    Rectangle {
                        width: 120
                        height: 45
                        color: "#4CAF50"
                        radius: 8
                        
                        Text {
                            text: "单次动画"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 14
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                loopAnim.stop()
                                pathBox.x = 100
                                pathBox.y = 500
                                pathAnim.start()
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 120
                        height: 45
                        color: "#2196F3"
                        radius: 8
                        
                        Text {
                            text: "循环动画"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 14
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                pathAnim.stop()
                                pathBox.x = 100
                                pathBox.y = 500
                                loopAnim.start()
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 120
                        height: 45
                        color: "#F44336"
                        radius: 8
                        
                        Text {
                            text: "停止"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 14
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                pathAnim.stop()
                                loopAnim.stop()
                                pathBox.x = 100
                                pathBox.y = 500
                            }
                        }
                    }
                }
            }
        }
        
        // 7.7 综合案例
        Item {
            Rectangle {
                anchors.fill: parent
                color: "#212121"
                
                // 加载动画
                Item {
                    id: loadingAnimation
                    anchors.centerIn: parent
                    width: 200
                    height: 200
                    visible: true
                    
                    Repeater {
                        model: 8
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#2196F3"
                            x: 90
                            y: 10
                            
                            transform: Rotation {
                                origin.x: 10
                                origin.y: 90
                                angle: index * 45
                            }
                            
                            SequentialAnimation on opacity {
                                loops: Animation.Infinite
                                
                                PauseAnimation {
                                    duration: index * 100
                                }
                                
                                NumberAnimation {
                                    from: 0.2
                                    to: 1.0
                                    duration: 800
                                }
                                
                                NumberAnimation {
                                    from: 1.0
                                    to: 0.2
                                    duration: 800
                                }
                            }
                        }
                    }
                }
                
                // 脉冲动画
                Rectangle {
                    id: pulseCircle
                    width: 100
                    height: 100
                    radius: 50
                    color: "transparent"
                    border.color: "#4CAF50"
                    border.width: 3
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: -200
                    
                    SequentialAnimation on scale {
                        loops: Animation.Infinite
                        
                        NumberAnimation {
                            from: 1.0
                            to: 1.3
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                        
                        NumberAnimation {
                            from: 1.3
                            to: 1.0
                            duration: 1000
                            easing.type: Easing.InOutQuad
                        }
                    }
                    
                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        
                        NumberAnimation {
                            from: 1.0
                            to: 0.3
                            duration: 1000
                        }
                        
                        NumberAnimation {
                            from: 0.3
                            to: 1.0
                            duration: 1000
                        }
                    }
                    
                    Text {
                        text: "Pulse"
                        anchors.centerIn: parent
                        color: "#4CAF50"
                        font.pixelSize: 16
                    }
                }
                
                // 按钮点击效果
                Rectangle {
                    id: clickButton
                    width: 150
                    height: 50
                    color: "#FF9800"
                    radius: 25
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: 200
                    
                    Text {
                        text: "点击我"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    SequentialAnimation {
                        id: clickAnim
                        
                        ParallelAnimation {
                            NumberAnimation {
                                target: clickButton
                                property: "scale"
                                to: 0.9
                                duration: 100
                            }
                            
                            ColorAnimation {
                                target: clickButton
                                property: "color"
                                to: "#F57C00"
                                duration: 100
                            }
                        }
                        
                        ParallelAnimation {
                            NumberAnimation {
                                target: clickButton
                                property: "scale"
                                to: 1.0
                                duration: 100
                            }
                            
                            ColorAnimation {
                                target: clickButton
                                property: "color"
                                to: "#FF9800"
                                duration: 100
                            }
                        }
                    }
                    
                    Item {
                        id: rippleContainer
                        anchors.fill: parent
                        clip: true
                        
                        Rectangle {
                            id: ripple
                            width: 0
                            height: 0
                            radius: width / 2
                            color: "#40FFFFFF"
                            visible: false
                            
                            PropertyAnimation {
                                id: rippleAnim
                                target: ripple
                                properties: "width,height"
                                to: clickButton.width * 2.5
                                duration: 600
                                easing.type: Easing.OutQuad
                                
                                onStarted: {
                                    ripple.visible = true
                                }
                                
                                onFinished: {
                                    ripple.width = 0
                                    ripple.height = 0
                                    ripple.visible = false
                                }
                            }
                            
                            NumberAnimation {
                                id: rippleFade
                                target: ripple
                                property: "opacity"
                                from: 1.0
                                to: 0.0
                                duration: 600
                            }
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: function(mouse) {
                            clickAnim.start()
                            
                            ripple.x = mouse.x - ripple.width / 2
                            ripple.y = mouse.y - ripple.height / 2
                            rippleAnim.start()
                            rippleFade.start()
                        }
                    }
                }
            }
        }
    }
}