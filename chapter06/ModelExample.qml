import QtQuick
import QtQuick.Window

Window {
    width: 500
    height: 700
    visible: true
    title: qsTr("动态模型操作示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        Text {
            text: "待办事项列表"
            font.pixelSize: 24
            font.bold: true
        }
        
        Row {
            width: parent.width
            spacing: 10
            
            Rectangle {
                width: parent.width - 90
                height: 45
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                TextInput {
                    id: taskInput
                    anchors.fill: parent
                    anchors.margins: 15
                    font.pixelSize: 14
                    verticalAlignment: TextInput.AlignVCenter
                    
                    Text {
                        text: "添加新任务..."
                        color: "#999"
                        font.pixelSize: 14
                        anchors.verticalCenter: parent.verticalCenter
                        visible: parent.text.length === 0
                    }
                    
                    Keys.onReturnPressed: {
                        addTask()
                    }
                }
            }
            
            Rectangle {
                width: 80
                height: 45
                color: "#2196F3"
                radius: 8
                
                Text {
                    text: "添加"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: addTask()
                }
            }
        }
        
        Rectangle {
            width: parent.width
            height: 550
            color: "white"
            radius: 10
            
            ListView {
                id: taskListView
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8
                clip: true
                
                model: ListModel {
                    id: taskModel
                    ListElement { task: "学习 QML 基础"; completed: false }
                    ListElement { task: "完成项目文档"; completed: false }
                    ListElement { task: "代码审查"; completed: true }
                }
                
                delegate: Rectangle {
                    width: taskListView.width - 20
                    height: 60
                    color: "#fafafa"
                    radius: 8
                    
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        Rectangle {
                            width: 30
                            height: 30
                            color: model.completed ? "#4CAF50" : "transparent"
                            border.color: model.completed ? "#4CAF50" : "#999"
                            border.width: 2
                            radius: 15
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: "✓"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 18
                                font.bold: true
                                visible: model.completed
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    taskModel.setProperty(index, "completed", !model.completed)
                                }
                            }
                        }
                        
                        Text {
                            text: model.task
                            font.pixelSize: 16
                            font.strikeout: model.completed
                            color: model.completed ? "#999" : "#333"
                            width: parent.width - 100
                            elide: Text.ElideRight
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        Rectangle {
                            width: 35
                            height: 35
                            color: "#F44336"
                            radius: 18
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: "×"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 24
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    taskModel.remove(index)
                                }
                            }
                        }
                    }
                }
            }
        }
        
        Row {
            width: parent.width
            spacing: 20
            
            Text {
                text: "总计: " + taskModel.count
                font.pixelSize: 14
                color: "#666"
            }
            
            Text {
                text: "已完成: " + getCompletedCount()
                font.pixelSize: 14
                color: "#4CAF50"
            }
            
            function getCompletedCount() {
                var count = 0
                for (var i = 0; i < taskModel.count; i++) {
                    if (taskModel.get(i).completed) {
                        count++
                    }
                }
                return count
            }
        }
    }
    
    function addTask() {
        if (taskInput.text.trim().length > 0) {
            taskModel.append({
                task: taskInput.text,
                completed: false
            })
            taskInput.text = ""
        }
    }
}