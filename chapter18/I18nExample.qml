/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   国际化示例
 * 文件名:     I18nExample.qml
 * 模块功能:  
 *             - 演示Qt Quick中的国际化(i18n)实现
 *             - 支持中英文动态切换
 *             - 展示本地化文本和时间格式
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      国际化演示应用，展示多语言支持的实现方式
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "国际化示例"
    
    property string currentLanguage: "zh_CN"    // 当前语言设置
    
    // 主背景：浅灰色背景
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            // 标题文字：根据当前语言显示
            Text {
                text: getLocalizedText("title")
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 主内容区域：国际化功能展示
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
                    
                    // 语言选择器：切换中英文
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
                            // 语言切换处理
                            onCurrentIndexChanged: {
                                currentLanguage = currentIndex === 0 ? "zh_CN" : "en_US"
                            }
                        }
                    }
                    
                    // 欢迎文字：本地化的欢迎信息
                    Text {
                        text: getLocalizedText("welcome")
                        font.pixelSize: 18
                        color: "#2196F3"
                    }
                    
                    // 描述文字：本地化的应用描述
                    Text {
                        text: getLocalizedText("description")
                        font.pixelSize: 14
                        wrapMode: Text.WordWrap
                        width: parent.width - 40
                    }
                    
                    // 操作按钮：本地化的按钮文字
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
                    
                    // 信息面板：显示应用状态信息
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
                            
                            // 信息标题
                            Text {
                                text: getLocalizedText("info_title")
                                font.pixelSize: 16
                                font.bold: true
                            }
                            
                            // 当前时间：本地化时间格式
                            Text {
                                text: getLocalizedText("current_time") + ": " + new Date().toLocaleString()
                                font.pixelSize: 12
                            }
                            
                            // 当前语言：显示选中的语言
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
    
    // 本地化文本获取函数：根据当前语言返回对应文本
    function getLocalizedText(key) {
        // 翻译字典：包含中英文对照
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
        
        // 返回对应语言的文本，如果找不到则返回key本身
        return translations[currentLanguage][key] || key
    }
}