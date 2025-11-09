/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   对象池模式演示页面
 * 文件名:     ObjectPoolExample.qml
 * 模块功能:  
 * 			- 演示对象池设计模式
 * 			- 展示对象复用机制
 * 			- 提供可视化对象状态
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      展示对象池模式在QML中的应用和性能优势
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick 
import QtQuick.Controls 
import QtQuick.Layouts 
import ObjectPoolExample 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 1000
    height: 700
    visible: true
    title: "第16章：对象池模式演示"

    ObjectPool {
        id: objectPool
        
        // 对象池实例
    }

    ColumnLayout {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            // 标题文本
            text: "对象池模式演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        GridLayout {
            // 统计信息显示区
            columns: 3
            columnSpacing: 40
            rowSpacing: 10
            Layout.alignment: Qt.AlignHCenter
            
            // 池中对象数量统计
            Text { text: "池中对象数量:"; font.bold: true }
            Text { text: objectPool.poolSize; color: "blue"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightblue" }
            
            // 活跃对象数量统计
            Text { text: "活跃对象数量:"; font.bold: true }
            Text { text: objectPool.activeObjects; color: "red"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightcoral" }
            
            // 总创建数量统计
            Text { text: "总创建数量:"; font.bold: true }
            Text { text: objectPool.totalCreated; color: "green"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightgreen" }
        }

        RowLayout {
            // 控制按钮区
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            
            Button {
                // 创建10个测试对象
                text: "创建10个对象"
                onClicked: objectPool.createTestObjects(10)
            }
            
            Button {
                // 创建50个测试对象
                text: "创建50个对象"
                onClicked: objectPool.createTestObjects(50)
            }
            
            Button {
                // 释放所有活跃对象
                text: "释放所有对象"
                onClicked: objectPool.releaseAllObjects()
            }
        }

        ScrollView {
            // 可视化显示区域
            Layout.fillWidth: true
            Layout.fillHeight: true
            
            Rectangle {
                // 可视化容器
                width: Math.max(parent.width, 800)
                height: Math.max(parent.height, 400)
                color: "#f8f8f8"
                border.color: "gray"
                border.width: 1
                
                Column {
                    // 可视化内容布局
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 20
                    
                    Text {
                        // 可视化标题
                        text: "对象池可视化"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    Row {
                        // 池中对象可视化
                        spacing: 10
                        
                        Text {
                            // 池中对象标签
                            text: "池中对象:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.bold: true
                        }
                        
                        Repeater {
                            // 池中对象重复器
                            model: objectPool.poolSize
                            
                            Rectangle {
                                // 池中对象可视化元素
                                width: 30
                                height: 30
                                color: "lightblue"
                                border.color: "blue"
                                border.width: 1
                                radius: 5
                                
                                Text {
                                    // 池中对象标识
                                    anchors.centerIn: parent
                                    text: "P"
                                    font.bold: true
                                    color: "blue"
                                }
                            }
                        }
                    }
                    
                    Row {
                        // 活跃对象可视化
                        spacing: 10
                        
                        Text {
                            // 活跃对象标签
                            text: "活跃对象:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.bold: true
                        }
                        
                        Repeater {
                            // 活跃对象重复器
                            model: objectPool.activeObjects
                            
                            Rectangle {
                                // 活跃对象可视化元素
                                width: 30
                                height: 30
                                color: "lightcoral"
                                border.color: "red"
                                border.width: 1
                                radius: 5
                                
                                Text {
                                    // 活跃对象标识
                                    anchors.centerIn: parent
                                    text: "A"
                                    font.bold: true
                                    color: "red"
                                }
                                
                                SequentialAnimation on scale {
                                    // 活跃对象的脉冲动画效果
                                    running: true
                                    loops: Animation.Infinite
                                    NumberAnimation { to: 1.2; duration: 1000 }
                                    NumberAnimation { to: 1.0; duration: 1000 }
                                }
                            }
                        }
                    }
                }
            }
        }

        Text {
            // 对象池优势说明
            text: "对象池模式优势：\n" +
                  "• 减少对象创建和销毁的开销\n" +
                  "• 控制内存使用，避免内存碎片\n" +
                  "• 提高应用程序性能\n" +
                  "• 适用于频繁创建/销毁的对象"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
