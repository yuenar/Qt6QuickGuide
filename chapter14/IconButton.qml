import QtQuick
import QtQuick.Controls

// 自定义图标按钮组件
Item {
    id: iconButton
    
    // 属性定义
    property string iconSource: ""
    property color color: "#666666"
    property real iconSize: 24
    property bool enabled: true
    property bool pressed: false
    property bool hovered: false
    
    width: iconSize + 16
    height: iconSize + 16
    
    // 图标显示
    Text {
        id: iconImage
        anchors.centerIn: parent
        text: getIconText()
        color: iconButton.color
        font.pixelSize: iconButton.iconSize * 0.6
        font.family: "Segoe UI Symbol"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
    
    function getIconText() {
        var source = iconButton.iconSource
        if (source.includes("play_small") || source.includes("play_large") || source.includes("play.png")) return "▶"
        if (source.includes("pause")) return "⏸"
        if (source.includes("next")) return "⏭"
        if (source.includes("previous")) return "⏮"
        if (source.includes("shuffle")) return "🔀"
        if (source.includes("repeat")) return "🔁"
        if (source.includes("favorite")) return "♥"
        if (source.includes("more")) return "⋯"
        if (source.includes("back")) return "←"
        if (source === "") return ""
        return "●"
    }
    
    // 点击区域
    MouseArea {
        anchors.fill: parent
        enabled: iconButton.enabled
        hoverEnabled: true
        
        onPressed: {
            iconButton.pressed = true
            iconImage.scale = 0.9
        }
        
        onReleased: {
            iconButton.pressed = false
            iconImage.scale = 1.0
        }
        
        onClicked: {
            if (iconButton.enabled) {
                iconButton.clicked()
            }
        }
        
        onCanceled: {
            iconButton.pressed = false
            iconImage.scale = 1.0
        }
        
        onEntered: {
            iconButton.hovered = true
        }
        
        onExited: {
            iconButton.hovered = false
        }
    }
    
    // 悬停效果
    Rectangle {
        anchors.fill: parent
        color: pressed ? Qt.rgba(0.5, 0.5, 0.5, 0.15) : 
                Qt.rgba(0.5, 0.5, 0.5, 0.05)
        visible: enabled && (pressed || hovered) && iconImage.text !== ""
        radius: width / 2
        
        Behavior on color {
            ColorAnimation { duration: 150 }
        }
    }
    
    // 禁用状态
    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: enabled ? 0 : 0.3
        visible: !enabled && iconImage.text !== ""
        radius: width / 2
    }
    
    // 点击信号
    signal clicked()
    
    // 点击方法
    function click() {
        if (enabled) {
            iconButton.clicked()
        }
    }
    
    // 模拟点击
    function simulateClick() {
        if (enabled) {
            iconButton.pressed = true
            iconImage.scale = 0.9
            
            Qt.callLater(function() {
                iconButton.pressed = false
                iconImage.scale = 1.0
                iconButton.clicked()
            }, 100)
        }
    }
    
    // 工具提示
    property string toolTip: ""
    
    ToolTip {
        visible: iconButton.hovered && iconButton.toolTip !== ""
        text: iconButton.toolTip
        delay: 500
    }
}