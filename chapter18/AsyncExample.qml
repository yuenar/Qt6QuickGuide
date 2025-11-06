import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "异步编程示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: "异步编程示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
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
                    
                    Text {
                        text: "任务管理器"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    Row {
                        spacing: 10
                        TextField {
                            id: taskNameField
                            width: 200
                            placeholderText: "输入任务名称"
                        }
                        
                        Button {
                            text: "添加任务"
                            onClicked: {
                                addTask(taskNameField.text)
                            }
                        }
                        
                        Button {
                            text: "开始所有任务"
                            onClicked: {
                                for (var i = 0; i < taskListModel.count; i++) {
                                    var item = taskListModel.get(i)
                                    if (item.status === "等待中") {
                                        item.status = "执行中"
                                        startTask(i)
                                    }
                                }
                            }
                        }
                    }
                    
                    ListView {
                        id: taskListView
                        width: parent.width
                        height: 250
                        model: ListModel {
                            id: taskListModel
                        }
                        
                        delegate: Item {
                            width: parent.width
                            height: 80
                            
                            Component.onCompleted: {
                                loadTaskView(model.name, model.status, model.progress)
                            }
                          
                            Connections {
                                target: model
                                function onStatusChanged() {
                                    if (taskViewLoader.item) {
                                        taskViewLoader.item.taskStatus = model.status
                                    }
                                }
                                function onProgressChanged() {
                                    if (taskViewLoader.item) {
                                        taskViewLoader.item.taskProgress = model.progress
                                    }
                                }
                            }
                            
                            Loader {
                                id: taskViewLoader
                                anchors.fill: parent
                            }
                            
                            function loadTaskView(name, status, progress) {
                                taskViewLoader.source = "TaskView.qml"
                                taskViewLoader.onLoaded.connect(function() {
                                    if (taskViewLoader.item) {
                                        taskViewLoader.item.taskName = name
                                        taskViewLoader.item.taskStatus = status
                                        taskViewLoader.item.taskProgress = progress
                                    }
                                })
                            }
                        }
                    }
                }
            }
        }
    }
    
    // 动态加载TaskView.qml的函数
    function loadTaskView(taskName, taskStatus, taskProgress) {
        var component = Qt.createComponent("TaskView.qml")
        if (component.status === Component.Ready) {
            var taskView = component.createObject(taskListView, {
                "taskName": taskName,
                "taskStatus": taskStatus,
                "taskProgress": taskProgress
            })
            return taskView
        } else if (component.status === Component.Error) {
            console.log("Error loading TaskView:", component.errorString())
        }
        return null
    }
    
    // 添加任务的函数
    function addTask(taskName) {
        if (taskName.trim() !== "") {
            taskListModel.append({
                name: taskName,
                status: "等待中",
                progress: 0
            })
            taskNameField.text = ""
        }
    }
    
    function startTask(index) {
        var timer = Qt.createQmlObject("import QtQuick 2.0; Timer {}", parent)
        timer.interval = 100
        timer.repeat = true
        timer.triggered.connect(function() {
            var item = taskListModel.get(index)
            if (item.progress < 100) {
                item.progress += Math.random() * 10
                if (item.progress >= 100) {
                    item.progress = 100
                    item.status = "完成"
                    timer.stop()
                    timer.destroy()
                }
            }
        })
        timer.start()
    }
}