import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "国际化示例"
    
    property string currentLanguage: "zh_CN"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: getLocalizedText("title")
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Rectangle {
                width: 500
                height: 400
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    Row {
                        spacing: 10
                        Text {
                            text: getLocalizedText("language")
                            font.pixelSize: 16
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        ComboBox {
                            id: languageCombo
                            width: 150
                            model: ["中文", "English"]
                            currentIndex: currentLanguage === "zh_CN" ? 0 : 1
                            onCurrentIndexChanged: {
                                currentLanguage = currentIndex === 0 ? "zh_CN" : "en_US"
                            }
                        }
                    }
                    
                    Text {
                        text: getLocalizedText("welcome")
                        font.pixelSize: 18
                        color: "#2196F3"
                    }
                    
                    Text {
                        text: getLocalizedText("description")
                        font.pixelSize: 14
                        wrapMode: Text.WordWrap
                        width: parent.width - 40
                    }
                    
                    Row {
                        spacing: 10
                        Button {
                            text: getLocalizedText("ok")
                            onClicked: {
                                console.log(getLocalizedText("button_clicked"))
                            }
                        }
                        
                        Button {
                            text: getLocalizedText("cancel")
                            onClicked: {
                                console.log(getLocalizedText("cancel_clicked"))
                            }
                        }
                    }
                    
                    Rectangle {
                        width: parent.width - 40
                        height: 150
                        color: "#f9f9f9"
                        border.color: "#ddd"
                        border.width: 1
                        radius: 5
                        
                        Column {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10
                            
                            Text {
                                text: getLocalizedText("info_title")
                                font.pixelSize: 16
                                font.bold: true
                            }
                            
                            Text {
                                text: getLocalizedText("current_time") + ": " + new Date().toLocaleString()
                                font.pixelSize: 12
                            }
                            
                            Text {
                                text: getLocalizedText("current_language") + ": " + (currentLanguage === "zh_CN" ? "中文" : "English")
                                font.pixelSize: 12
                            }
                        }
                    }
                }
            }
        }
    }
    
    function getLocalizedText(key) {
        var translations = {
            "zh_CN": {
                "title": "国际化示例",
                "language": "语言:",
                "welcome": "欢迎使用Qt Quick!",
                "description": "这是一个国际化示例应用程序，演示了如何在Qt Quick中实现多语言支持。",
                "ok": "确定",
                "cancel": "取消",
                "button_clicked": "确定按钮被点击",
                "cancel_clicked": "取消按钮被点击",
                "info_title": "应用信息",
                "current_time": "当前时间",
                "current_language": "当前语言"
            },
            "en_US": {
                "title": "Internationalization Example",
                "language": "Language:",
                "welcome": "Welcome to Qt Quick!",
                "description": "This is an internationalization example application that demonstrates how to implement multi-language support in Qt Quick.",
                "ok": "OK",
                "cancel": "Cancel",
                "button_clicked": "OK button clicked",
                "cancel_clicked": "Cancel button clicked",
                "info_title": "Application Info",
                "current_time": "Current Time",
                "current_language": "Current Language"
            }
        }
        
        return translations[currentLanguage][key] || key
    }
}