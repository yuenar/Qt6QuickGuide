import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 400
    height: 500
    visible: true
    title: qsTr("WorkerScript 示例")

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "WorkerScript 示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        GroupBox {
            title: "后台计算任务"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                SpinBox {
                    id: fibInput
                    width: parent.width
                    from: 1
                    to: 40
                    value: 30
                }

                Button {
                    text: "计算斐波那契数列"
                    width: parent.width
                    onClicked: {
                        resultText.text = "计算中..."
                        progressBar.visible = true
                        workerScript.running = true
                        worker.sendMessage({ n: fibInput.value })
                    }
                }

                Text {
                    id: resultText
                    text: "点击按钮开始计算"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                ProgressBar {
                    id: progressBar
                    width: parent.width
                    indeterminate: true
                    visible: false
                }
            }
        }

        GroupBox {
            title: "任务状态"
            width: parent.width

            Column {
                spacing: 8
                width: parent.width

                Text {
                    text: "计算状态: " + (workerScript.running ? "运行中" : "空闲")
                    font.pixelSize: 12
                }

                Text {
                    text: "最后结果: " + (workerScript.lastResult || "无")
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }
            }
        }
    }

    WorkerScript {
        id: worker
        source: "worker.js"

        onMessage: function(messageObject) {
            resultText.text = "斐波那契 F(" + fibInput.value + ") = " + messageObject.result
            progressBar.visible = false
            workerScript.lastResult = messageObject.result
            workerScript.running = false
        }
    }

    QtObject {
        id: workerScript
        property bool running: false
        property string lastResult: ""
    }
}