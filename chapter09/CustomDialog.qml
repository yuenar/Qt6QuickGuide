import QtQuick

Item {
    id: root
    
    // 对话框属性
    property string title: "标题"
    property string message: "消息内容"
    property string confirmText: "确认"
    property string cancelText: "取消"
    property bool showCancel: true
    property bool dialogVisible: false
    
    // 信号
    signal confirmed()
    signal cancelled()
    
    // 覆盖整个父窗口
    anchors.fill: parent
    z: 1000
    visible: root.dialogVisible
    
    // 背景遮罩
    Rectangle {
        anchors.fill: parent
        color: "#80000000"
        opacity: root.dialogVisible ? 1 : 0
        
        Behavior on opacity {
            NumberAnimation {
                duration: 200
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // 点击背景不做任何操作，避免误触
            }
        }
    }
    
    // 对话框主体
        Rectangle {
            id: dialog
            
            width: 400
            height: 200
            anchors.centerIn: parent
            color: "white"
            radius: 12
            
            scale: root.dialogVisible ? 1 : 0.8
            opacity: root.dialogVisible ? 1 : 0
            
            Behavior on scale {
                NumberAnimation {
                    duration: 200
                    easing.type: Easing.OutBack
                }
            }
            
            Behavior on opacity {
                NumberAnimation {
                    duration: 200
                }
            }
            
            // 阻止点击事件传播到背景
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    // 阻止事件传播
                }
            }
        
        // 阴影效果
        Rectangle {
            anchors.fill: parent
            anchors.margins: -2
            color: "#20000000"
            radius: parent.radius + 2
            z: -1
        }
        
        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 20
            
            // 标题
            Text {
                text: root.title
                font.pixelSize: 20
                font.bold: true
                color: "#333"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 消息内容
            Text {
                text: root.message
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 按钮区域
            Row {
                anchors.right: parent.right
                spacing: 10
                
                // 取消按钮
                Rectangle {
                    width: 80
                    height: 36
                    color: "transparent"
                    border.color: "#999"
                    border.width: 1
                    radius: 6
                    visible: root.showCancel
                    
                    Text {
                        text: root.cancelText
                        anchors.centerIn: parent
                        color: "#666"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.dialogVisible = false
                            root.cancelled()
                        }
                        // 阻止事件传播到背景
                        propagateComposedEvents: false
                    }
                }
                
                // 确认按钮
                Rectangle {
                    width: 80
                    height: 36
                    color: "#2196F3"
                    radius: 6
                    
                    Text {
                        text: root.confirmText
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.dialogVisible = false
                            root.confirmed()
                        }
                        // 阻止事件传播到背景
                        propagateComposedEvents: false
                    }
                }
            }
        }
    }
}