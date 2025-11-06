import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    title: "属性分组示例"
    color: "white"
    
    Rectangle {
        id: styledRect
        width: 300
        height: 200
        anchors.centerIn: parent
        
        // 属性分组：border
        border.width: 3
        border.color: "#2196F3"
        
        // 属性分组：font
        property font customFont: Qt.font({
            family: "Arial",
            pixelSize: 18,
            bold: true,
            italic: false
        })
        
        Text {
            text: "属性分组示例"
            anchors.centerIn: parent
            font: styledRect.customFont
            color: styledRect.border.color
        }
        
        // 自定义属性分组
        property QtObject theme: QtObject {
            property color primaryColor: "#2196F3"
            property color secondaryColor: "#4CAF50"
            property color backgroundColor: "#F5F5F5"
            property int spacing: 10
            property int borderRadius: 8
        }
        
        Column {
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 50
            spacing: styledRect.theme.spacing
            
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.primaryColor
                radius: styledRect.theme.borderRadius
                
                Text {
                    text: "主色"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.secondaryColor
                radius: styledRect.theme.borderRadius
                
                Text {
                    text: "辅色"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
        }
    }
}
