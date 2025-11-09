/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Loader动态加载示例
 * 文件名:     LoaderExample.qml
 * 模块功能:   演示Loader组件的动态加载功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    width: 700
    height: 600
    visible: true
    title: qsTr("Loader 动态加载示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        Text {
            text: "Loader 动态加载示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }
        
        // 控制按钮
        Row {
            spacing: 10
            
            Rectangle {
                width: 100
                height: 40
                color: "#2196F3"
                radius: 5
                
                Text {
                    text: "组件1"
                    anchors.centerIn: parent
                    color: "white"
                    font.bold: true
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = "Component1.qml"
                    }
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: "#4CAF50"
                radius: 5
                
                Text {
                    text: "组件2"
                    anchors.centerIn: parent
                    color: "white"
                    font.bold: true
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = "Component2.qml"
                    }
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: "#FF9800"
                radius: 5
                
                Text {
                    text: "内联组件"
                    anchors.centerIn: parent
                    color: "white"
                    font.bold: true
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.sourceComponent = inlineComponent
                    }
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: "#F44336"
                radius: 5
                
                Text {
                    text: "卸载"
                    anchors.centerIn: parent
                    color: "white"
                    font.bold: true
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = ""
                        loader.sourceComponent = null
                    }
                }
            }
        }
        
        // Loader 容器
        Rectangle {
            width: parent.width
            height: 350
            color: "white"
            border.color: "#e0e0e0"
            border.width: 1
            radius: 8
            
            Loader {
                id: loader
                anchors.fill: parent
                anchors.margins: 20
                
                onLoaded: {
                    console.log("组件已加载")
                    statusText.text = "组件已加载"
                }
                
                onSourceChanged: {
                    if (source.toString() === "") {
                        statusText.text = "组件已卸载"
                    } else {
                        statusText.text = "正在加载: " + source
                    }
                }
                
                // 显示加载状态
                Rectangle {
                    anchors.centerIn: parent
                    width: 200
                    height: 60
                    color: "#f0f0f0"
                    radius: 5
                    visible: loader.status === Loader.Loading
                    
                    Text {
                        text: "正在加载..."
                        anchors.centerIn: parent
                        font.pixelSize: 16
                    }
                }
                
                // 显示错误状态
                Rectangle {
                    anchors.centerIn: parent
                    width: 200
                    height: 60
                    color: "#ffebee"
                    radius: 5
                    visible: loader.status === Loader.Error
                    
                    Text {
                        text: "加载失败"
                        anchors.centerIn: parent
                        color: "#c62828"
                        font.pixelSize: 16
                    }
                }
                
                // 显示空状态
                Rectangle {
                    anchors.centerIn: parent
                    width: 300
                    height: 100
                    color: "#f8f9fa"
                    radius: 8
                    visible: loader.status === Loader.Null
                    
                    Column {
                        anchors.centerIn: parent
                        spacing: 10
                        
                        Text {
                            text: "🔄"
                            font.pixelSize: 32
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        
                        Text {
                            text: "点击上方按钮加载组件"
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: "#666"
                            font.pixelSize: 14
                        }
                    }
                }
            }
        }
        
        // 状态信息
        Row {
            spacing: 20
            
            Text {
                text: "状态: " + (loader.status === Loader.Null ? "空" :
                           loader.status === Loader.Ready ? "就绪" :
                           loader.status === Loader.Loading ? "加载中" : "错误")
                font.pixelSize: 14
                color: "#666"
            }
            
            Text {
                id: statusText
                text: "等待加载组件"
                font.pixelSize: 14
                color: "#666"
            }
        }
    }
    
    // 内联组件定义
    Component {
        id: inlineComponent
        
        Rectangle {
            color: "#9C27B0"
            radius: 10
            
            Column {
                anchors.centerIn: parent
                spacing: 15
                
                Text {
                    text: "🎯"
                    font.pixelSize: 48
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "内联组件"
                    color: "white"
                    font.pixelSize: 24
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "这是一个在主文件中定义的内联组件"
                    color: "white"
                    font.pixelSize: 14
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Rectangle {
                    width: 120
                    height: 40
                    color: "#7B1FA2"
                    radius: 5
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    Text {
                        text: "点击我"
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("内联组件按钮被点击")
                        }
                    }
                }
            }
        }
    }
}