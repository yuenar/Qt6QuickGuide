/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   异步编程示例
 * 文件名:     AsyncExample.qml
 * 模块功能:  
 *             - 演示Qt Quick中的异步编程模式
 *             - 展示任务管理和进度跟踪
 *             - 实现动态组件加载和数据绑定
 * 创建者:     zhangyu
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      异步编程演示应用，展示任务队列管理和异步执行模式
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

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
            
            // 标题
            Text {
                text: "异步编程示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 主要内容区域：任务管理界面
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
                    
                    // 操作按钮行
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
                                // 遍历所有等待中的任务并启动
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
                    
                    // 任务列表：显示所有任务的状态和进度
                    ListView {
                        id: taskListView
                        width: parent.width
                        height: 250
                        model: ListModel {
                            id: taskListModel
                        }
                        
                        // 任务项委托：使用Loader动态加载TaskView
                        delegate: Item {
                            width: parent.width
                            height: 80
                            
                            // 组件完成时加载任务视图
                            Component.onCompleted: {
                                loadTaskView(model.name, model.status, model.progress)
                            }
                          
                            // 数据变化监听：实时更新任务状态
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
                            
                            // 动态加载器：异步加载TaskView组件
                            Loader {
                                id: taskViewLoader
                                anchors.fill: parent
                            }
                            
                            // 加载任务视图的函数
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
    
    // 动态加载TaskView.qml的函数：演示组件的异步加载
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
    
    // 添加任务的函数：向任务列表添加新任务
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
    
    // 启动任务的函数：模拟异步任务执行
    function startTask(index) {
        // 创建定时器模拟异步任务
        var timer = Qt.createQmlObject("import QtQuick 2.0; Timer {}", parent)
        timer.interval = 100      // 100ms间隔
        timer.repeat = true       // 重复执行
        timer.triggered.connect(function() {
            var item = taskListModel.get(index)
            if (item.progress < 100) {
                // 随机增加进度，模拟任务执行
                item.progress += Math.random() * 10
                if (item.progress >= 100) {
                    item.progress = 100
                    item.status = "完成"
                    timer.stop()      // 停止定时器
                    timer.destroy()   // 销毁定时器对象
                }
            }
        })
        timer.start()
    }
}