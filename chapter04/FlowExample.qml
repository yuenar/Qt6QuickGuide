/**************************************************************************
 * Copyright(C), 2025, BNE
 * 模块名称:   Flow流式布局示例
 * 文件名:     FlowExample.qml
 * 模块功能:  
 *          - 展示Flow布局的基本用法
 *          - 演示自动换行效果
 *          - 展示标签云和卡片流式布局
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Qt Quick布局教程第4章示例
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-06
 *    修改内容: 初版,创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: root
    
    // 窗口属性
    width: 800
    height: 700
    visible: true
    title: qsTr("Flow 流式布局示例")
    color: "white"
    
    Flickable {
        anchors.fill: parent
        contentHeight: mainColumn.height + 60
        
        Column {
            id: mainColumn
            
            anchors {
                fill: parent
                margins: 30
            }
            
            spacing: 30
            
            // 标题
            Text {
                text: qsTr("Flow 流式布局示例")
                font {
                    pixelSize: 28
                    bold: true
                }
                color: "#333"
            }
            
            Text {
                text: qsTr("Flow 会自动将子元素排列成多行或多列,类似文本换行")
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 1. 基本流式布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("1. 基本流式布局(自动换行)")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    radius: 8
                    color: "#f8f9fa"
                    border {
                        color: "#dee2e6"
                        width: 1
                    }
                    
                    Flow {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        
                        Repeater {
                            model: 20
                            
                            Rectangle {
                                width: Math.random() * 80 + 60
                                height: 40
                                radius: 5
                                color: Qt.hsla(Math.random(), 0.7, 0.6, 1.0)
                                
                                Text {
                                    text: qsTr("标签 %1").arg(index + 1)
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("随机宽度的元素会自动换行排列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 2. 标签云效果
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("2. 标签云效果")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "#f5f5f5"
                    
                    Flow {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 8
                        
                        property var tags: ["Qt", "QML", "C++", "JavaScript", "Python", 
                                          "HTML", "CSS", "React", "Vue", "Angular",
                                          "Node.js", "Django", "Flask", "Spring", "Bootstrap",
                                          "TypeScript", "Kotlin", "Swift", "Dart", "Flutter"]
                        
                        Repeater {
                            model: parent.tags
                            
                            Rectangle {
                                height: 32
                                width: tagText.width + 20
                                radius: 16
                                color: "#2196F3"
                                
                                Text {
                                    id: tagText
                                    
                                    text: modelData
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.pixelSize: 14
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("点击了标签:", modelData)
                                        parent.color = Qt.hsla(Math.random(), 0.7, 0.6, 1.0)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("点击标签可以改变颜色")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 3. 垂直流向
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("3. 垂直流向布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "#e8f5e9"
                    
                    Flow {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        flow: Flow.TopToBottom
                        
                        Repeater {
                            model: 15
                            
                            Rectangle {
                                width: 80
                                height: Math.random() * 40 + 30
                                radius: 5
                                color: "#4CAF50"
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("flow: Flow.TopToBottom - 先填充第一列,再填充第二列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 4. 响应式卡片布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("4. 响应式卡片布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 300
                    radius: 8
                    color: "#fff3e0"
                    
                    Flow {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 15
                        
                        property var cardData: [
                            { title: qsTr("项目 A"), desc: qsTr("这是项目A的描述"), color: "#F44336" },
                            { title: qsTr("项目 B"), desc: qsTr("这是项目B的描述"), color: "#E91E63" },
                            { title: qsTr("项目 C"), desc: qsTr("这是项目C的描述"), color: "#9C27B0" },
                            { title: qsTr("项目 D"), desc: qsTr("这是项目D的描述"), color: "#673AB7" },
                            { title: qsTr("项目 E"), desc: qsTr("这是项目E的描述"), color: "#3F51B5" },
                            { title: qsTr("项目 F"), desc: qsTr("这是项目F的描述"), color: "#2196F3" },
                            { title: qsTr("项目 G"), desc: qsTr("这是项目G的描述"), color: "#03A9F4" },
                            { title: qsTr("项目 H"), desc: qsTr("这是项目H的描述"), color: "#00BCD4" }
                        ]
                        
                        Repeater {
                            model: parent.cardData
                            
                            Rectangle {
                                width: 180
                                height: 120
                                radius: 8
                                color: "white"
                                border {
                                    color: "#e0e0e0"
                                    width: 1
                                }
                                
                                Column {
                                    anchors {
                                        fill: parent
                                        margins: 15
                                    }
                                    spacing: 10
                                    
                                    Rectangle {
                                        width: parent.width
                                        height: 4
                                        radius: 2
                                        color: modelData.color
                                    }
                                    
                                    Text {
                                        text: modelData.title
                                        font {
                                            pixelSize: 16
                                            bold: true
                                        }
                                        color: "#333"
                                    }
                                    
                                    Text {
                                        text: modelData.desc
                                        font.pixelSize: 12
                                        color: "#666"
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: console.log("点击了:", modelData.title)
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("固定宽度的卡片会根据容器宽度自动换行")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 5. 动态元素管理
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("5. 动态元素管理")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 80
                        height: 35
                        radius: 5
                        color: "#4CAF50"
                        
                        Text {
                            text: qsTr("添加")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicFlow.itemCount < 20) {
                                    dynamicFlow.itemCount++
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        radius: 5
                        color: "#F44336"
                        
                        Text {
                            text: qsTr("删除")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicFlow.itemCount > 0) {
                                    dynamicFlow.itemCount--
                                }
                            }
                        }
                    }
                    
                    Text {
                        text: qsTr("当前元素数量: %1").arg(dynamicFlow.itemCount)
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 14
                        color: "#666"
                    }
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    radius: 8
                    color: "#f3e5f5"
                    
                    Flow {
                        id: dynamicFlow
                        
                        property int itemCount: 5
                        
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 8
                        
                        Repeater {
                            model: dynamicFlow.itemCount
                            
                            Rectangle {
                                width: 60
                                height: 40
                                radius: 5
                                color: "#9C27B0"
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                                
                                // 添加动画效果
                                NumberAnimation {
                                    target: parent
                                    property: "scale"
                                    from: 0
                                    to: 1
                                    duration: 200
                                    running: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Flow 布局会自动调整元素位置以适应容器大小")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}