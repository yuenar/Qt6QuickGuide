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
    
    width: iconSize + 16
    height: iconSize + 16
    
    // 图标显示
    Image {
        id: iconImage
        source: iconButton.iconSource
        width: iconButton.iconSize
        height: iconButton.iconSize
        anchors.centerIn: parent
        fillMode: Image.PreserveAspectFit
        smooth: true
        sourceSize.width: iconButton.iconSize
        sourceSize.height: iconButton.iconSize
        
        // 颜色叠加
        Rectangle {
            anchors.fill: iconImage
            color: iconButton.color
            visible: iconImage.status === Image.Loading || iconImage.status === Image.Error
            radius: iconButton.iconSize / 2
            
            Text {
                anchors.centerIn: parent
                text: iconButton.iconSource ? "?" : ""
                color: "white"
                font.pixelSize: iconButton.iconSize / 2
                visible: iconImage.status === Image.Error
            }
        }
    }
    
    // 点击区域
    MouseArea {
        anchors.fill: parent
        enabled: iconButton.enabled
        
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
    }
    
    // 悬停效果
    Rectangle {
        anchors.fill: parent
        color: pressed ? Qt.rgba(color.r, color.g, color.b, 0.15) : 
                Qt.rgba(color.r, color.g, color.b, 0.05)
        visible: enabled && (pressed || hoverEnabled)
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
        visible: !enabled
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
        visible: iconButton.hovered && iconButton.toolTip.length > 0
        text: iconButton.toolTip
        delay: 500
    }
}