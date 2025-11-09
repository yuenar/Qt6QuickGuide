import QtQuick
import QtQuick.Controls
import QtQuickGuide 1.0

Rectangle {
    id: markdownViewer
    property string markdownContent: ""
    color: "white"
    
    FileLoader {
        id: fileLoader
    }
    
    ScrollView {
        anchors.fill: parent
        anchors.margins: 10
        
        TextArea {
            id: textDisplay
            text: markdownContent
            width: parent.width
            wrapMode: TextArea.Wrap
            font.family: "Monaco, Consolas, monospace"
            font.pixelSize: 14
            color: "#333"
            readOnly: true
            selectByMouse: true
            background: Rectangle {
                color: "transparent"
            }
        }
    }
    
    function loadMarkdown(filePath) {
        console.log("加载文件: " + filePath)
        markdownContent = fileLoader.loadFile(filePath)
    }
}