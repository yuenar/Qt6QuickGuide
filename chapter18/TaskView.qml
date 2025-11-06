import QtQuick
import QtQuick.Controls

Item {
    id: root
    width: 400
    height: 80
    
    property alias taskName: nameText.text
    property alias taskStatus: statusText.text
    property alias taskProgress: progressBar.value
    
    Rectangle {
        anchors.fill: parent
        color: "#f9f9f9"
        border.color: "#e0e0e0"
        border.width: 1
        radius: 8
        
        Row {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 15
            spacing: 20
            
            // 任务名称
            Text {
                id: nameText
                text: "任务名称"
                font.pixelSize: 14
                font.bold: true
                width: 120
                anchors.verticalCenter: parent.verticalCenter
            }
            
            // 任务状态
            Rectangle {
                width: 80
                height: 24
                radius: 12
                color: {
                    switch(statusText.text) {
                        case "等待中": return "#FFC107"
                        case "执行中": return "#2196F3"
                        case "完成": return "#4CAF50"
                        case "失败": return "#F44336"
                        default: return "#9E9E9E"
                    }
                }
                
                Text {
                    id: statusText
                    text: "等待中"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 12
                    font.bold: true
                }
            }
            
            // 进度条
            ProgressBar {
                id: progressBar
                width: 120
                height: 8
                from: 0
                to: 100
                value: 0
                anchors.verticalCenter: parent.verticalCenter
                
                background: Rectangle {
                    implicitWidth: 120
                    implicitHeight: 8
                    color: "#e0e0e0"
                    radius: 4
                }
                
                contentItem: Item {
                    implicitWidth: 120
                    implicitHeight: 8
                    
                    Rectangle {
                        width: progressBar.visualPosition * parent.width
                        height: parent.height
                        radius: 4
                        color: {
                            if (progressBar.value === 100) return "#4CAF50"
                            else if (progressBar.value > 0) return "#2196F3"
                            else return "#e0e0e0"
                        }
                    }
                }
            }
            
            // 进度百分比
            Text {
                text: Math.round(progressBar.value) + "%"
                font.pixelSize: 12
                color: "#666"
                width: 40
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        
        // 操作按钮
        Row {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 15
            spacing: 10
            
            Button {
                text: "开始"
                width: 50
                height: 30
                enabled: statusText.text === "等待中"
                onClicked: {
                    statusText.text = "执行中"
                    startTask()
                }
            }
            
            Button {
                text: "停止"
                width: 50
                height: 30
                enabled: statusText.text === "执行中"
                onClicked: {
                    statusText.text = "等待中"
                    progressBar.value = 0
                }
            }
        }
    }
    
    function startTask() {
        var timer = Qt.createQmlObject("import QtQuick 2.0; Timer {}", root)
        timer.interval = 100
        timer.repeat = true
        timer.triggered.connect(function() {
            if (statusText.text === "执行中" && progressBar.value < 100) {
                progressBar.value += Math.random() * 5
                if (progressBar.value >= 100) {
                    progressBar.value = 100
                    statusText.text = "完成"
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