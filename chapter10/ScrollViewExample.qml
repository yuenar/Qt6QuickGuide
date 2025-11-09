/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   ScrollView滚动视图示例
 * 文件名:     ScrollViewExample.qml
 * 模块功能:  
 * 			- 演示ScrollView的基本用法
 * 			- 展示滚动视图与ListView的结合
 * 			- 演示自定义滚动内容
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示滚动视图的使用方法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "ScrollView 示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 30
            
            // 标题文本
            Text {
                text: "ScrollView 滚动视图示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 基本ScrollView示例 - 演示基础滚动功能
            Rectangle {
                width: 700
                height: 200
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 10
                    
                    Text {
                        text: "基本ScrollView"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    // 滚动视图 - 内容超出视图大小时显示滚动条
                    ScrollView {
                        width: parent.width - 40
                        height: 150
                        clip: true  // 裁剪超出部分
                        
                        // 设置内容区域大小
                        contentWidth: 1000
                        contentHeight: 300
                        
                        // 滚动内容 - 大于ScrollView的矩形
                        Rectangle {
                            width: 1000
                            height: 300
                            color: "#e8f4fd"
                            border.color: "#3498db"
                            border.width: 2
                            radius: 5
                            
                            Text {
                                anchors.centerIn: parent
                                text: "这是一个大于ScrollView的内容区域\n宽度: 1000px, 高度: 300px\n可以通过滚动条查看完整内容"
                                font.pixelSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                color: "#2c3e50"
                            }
                        }
                    }
                }
            }
            
            // ListView与ScrollView结合示例 - 演示列表滚动
            Rectangle {
                width: 700
                height: 250
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 10
                    
                    Text {
                        text: "ListView 滚动示例"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    // 滚动视图包含ListView
                    ScrollView {
                        width: parent.width - 40
                        height: 200
                        clip: true
                        
                        // 列表视图 - 显示大量数据项
                        ListView {
                            model: ListModel {
                                id: listModel
                                // 动态生成50个列表项
                                Component.onCompleted: {
                                    for (var i = 1; i <= 50; i++) {
                                        append({
                                            title: "列表项 " + i,
                                            description: "这是第 " + i + " 个列表项的描述信息"
                                        })
                                    }
                                }
                            }
                            
                            delegate: customDelegate
                        }
                    }
                }
            }
        }
    }
    
    // 自定义委托 - 定义列表项的外观
    Component {
        id: customDelegate
        
        Rectangle {
            width: ListView.view.width
            height: 60
            // 交替背景色
            color: index % 2 === 0 ? "#f8f9fa" : "white"
            border.color: "#e9ecef"
            border.width: 1
            
            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: 15
                spacing: 15
                
                // 圆形编号图标
                Rectangle {
                    width: 40
                    height: 40
                    radius: 20
                    color: "#3498db"
                    
                    Text {
                        anchors.centerIn: parent
                        text: index + 1
                        color: "white"
                        font.bold: true
                    }
                }
                
                // 文本信息列
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 5
                    
                    // 标题文本
                    Text {
                        text: model.title
                        font.pixelSize: 16
                        font.bold: true
                        color: "#2c3e50"
                    }
                    
                    // 描述文本
                    Text {
                        text: model.description
                        font.pixelSize: 12
                        color: "#7f8c8d"
                    }
                }
            }
            
            // 鼠标交互区域
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                
                // 鼠标悬停效果
                onEntered: parent.color = "#e3f2fd"
                onExited: parent.color = index % 2 === 0 ? "#f8f9fa" : "white"
                onClicked: {
                    console.log("点击了:", model.title)
                }
            }
        }
    }
}