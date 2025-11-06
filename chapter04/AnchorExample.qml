/**************************************************************************
 * Copyright(C), 2025, BNE
 * 模块名称:   Anchor锚点布局示例
 * 文件名:     AnchorExample.qml
 * 模块功能:  
 *          - 展示Anchor锚点布局的基本用法
 *          - 演示相对定位和填充布局
 *          - 展示复杂响应式界面布局
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Qt Quick布局教程第4章示例
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-06
 *    修改内容: 初版,创建文件,按编码规范重构
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: root
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("Anchor 锚点布局示例")
    color: "#f5f5f5"
    
    // 标题栏
    Rectangle {
        id: header
        
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
        }
        
        height: 60
        color: "#2196F3"
        
        Text {
            text: qsTr("Anchor 锚点布局示例")
            anchors.centerIn: parent
            color: "white"
            font {
                pixelSize: 20
                bold: true
            }
        }
    }
    
    // 左侧边栏
    Rectangle {
        id: sidebar
        
        anchors {
            left: parent.left
            top: header.bottom
            bottom: footer.top
        }
        
        width: 200
        color: "#424242"
        
        Column {
            anchors {
                fill: parent
                margins: 10
            }
            
            spacing: 5
            
            Text {
                text: qsTr("导航菜单")
                color: "white"
                font {
                    pixelSize: 16
                    bold: true
                }
                anchors.horizontalCenter: parent.horizontalCenter
                bottomPadding: 10
            }
            
            Repeater {
                model: [qsTr("首页"), qsTr("设置"), qsTr("关于"), qsTr("帮助")]
                
                Rectangle {
                    width: parent.width - 20
                    height: 40
                    radius: 5
                    color: mouseArea.containsMouse ? "#616161" : "transparent"
                    
                    Text {
                        text: modelData
                        anchors {
                            left: parent.left
                            leftMargin: 15
                            verticalCenter: parent.verticalCenter
                        }
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        id: mouseArea
                        
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: console.log("点击了:", modelData)
                    }
                }
            }
        }
    }
    
    // 主内容区域
    Rectangle {
        id: mainContent
        
        anchors {
            left: sidebar.right
            right: parent.right
            top: header.bottom
            bottom: footer.top
        }
        
        color: "white"
        
        Flickable {
            anchors {
                fill: parent
                margins: 20
            }
            
            contentHeight: contentColumn.height
            
            Column {
                id: contentColumn
                
                width: parent.width
                spacing: 30
                
                // 1. 居中对齐示例
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "#e3f2fd"
                    
                    Text {
                        text: qsTr("1. 居中对齐示例")
                        anchors {
                            top: parent.top
                            left: parent.left
                            margins: 15
                        }
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#1976D2"
                    }
                    
                    Rectangle {
                        id: centerBox
                        
                        width: 100
                        height: 100
                        radius: 10
                        color: "#2196F3"
                        anchors.centerIn: parent
                        
                        Text {
                            text: qsTr("居中")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    Text {
                        text: "anchors.centerIn: parent"
                        anchors {
                            bottom: parent.bottom
                            horizontalCenter: parent.horizontalCenter
                            bottomMargin: 10
                        }
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
                
                // 2. 相对定位示例
                Rectangle {
                    width: parent.width
                    height: 250
                    radius: 8
                    color: "#e8f5e9"
                    
                    Text {
                        text: qsTr("2. 相对定位示例")
                        anchors {
                            top: parent.top
                            left: parent.left
                            margins: 15
                        }
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#388E3C"
                    }
                    
                    // 中心参考点
                    Rectangle {
                        id: centerRef
                        
                        width: 80
                        height: 80
                        radius: 8
                        color: "#4CAF50"
                        anchors.centerIn: parent
                        
                        Text {
                            text: qsTr("中心")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 右侧
                    Rectangle {
                        width: 70
                        height: 70
                        radius: 8
                        color: "#66BB6A"
                        anchors {
                            left: centerRef.right
                            leftMargin: 15
                            verticalCenter: centerRef.verticalCenter
                        }
                        
                        Text {
                            text: qsTr("右")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 左侧
                    Rectangle {
                        width: 70
                        height: 70
                        radius: 8
                        color: "#66BB6A"
                        anchors {
                            right: centerRef.left
                            rightMargin: 15
                            verticalCenter: centerRef.verticalCenter
                        }
                        
                        Text {
                            text: qsTr("左")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 下方
                    Rectangle {
                        width: 70
                        height: 70
                        radius: 8
                        color: "#66BB6A"
                        anchors {
                            top: centerRef.bottom
                            topMargin: 15
                            horizontalCenter: centerRef.horizontalCenter
                        }
                        
                        Text {
                            text: qsTr("下")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                    
                    // 上方
                    Rectangle {
                        width: 70
                        height: 70
                        radius: 8
                        color: "#66BB6A"
                        anchors {
                            bottom: centerRef.top
                            bottomMargin: 15
                            horizontalCenter: centerRef.horizontalCenter
                        }
                        
                        Text {
                            text: qsTr("上")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                }
                
                // 3. 填充布局示例
                Rectangle {
                    width: parent.width
                    height: 200
                    radius: 8
                    color: "#fff3e0"
                    
                    Text {
                        text: qsTr("3. 填充布局示例")
                        anchors {
                            top: parent.top
                            left: parent.left
                            margins: 15
                        }
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#F57C00"
                    }
                    
                    Rectangle {
                        anchors {
                            fill: parent
                            margins: 40
                        }
                        radius: 8
                        color: "#FF9800"
                        
                        Text {
                            text: "anchors.fill: parent\nanchors.margins: 40"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                }
                
                // 4. 边距示例
                Rectangle {
                    width: parent.width
                    height: 250
                    radius: 8
                    color: "#f3e5f5"
                    
                    Text {
                        text: qsTr("4. 不同边距示例")
                        anchors {
                            top: parent.top
                            left: parent.left
                            margins: 15
                        }
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#7B1FA2"
                    }
                    
                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            leftMargin: 30
                            topMargin: 50
                        }
                        width: 100
                        height: 60
                        radius: 5
                        color: "#9C27B0"
                        
                        Text {
                            text: qsTr("左上\nmargin")
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                    
                    Rectangle {
                        anchors {
                            right: parent.right
                            bottom: parent.bottom
                            rightMargin: 30
                            bottomMargin: 30
                        }
                        width: 100
                        height: 60
                        radius: 5
                        color: "#9C27B0"
                        
                        Text {
                            text: qsTr("右下\nmargin")
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                    
                    Rectangle {
                        anchors {
                            horizontalCenter: parent.horizontalCenter
                            verticalCenter: parent.verticalCenter
                        }
                        width: 120
                        height: 60
                        radius: 5
                        color: "#9C27B0"
                        
                        Text {
                            text: qsTr("中心位置")
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                    }
                }
            }
        }
    }
    
    // 底部状态栏
    Rectangle {
        id: footer
        
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        
        height: 40
        color: "#757575"
        
        Text {
            text: qsTr("锚点布局可以创建灵活的响应式界面")
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 14
        }
    }
}