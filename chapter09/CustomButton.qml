import QtQuick

Rectangle {
    id: root
    
    property string text: "Button"
    property color backgroundColor: "#2196F3"
    property color hoverColor: "#1976D2"
    property color pressedColor: "#0D47A1"
    property color textColor: "white"
    property int fontSize: 14
    property bool enabled: true
    property string icon: ""
    
    signal clicked()
    signal pressed()
    signal released()
    
    width: 120
    height: 40
    radius: 8
    
    color: {
        if (!enabled) return "#BDBDBD"
        if (mouseArea.pressed) return pressedColor
        if (mouseArea.containsMouse) return hoverColor
        return backgroundColor
    }
    
    border.color: Qt.darker(color, 1.2)
    border.width: 1
    
    Behavior on color {
        PropertyAnimation { duration: 150 }
    }
    
    Row {
        anchors.centerIn: parent
        spacing: 8
        
        Text {
            text: root.icon
            font.pixelSize: root.fontSize + 2
            color: root.textColor
            visible: root.icon !== ""
            anchors.verticalCenter: parent.verticalCenter
        }
        
        Text {
            text: root.text
            font.pixelSize: root.fontSize
            font.bold: true
            color: root.textColor
            anchors.verticalCenter: parent.verticalCenter
        }
    }
    
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        enabled: root.enabled
        
        onClicked: root.clicked()
        onPressed: root.pressed()
        onReleased: root.released()
    }
    
    // 按下效果
    scale: mouseArea.pressed ? 0.95 : 1.0
    Behavior on scale {
        PropertyAnimation { duration: 100 }
    }
    
    // 禁用状态透明度
    opacity: enabled ? 1.0 : 0.6
}