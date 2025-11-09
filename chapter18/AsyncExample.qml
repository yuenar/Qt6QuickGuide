/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   异步编程示例
 * 文件名:     AsyncExample.qml
 * 模块功能:  
 *             - 演示Qt Quick中的异步编程模式
 *             - 展示任务管理和进度跟踪
 *             - 实现动态组件加载和数据绑定
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      异步编程演示应用，展示任务队列管理和异步执行模式
 * 历史记录:
 * 1、修改者:   OwenZhang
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
                            enabled: taskNameField.text.trim() !== ""
                            onClicked: {
                                addTask(taskNameField.text)
                            }
                        }
                        
                        Button {
                            text: "开始所有任务"
                            enabled: taskListModel.count > 0
                            onClicked: {
                                // 遍历所有等待中的任务并启动
                                for (var i = 0; i < taskListModel.count; i++) {
                                    var item = taskListModel.get(i)
                                    if (item.status === "等待中") {
                                        taskListModel.setProperty(i, "status", "执行中")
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
                        
                        // 任务项委托：直接使用TaskView组件
                        delegate: TaskView {
                            width: parent.width
                            height: 80
                            
                            // 数据绑定：直接绑定模型数据
                            taskName: model.name
                            taskStatus: model.status
                            taskProgress: model.progress
                            
                            // 任务开始信号处理
                            onTaskStarted: {
                                taskListModel.setProperty(index, "status", "执行中")
                                startTask(index)
                            }
                            
                            // 任务停止信号处理
                            onTaskStopped: {
                                taskListModel.setProperty(index, "status", "等待中")
                                taskListModel.setProperty(index, "progress", 0)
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
        var timer = Qt.createQmlObject("import QtQuick; Timer {}", taskListView)
        timer.interval = 100      // 100ms间隔
        timer.repeat = true       // 重复执行
        timer.triggered.connect(function() {
            if (index < taskListModel.count) {
                var item = taskListModel.get(index)
                if (item && item.status === "执行中" && item.progress < 100) {
                    // 随机增加进度，模拟任务执行
                    var newProgress = Math.min(100, item.progress + Math.random() * 10)
                    taskListModel.setProperty(index, "progress", newProgress)
                    
                    if (newProgress >= 100) {
                        taskListModel.setProperty(index, "status", "完成")
                        timer.stop()      // 停止定时器
                        timer.destroy()   // 销毁定时器对象
                    }
                } else {
                    timer.stop()
                    timer.destroy()
                }
            } else {
                timer.stop()
                timer.destroy()
            }
        })
        timer.start()
    }
}