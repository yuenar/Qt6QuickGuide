import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 1000
    height: 700
    title: "Layer效果示例"

    property string currentEffect: "shadow"
    property bool layerEnabled: true
    
    function getEffectName() {
        switch (currentEffect) {
        case "shadow":
            return "阴影效果"
        case "glow":
            return "发光效果"
        case "blur":
            return "模糊效果"
        case "colorize":
            return "着色效果"
        default:
            return "特殊效果"
        }
    }

    // 背景
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: "#ECF0F1"
            }
            GradientStop {
                position: 1.0
                color: "#BDC3C7"
            }
        }
    }

    // 标题
    Text {
        text: "Layer效果演示"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "#2C3E50"
        style: Text.Outline
        styleColor: "white"
    }

    // 主要展示区域
    Row {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 20
        spacing: 80

        // 普通渲染示例
        Column {
            spacing: 15

            Text {
                text: "普通渲染"
                font.pixelSize: 18
                font.bold: true
                color: "#2C3E50"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Rectangle {
                width: 250
                height: 200
                color: "#3498DB"
                radius: 15
                border.color: "#2980B9"
                border.width: 2

                Text {
                    anchors.centerIn: parent
                    text: "普通矩形\n无特殊效果"
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                }

                // 装饰元素
                Row {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 15
                    spacing: 10

                    Repeater {
                        model: 5
                        Rectangle {
                            width: 25
                            height: 25
                            radius: 12.5
                            color: ["#E74C3C", "#F39C12", "#2ECC71", "#9B59B6", "#E67E22"][index]
                        }
                    }
                }
            }
        }

        // Layer效果示例
        Column {
            spacing: 15

            Text {
                text: "Layer + " + getEffectName()
                font.pixelSize: 18
                font.bold: true
                color: "#2C3E50"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Rectangle {
                id: layerContainer
                width: 250
                height: 200
                color: "#3498DB"
                radius: 15
                border.color: "#2980B9"
                border.width: 2

                // Layer效果模拟
                layer.enabled: layerEnabled

                Text {
                    anchors.centerIn: parent
                    text: "Layer矩形\n" + getEffectName()
                    color: "white"
                    font.pixelSize: 16
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                }

                // 装饰元素
                Row {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 15
                    spacing: 10

                    Repeater {
                        model: 5
                        Rectangle {
                            width: 25
                            height: 25
                            radius: 12.5
                            color: ["#E74C3C", "#F39C12", "#2ECC71", "#9B59B6", "#E67E22"][index]
                        }
                    }
                }

                // 阴影效果模拟 - 超明显的多层阴影
                Repeater {
                    model: currentEffect === "shadow" && layerEnabled ? 8 : 0
                    Rectangle {
                        anchors.fill: parent
                        anchors.topMargin: 5 + index * 6
                        anchors.leftMargin: 5 + index * 6
                        color: getShadowColor(index)
                        radius: parent.radius
                        opacity: 0.9 - index * 0.08
                        z: -10 - index
                        
                        function getShadowColor(layerIndex) {
                            var colors = ["#000000", "#1A1A1A", "#333333", "#4D4D4D", "#666666", "#808080", "#999999", "#B3B3B3"]
                            return colors[layerIndex]
                        }
                        
                        Behavior on opacity {
                            NumberAnimation { duration: 300 }
                        }
                        
                        // 添加轻微的摆动效果
                        SequentialAnimation on anchors.topMargin {
                            loops: Animation.Infinite
                            running: currentEffect === "shadow" && layerEnabled
                            NumberAnimation { 
                                to: (5 + index * 6) + 2
                                duration: 2000 + index * 300
                                easing.type: Easing.InOutSine
                            }
                            NumberAnimation { 
                                to: 5 + index * 6
                                duration: 2000 + index * 300
                                easing.type: Easing.InOutSine
                            }
                        }
                    }
                }

                // 发光效果模拟 - 彩虹发光
                Repeater {
                    model: currentEffect === "glow" && layerEnabled ? 8 : 0
                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width + (index + 1) * 25
                        height: parent.height + (index + 1) * 25
                        color: "transparent"
                        border.color: getGlowColor(index)
                        border.width: 12 - index * 1.2
                        radius: parent.radius + (index + 1) * 12
                        opacity: 1.0 - index * 0.1
                        z: -10 - index
                        
                        function getGlowColor(layerIndex) {
                            var colors = ["#FF0080", "#FF4000", "#FF8000", "#FFFF00", "#80FF00", "#00FF80", "#0080FF", "#8000FF"]
                            return colors[layerIndex % colors.length]
                        }
                        
                        Behavior on opacity {
                            NumberAnimation { duration: 300 }
                        }
                        
                        // 添加动态脉冲效果
                        SequentialAnimation on border.width {
                            loops: Animation.Infinite
                            running: currentEffect === "glow" && layerEnabled
                            NumberAnimation { 
                                to: (12 - index * 1.2) * 1.3
                                duration: 1000 + index * 200
                                easing.type: Easing.InOutSine
                            }
                            NumberAnimation { 
                                to: 12 - index * 1.2
                                duration: 1000 + index * 200
                                easing.type: Easing.InOutSine
                            }
                        }
                    }
                }

                // 模糊效果模拟 - 超强彩色模糊
                Repeater {
                    model: currentEffect === "blur" && layerEnabled ? 10 : 0
                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width + index * 8
                        height: parent.height + index * 8
                        color: getBlurColor(index)
                        radius: parent.radius + index * 4
                        opacity: 0.7 - index * 0.05
                        z: -10 - index
                        
                        function getBlurColor(layerIndex) {
                            var baseColor = "#3498DB"
                            var colors = [
                                "#3498DB", "#5DADE2", "#85C1E9", "#AED6F1", "#D6EAF8",
                                "#E8F6F3", "#D5F4E6", "#82E0AA", "#58D68D", "#2ECC71"
                            ]
                            return colors[layerIndex % colors.length]
                        }
                        
                        Behavior on opacity {
                            NumberAnimation { duration: 300 }
                        }
                        
                        // 添加缩放脉冲效果
                        SequentialAnimation on scale {
                            loops: Animation.Infinite
                            running: currentEffect === "blur" && layerEnabled
                            NumberAnimation { 
                                to: 1.1
                                duration: 1500 + index * 100
                                easing.type: Easing.InOutSine
                            }
                            NumberAnimation { 
                                to: 1.0
                                duration: 1500 + index * 100
                                easing.type: Easing.InOutSine
                            }
                        }
                    }
                }

                // 着色效果模拟 - 强烈渐变着色
                Rectangle {
                    anchors.fill: parent
                    radius: parent.radius
                    opacity: currentEffect === "colorize" && layerEnabled ? 0.8 : 0
                    z: 1
                    
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#E74C3C" }
                        GradientStop { position: 0.3; color: "#F39C12" }
                        GradientStop { position: 0.6; color: "#E67E22" }
                        GradientStop { position: 1.0; color: "#8E44AD" }
                    }

                    Behavior on opacity {
                        NumberAnimation { duration: 300 }
                    }
                }
            }
        }
    }

    // 交互式演示区域 - 增强效果展示
        Rectangle {
            id: interactiveDemo
            width: 400
            height: 180
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 120
            color: "#9B59B6"
            radius: 20

            layer.enabled: true

            // 动画透明度
            property real animatedOpacity: 1.0
            opacity: animatedOpacity

            Text {
                anchors.centerIn: parent
                text: "点击我切换透明度\n(Layer + 动画演示)\n当前效果: " + getEffectName()
                color: "white"
                font.pixelSize: 16
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    interactiveDemo.animatedOpacity = interactiveDemo.animatedOpacity === 1.0 ? 0.3 : 1.0
                }
            }

            Behavior on animatedOpacity {
                NumberAnimation {
                    duration: 800
                    easing.type: Easing.InOutQuad
                }
            }

            // 移动的装饰元素
            Rectangle {
                id: movingDot
                width: 25
                height: 25
                radius: 12.5
                color: "#F1C40F"
                y: parent.height / 2 - height / 2

                SequentialAnimation on x {
                    loops: Animation.Infinite
                    NumberAnimation {
                        to: interactiveDemo.width - movingDot.width
                        duration: 2000
                        easing.type: Easing.InOutQuad
                    }
                    NumberAnimation {
                        to: 0
                        duration: 2000
                        easing.type: Easing.InOutQuad
                    }
                }
            }
            
            // 为交互演示区域也添加当前效果
            // 阴影效果
            Repeater {
                model: currentEffect === "shadow" && layerEnabled ? 3 : 0
                Rectangle {
                    anchors.fill: parent
                    anchors.topMargin: 6 + index * 3
                    anchors.leftMargin: 6 + index * 3
                    color: "#000000"
                    radius: parent.radius
                    opacity: 0.6 - index * 0.15
                    z: -5 - index
                }
            }

            // 发光效果 - 彩虹发光
            Repeater {
                model: currentEffect === "glow" && layerEnabled ? 6 : 0
                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width + (index + 1) * 20
                    height: parent.height + (index + 1) * 20
                    color: "transparent"
                    border.color: getDemoGlowColor(index)
                    border.width: 8 - index
                    radius: parent.radius + (index + 1) * 10
                    opacity: 0.9 - index * 0.12
                    z: -5 - index
                    
                    function getDemoGlowColor(layerIndex) {
                        var colors = ["#FF1493", "#FF4500", "#FFD700", "#00FF7F", "#00BFFF", "#9370DB"]
                        return colors[layerIndex % colors.length]
                    }
                    
                    // 动态脉冲
                    SequentialAnimation on border.width {
                        loops: Animation.Infinite
                        running: currentEffect === "glow" && layerEnabled
                        NumberAnimation { 
                            to: (8 - index) * 1.5
                            duration: 800 + index * 150
                            easing.type: Easing.InOutSine
                        }
                        NumberAnimation { 
                            to: 8 - index
                            duration: 800 + index * 150
                            easing.type: Easing.InOutSine
                        }
                    }
                }
            }

            // 模糊效果
            Repeater {
                model: currentEffect === "blur" && layerEnabled ? 5 : 0
                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width + index * 4
                    height: parent.height + index * 4
                    color: parent.color
                    radius: parent.radius + index * 2
                    opacity: 0.4 - index * 0.06
                    z: -5 - index
                }
            }

            // 着色效果
            Rectangle {
                anchors.fill: parent
                radius: parent.radius
                opacity: currentEffect === "colorize" && layerEnabled ? 0.6 : 0
                z: 1
                
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#E74C3C" }
                    GradientStop { position: 0.5; color: "#F39C12" }
                    GradientStop { position: 1.0; color: "#2ECC71" }
                }

                Behavior on opacity {
                    NumberAnimation { duration: 300 }
                }
            }
        }

    // 控制面板
    Column {
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 30
        spacing: 20

        Text {
            text: "Layer效果控制"
            font.pixelSize: 18
            font.bold: true
            color: "#2C3E50"
        }

        // Layer开关
        Column {
            spacing: 10

            Text {
                text: "Layer状态:"
                font.pixelSize: 14
                color: "#34495E"
            }

            Row {
                spacing: 10

                Button {
                    text: "启用Layer"
                    enabled: !layerEnabled
                    onClicked: {
                        layerEnabled = true
                        console.log("Layer已启用")
                    }
                }

                Button {
                    text: "禁用Layer"
                    enabled: layerEnabled
                    onClicked: {
                        layerEnabled = false
                        console.log("Layer已禁用")
                    }
                }
            }
        }

        // 效果类型选择
        Column {
            spacing: 10

            Text {
                text: "效果类型:"
                font.pixelSize: 14
                color: "#34495E"
            }

            Column {
                spacing: 5

                Button {
                    text: "阴影效果"
                    width: 120
                    highlighted: currentEffect === "shadow"
                    onClicked: {
                        currentEffect = "shadow"
                        console.log("切换到阴影效果")
                    }
                }

                Button {
                    text: "发光效果"
                    width: 120
                    highlighted: currentEffect === "glow"
                    onClicked: {
                        currentEffect = "glow"
                        console.log("切换到发光效果")
                    }
                }

                Button {
                    text: "模糊效果"
                    width: 120
                    highlighted: currentEffect === "blur"
                    onClicked: {
                        currentEffect = "blur"
                        console.log("切换到模糊效果")
                    }
                }

                Button {
                    text: "着色效果"
                    width: 120
                    highlighted: currentEffect === "colorize"
                    onClicked: {
                        currentEffect = "colorize"
                        console.log("切换到着色效果")
                    }
                }
            }
        }

        // 重置按钮
        Button {
            text: "重置所有"
            width: 120
            onClicked: {
                layerEnabled = true
                currentEffect = "shadow"
                interactiveDemo.animatedOpacity = 1.0
                console.log("已重置所有设置")
            }
        }
    }

    // 说明文字
    Column {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 5

        Text {
            text: "Layer效果演示 - 将Item渲染到离屏纹理并应用视觉效果"
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#7F8C8D"
            font.pixelSize: 16
            font.bold: true
        }

        Text {
            text: "• Layer可以提高复杂效果的渲染性能  • 支持阴影、发光、模糊等多种效果  • 与动画结合使用效果更佳"
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#95A5A6"
            font.pixelSize: 12
        }
    }
}
