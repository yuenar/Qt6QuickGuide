import QtQuick
import QtQuick.Controls
import QtQuickGuide 1.0

Rectangle {
    id: markdownViewer
    property string markdownContent: ""
    property string renderedContent: ""
    color: "white"
    
    FileLoader {
        id: fileLoader
    }
    
    ScrollView {
        anchors.fill: parent
        anchors.margins: 10
        
        Text {
            id: textDisplay
            text: renderedContent
            width: parent.width
            wrapMode: Text.Wrap
            font.family: "system-ui, -apple-system, sans-serif"
            font.pixelSize: 14
            color: "#333"
            textFormat: Text.RichText
            // selectByMouse: true
        }
    }
    
    function loadMarkdown(filePath) {
        console.log("加载文件: " + filePath)
        markdownContent = fileLoader.loadFile(filePath)
        renderedContent = renderMarkdown(markdownContent)
    }
    
    function renderMarkdown(markdown) {
        if (!markdown) return ""
        
        var html = markdown
        
        // 处理标题
        html = html.replace(/^# (.*$)/gm, '<h1 style="font-size: 24px; font-weight: bold; color: #2196F3; margin: 20px 0 10px 0;">$1</h1>')
        html = html.replace(/^## (.*$)/gm, '<h2 style="font-size: 20px; font-weight: bold; color: #333; margin: 16px 0 8px 0;">$1</h2>')
        html = html.replace(/^### (.*$)/gm, '<h3 style="font-size: 16px; font-weight: bold; color: #555; margin: 12px 0 6px 0;">$1</h3>')
        
        // 处理粗体
        html = html.replace(/\*\*(.*?)\*\*/g, '<b style="color: #2196F3;">$1</b>')
        
        // 处理代码块
        html = html.replace(/```[\s\S]*?```/g, function(match) {
            var code = match.replace(/```(\w*\n)?/, '').replace(/```$/, '')
            return '<div style="background: #f5f5f5; border: 1px solid #ddd; border-radius: 4px; padding: 12px; margin: 8px 0; font-family: Monaco, Consolas, monospace; font-size: 13px; color: #333;">' + 
                   code.replace(/</g, '&lt;').replace(/>/g, '&gt;') + '</div>'
        })
        
        // 处理行内代码
        html = html.replace(/`([^`]+)`/g, '<code style="background: #f0f0f0; padding: 2px 4px; border-radius: 3px; font-family: Monaco, Consolas, monospace; font-size: 13px; color: #d63384;">$1</code>')
        
        // 处理列表项
        html = html.replace(/^- (.*$)/gm, '<div style="margin: 4px 0; padding-left: 16px;">• $1</div>')
        
        // 处理换行
        html = html.replace(/\n\n/g, '<br><br>')
        html = html.replace(/\n/g, '<br>')
        
        return html
    }
}
