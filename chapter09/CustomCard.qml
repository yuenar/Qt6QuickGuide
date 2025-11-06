import QtQuick

Rectangle {
    id: root
    
    property string title: "标题"
    property string subtitle: "副标题"
    property string description: "这是卡片的描述内容"
    property string image: ""
    property color cardColor: "white"
    property bool elevated: true
    
    signal clicked()
    signal actionClicked()
    
    width: 300
    height: 400
    color: cardColor
    radius: 12
    
    // 阴影效果
    layer.enabled: elevated
    layer.effect: ShaderEffect {
        property real shadowOpacity: 0.3
    }
    
    Column {
        anchors.fill: parent
        spacing: 0
        
        // 图片区域
        Rectangle {
            width: parent.width
            height: 180
            color: "#E3F2FD"
            radius: root.radius
            
            Text {
                text: root.image.length > 0 ? root.image : "🖼️"
                anchors.centerIn: parent
                font.pixelSize: 64
            }
            
            // 只有顶部圆角
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: parent.radius
                color: parent.color
            }
        }
        
        // 内容区域
        Column {
            width: parent.width
            padding: 20
            spacing: 10
            
            Text {
                text: root.title
                font.pixelSize: 22
                font.bold: true
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            Text {
                text: root.subtitle
                font.pixelSize: 14
                color: "#666"
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            Text {
                text: root.description
                font.pixelSize: 14
                color: "#333"
                width: parent.width - 40
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
            }
        }
        
        // 操作按钮区域
        Item {
            width: parent.width
            height: 60
            
            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 20
                spacing: 10
                
                Rectangle {
                    width: 80
                    height: 36
                    color: "transparent"
                    border.color: "#2196F3"
                    border.width: 2
                    radius: 18
                    
                    Text {
                        text: "取消"
                        anchors.centerIn: parent
                        color: "#2196F3"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.clicked()
                    }
                }
                
                Rectangle {
                    width: 80
                    height: 36
                    color: "#2196F3"
                    radius: 18
                    
                    Text {
                        text: "操作"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.actionClicked()
                    }
                }
            }
        }
    }
    
    // 鼠标悬停效果
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        propagateComposedEvents: true
        
        onEntered: {
            root.scale = 1.02
        }
        
        onExited: {
            root.scale = 1.0
        }
    }
    
    Behavior on scale {
        NumberAnimation {
            duration: 200
            easing.type: Easing.OutQuad
        }
    }
}