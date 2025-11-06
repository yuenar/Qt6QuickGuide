import QtQuick 
import QtQuick.Controls 
import QtQuick.Layouts 
import Chapter16.ObjectPool 1.0

ApplicationWindow {
    id: window
    width: 1000
    height: 700
    visible: true
    title: "第16章：对象池模式演示"

    ObjectPool {
        id: objectPool
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "对象池模式演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        // 统计信息
        GridLayout {
            columns: 3
            columnSpacing: 40
            rowSpacing: 10
            Layout.alignment: Qt.AlignHCenter
            
            Text { text: "池中对象数量:"; font.bold: true }
            Text { text: objectPool.poolSize; color: "blue"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightblue" }
            
            Text { text: "活跃对象数量:"; font.bold: true }
            Text { text: objectPool.activeObjects; color: "red"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightcoral" }
            
            Text { text: "总创建数量:"; font.bold: true }
            Text { text: objectPool.totalCreated; color: "green"; font.pixelSize: 18 }
            Rectangle { width: 20; height: 20; color: "lightgreen" }
        }

        // 控制按钮
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 20
            
            Button {
                text: "创建10个对象"
                onClicked: objectPool.createTestObjects(10)
            }
            
            Button {
                text: "创建50个对象"
                onClicked: objectPool.createTestObjects(50)
            }
            
            Button {
                text: "释放所有对象"
                onClicked: objectPool.releaseAllObjects()
            }
        }

        // 可视化显示
        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            
            Rectangle {
                width: Math.max(parent.width, 800)
                height: Math.max(parent.height, 400)
                color: "#f8f8f8"
                border.color: "gray"
                border.width: 1
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 20
                    
                    Text {
                        text: "对象池可视化"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    // 池中对象可视化
                    Row {
                        spacing: 10
                        
                        Text {
                            text: "池中对象:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.bold: true
                        }
                        
                        Repeater {
                            model: objectPool.poolSize
                            
                            Rectangle {
                                width: 30
                                height: 30
                                color: "lightblue"
                                border.color: "blue"
                                border.width: 1
                                radius: 5
                                
                                Text {
                                    anchors.centerIn: parent
                                    text: "P"
                                    font.bold: true
                                    color: "blue"
                                }
                            }
                        }
                    }
                    
                    // 活跃对象可视化
                    Row {
                        spacing: 10
                        
                        Text {
                            text: "活跃对象:"
                            anchors.verticalCenter: parent.verticalCenter
                            font.bold: true
                        }
                        
                        Repeater {
                            model: objectPool.activeObjects
                            
                            Rectangle {
                                width: 30
                                height: 30
                                color: "lightcoral"
                                border.color: "red"
                                border.width: 1
                                radius: 5
                                
                                Text {
                                    anchors.centerIn: parent
                                    text: "A"
                                    font.bold: true
                                    color: "red"
                                }
                                
                                // 活跃对象的动画效果
                                SequentialAnimation on scale {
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