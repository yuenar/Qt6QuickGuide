/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   单例模式示例
 * 文件名:     SingletonExample.qml
 * 模块功能:  
 *             - 演示Qt Quick中的单例模式实现
 *             - 展示全局配置管理的应用场景
 *             - 实现配置的保存和加载功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      单例模式演示应用，展示全局状态管理的设计模式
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
    title: "单例模式示例"
    
    // 主背景：浅灰色背景
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            // 标题文字
            Text {
                text: "单例模式示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 配置管理面板：单例模式的应用示例
            Rectangle {
                width: 400
                height: 300
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    // 面板标题
                    Text {
                        text: "配置管理器"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    // 应用名称配置
                    Row {
                        spacing: 10
                        Text {
                            text: "应用名称:"
                            width: 100
                        }
                        TextField {
                            id: appNameField
                            width: 200
                            text: "QtQuick应用"
                        }
                    }
                    
                    // 版本号配置
                    Row {
                        spacing: 10
                        Text {
                            text: "版本号:"
                            width: 100
                        }
                        TextField {
                            id: versionField
                            width: 200
                            text: "1.0.0"
                        }
                    }
                    
                    // 调试模式开关
                    Row {
                        spacing: 10
                        Text {
                            text: "调试模式:"
                            width: 100
                        }
                        CheckBox {
                            id: debugCheckBox
                            checked: true
                        }
                    }
                    
                    // 操作按钮：配置的保存和加载
                    Row {
                        spacing: 10
                        Button {
                            text: "保存配置"
                            onClicked: {
                                // 保存配置到单例对象（模拟）
                                console.log("配置已保存")
                                console.log("应用名称:", appNameField.text)
                                console.log("版本号:", versionField.text)
                                console.log("调试模式:", debugCheckBox.checked)
                            }
                        }
                        
                        Button {
                            text: "加载配置"
                            onClicked: {
                                // 从单例对象加载配置（模拟）
                                console.log("配置已加载")
                            }
                        }
                    }
                }
            }
        }
    }
}