/**************************************************************************
 * Copyright(C), 2025, BNE
 * 模块名称:   Row行布局示例
 * 文件名:     RowExample.qml
 * 模块功能:  
 *          - 展示Row布局的基本用法
 *          - 演示不同spacing效果
 *          - 展示RTL布局和动态元素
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
    width: 900
    height: 700
    visible: true
    title: qsTr("Row 行布局示例")
    color: "#f5f5f5"
    
    Flickable {
        anchors.fill: parent
        contentHeight: mainColumn.height + 60
        
        Column {
            id: mainColumn
            
            anchors {
                left: parent.left
                right: parent.right
                margins: 30
            }
            
            spacing: 40
            
            // 标题
            Text {
                text: qsTr("Row 行布局示例")
                font {
                    pixelSize: 28
                    bold: true
                }
                color: "#333"
            }
            
            // 1. 基本行布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("1. 基本行布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Repeater {
                        model: 4
                        
                        Rectangle {
                            width: 80
                            height: 60
                            radius: 5
                            color: {
                                switch(index) {
                                    case 0: return "#2196F3"
                                    case 1: return "#4CAF50"
                                    case 2: return "#FF9800"
                                    case 3: return "#F44336"
                                    default: return "#999"
                                }
                            }
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("spacing: 10 - 元素间距为10像素")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 2. 自定义间距
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("2. 自定义间距")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 30
                    
                    Repeater {
                        model: ["A", "B", "C"]
                        
                        Rectangle {
                            width: 60
                            height: 60
                            radius: 30
                            color: "#9C27B0"
                            
                            Text {
                                text: modelData
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("spacing: 30 - 更大的元素间距")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 3. 右对齐布局
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("3. 右对齐布局")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: 400
                    height: 80
                    radius: 8
                    color: "#f8f9fa"
                    border {
                        color: "#dee2e6"
                        width: 1
                    }
                    
                    Row {
                        anchors {
                            fill: parent
                            margins: 15
                        }
                        spacing: 10
                        layoutDirection: Qt.RightToLeft
                        
                        Repeater {
                            model: [qsTr("第一"), qsTr("第二"), qsTr("第三")]
                            
                            Rectangle {
                                width: 70
                                height: 50
                                radius: 5
                                color: "#00BCD4"
                                
                                Text {
                                    text: modelData
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.pixelSize: 12
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("layoutDirection: Qt.RightToLeft - 从右到左排列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 4. 不同高度元素的对齐
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("4. 不同高度元素的对齐")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 15
                    
                    Repeater {
                        model: [
                            { text: qsTr("短"), height: 40 },
                            { text: qsTr("高"), height: 80 },
                            { text: qsTr("中"), height: 60 },
                            { text: qsTr("很高"), height: 100 }
                        ]
                        
                        Rectangle {
                            width: 60
                            height: modelData.height
                            radius: 5
                            color: "#E91E63"
                            
                            Text {
                                text: modelData.text
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 12
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("Row 会自动对齐到顶部,不同高度的元素从顶部开始排列")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 5. 混合元素类型
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("5. 混合元素类型")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 15
                    
                    // 图标占位符
                    Rectangle {
                        width: 50
                        height: 50
                        radius: 25
                        color: "#673AB7"
                        
                        Text {
                            text: "📱"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                        }
                    }
                    
                    Text {
                        text: qsTr("带图标的文本内容")
                        font.pixelSize: 18
                        anchors.verticalCenter: parent.verticalCenter
                        color: "#333"
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        radius: 5
                        color: "#2196F3"
                        
                        Text {
                            text: qsTr("按钮")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: console.log("按钮被点击")
                        }
                    }
                }
                
                Text {
                    text: qsTr("Row 可以包含任意类型的元素:Rectangle、Text、Image等")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 6. 动态元素
            Column {
                width: parent.width
                spacing: 15
                
                Text {
                    text: qsTr("6. 动态元素")
                    font {
                        pixelSize: 18
                        bold: true
                    }
                    color: "#2196F3"
                }
                
                Row {
                    id: dynamicRow
                    
                    property int itemCount: 3
                    
                    spacing: 10
                    
                    Repeater {
                        model: dynamicRow.itemCount
                        
                        Rectangle {
                            width: 50
                            height: 50
                            radius: 5
                            color: "#795548"
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.bold: true
                            }
                        }
                    }
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 60
                        height: 30
                        radius: 5
                        color: "#4CAF50"
                        
                        Text {
                            text: qsTr("添加")
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicRow.itemCount < 8) {
                                    dynamicRow.itemCount++
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        radius: 5
                        color: "#F44336"
                        
                        Text {
                            text: qsTr("删除")
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicRow.itemCount > 1) {
                                    dynamicRow.itemCount--
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: qsTr("使用 Repeater 可以动态生成 Row 中的元素")
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}