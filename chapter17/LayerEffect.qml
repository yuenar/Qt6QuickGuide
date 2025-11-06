import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "Layer效果示例"
    
    // 背景
    Rectangle {
        anchors.fill: parent
        color: "#ecf0f1"
    }
    
    // 标题
    Text {
        text: "Layer效果示例"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        font.pixelSize: 28
        font.bold: true
        color: "#2c3e50"
        style: Text.Outline
        styleColor: "white"
    }
    
    // 示例展示区域
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 示例1：普通渲染 vs Layer渲染
        Row {
            spacing: 50
            
            // 普通渲染
            Column {
                spacing: 10
                
                Text {
                    text: "普通渲染"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2c3e50"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#3498db"
                    radius: 10
                    
                    Text {
                        anchors.centerIn: parent
                        text: "普通矩形"
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    // 添加一些子元素
                    Row {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 10
                        spacing: 5
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#e74c3c"
                        }
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#f39c12"
                        }
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#2ecc71"
                        }
                    }
                }
            }
            
            // Layer渲染
            Column {
                spacing: 10
                
                Text {
                    text: "Layer + 阴影"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2c3e50"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#3498db"
                    radius: 10
                    
                    // 启用Layer
                    layer.enabled: true
                    layer.effect: DropShadow {
                        color: "#80000000"
                        horizontalOffset: 10
                        verticalOffset: 10
                        radius: 20
                        samples: 16
                        spread: 0.2
                    }
                    
                    Text {
                        anchors.centerIn: parent
                        text: "Layer矩形"
                        color: "white"
                        font.pixelSize: 16
                    }
                    
                    // 添加一些子元素
                    Row {
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 10
                        spacing: 5
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#e74c3c"
                        }
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#f39c12"
                        }
                        
                        Rectangle {
                            width: 20
                            height: 20
                            radius: 10
                            color: "#2ecc71"
                        }
                    }
                }
            }
        }
        
        // 示例2：Layer + 透明度动画
        Column {
            spacing: 10
            
            Text {
                text: "Layer + 透明度动画"
                font.pixelSize: 18
                font.bold: true
                color: "#2c3e50"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Rectangle {
                id: animatedContainer
                width: 300
                height: 200
                color: "#9b59b6"
                radius: 15
                
                // 启用Layer
                layer.enabled: true
                layer.effect: OpacityMask {
                    maskSource: maskRect
                }
                
                // 动画效果
                Behavior on opacity {
                    NumberAnimation { duration: 1000; easing.type: Easing.InOutQuad }
                }
                
                Text {
                    anchors.centerIn: parent
                    text: "点击切换透明度"
                    color: "white"
                    font.pixelSize: 18
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        animatedContainer.opacity = animatedContainer.opacity === 1.0 ? 0.5 : 1.0
                    }
                }
                
                // 遮罩矩形
                Rectangle {
                    id: maskRect
                    width: 50
                    height: 50
                    radius: 25
                    color: "white"
                    visible: false
                    x: animatedContainer.width / 2 - width / 2
                    y: animatedContainer.height / 2 - height / 2
                    
                    // 遮罩动画
                    Behavior on x {
                        NumberAnimation { duration: 2000; easing.type: Easing.InOutQuad }
                    }
                    
                    SequentialAnimation on x {
                        loops: Animation.Infinite
                        NumberAnimation { to: animatedContainer.width - width; duration: 2000 }
                        PauseAnimation { duration: 500 }
                        NumberAnimation { to: 0; duration: 2000 }
                        PauseAnimation { duration: 500 }
                    }
                }
            }
        }
        
        // 示例3：Layer + 颜色效果
        Row {
            spacing: 50
            
            Column {
                spacing: 10
                
                Text {
                    text: "原始图片"
                    font.pixelSize: 16
                    font.bold: true
                    color: "#2c3e50"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 150
                    height: 150
                    color: "#bdc3c7"
                    radius: 10
                    
                    Image {
                        anchors.fill: parent
                        source: "sample_image.jpg"
                        fillMode: Image.PreserveAspectFill
                    }
                }
            }
            
            Column {
                spacing: 10
                
                Text {
                    text: "Layer + 色调偏移"
                    font.pixelSize: 16
                    font.bold: true
                    color: "#2c3e50"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 150
                    height: 150
                    color: "#bdc3c7"
                    radius: 10
                    
                    // 启用Layer
                    layer.enabled: true
                    layer.effect: ColorOverlay {
                        color: "#e74c3c"
                        opacity: 0.3
                    }
                    
                    Image {
                        anchors.fill: parent
                        source: "sample_image.jpg"
                        fillMode: Image.PreserveAspectFill
                    }
                    
                    // 颜色动画
                    SequentialAnimation on layer.effect.opacity {
                        loops: Animation.Infinite
                        NumberAnimation { to: 0.6; duration: 1000; easing.type: Easing.InOutQuad }
                        NumberAnimation { to: 0.3; duration: 1000; easing.type: Easing.InOutQuad }
                    }
                }
            }
            
            Column {
                spacing: 10
                
                Text {
                    text: "Layer + 模糊"
                    font.pixelSize: 16
                    font.bold: true
                    color: "#2c3e50"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 150
                    height: 150
                    color: "#bdc3c7"
                    radius: 10
                    
                    // 启用Layer
                    layer.enabled: true
                    layer.effect: FastBlur {
                        radius: 10
                        transparentBorder: true
                    }
                    
                    Image {
                        anchors.fill: parent
                        source: "sample_image.jpg"
                        fillMode: Image.PreserveAspectFill
                    }
                }
            }
        }
    }
    
    // 控制面板
    Column {
        anchors.left: parent.left
        anchors.leftMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        
        Text {
            text: "Layer效果控制"
            font.pixelSize: 18
            font.bold: true
            color: "#2c3e50"
        }
        
        // 启用/禁用Layer
        Row {
            spacing: 10
            
            Button {
                text: "启用Layer"
                onClicked: {
                    animatedContainer.layer.enabled = true
                    console.log("Layer已启用")
                }
            }
            
            Button {
                text: "禁用Layer"
                onClicked: {
                    animatedContainer.layer.enabled = false
                    console.log("Layer已禁用")
                }
            }
        }
        
        // 切换效果类型
        Column {
            spacing: 10
            
            Text {
                text: "效果类型:"
                font.pixelSize: 14
                color: "#2c3e50"
            }
            
            Button {
                text: "阴影效果"
                onClicked: {
                    animatedContainer.layer.effect = shadowEffect
                }
            }
            
            Button {
                text: "颜色叠加"
                onClicked: {
                    animatedContainer.layer.effect = colorEffect
                }
            }
            
            Button {
                text: "模糊效果"
                onClicked: {
                    animatedContainer.layer.effect = blurEffect
                }
            }
        }
        
        // 重置按钮
        Button {
            text: "重置"
            onClicked: {
                animatedContainer.opacity = 1.0
                animatedContainer.layer.enabled = true
                animatedContainer.layer.effect = shadowEffect
            }
        }
    }
    
    // 预定义的效果对象
    DropShadow {
        id: shadowEffect
        color: "#80000000"
        horizontalOffset: 10
        verticalOffset: 10
        radius: 20
    }
    
    ColorOverlay {
        id: colorEffect
        color: "#3498db"
        opacity: 0.4
    }
    
    FastBlur {
        id: blurEffect
        radius: 15
        transparentBorder: true
    }
    
    // 说明文字
    Text {
        text: "Layer可以将Item渲染到离屏纹理，然后应用各种视觉效果"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        color: "#7f8c8d"
        font.pixelSize: 14
        anchors.horizontalCenter: parent.horizontalCenter
    }
}