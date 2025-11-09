
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   WorkerScript工作线程示例
 * 文件名:     WorkerScriptExample.qml
 * 模块功能:
 * 			- 演示WorkerScript的后台计算功能
 * 			- 展示主线程与工作线程的消息传递
 * 			- 演示避免UI阻塞的异步计算
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示WorkerScript的基本用法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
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

        // 标题文本
        Text {
            text: "WorkerScript 示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        // 后台计算任务组 - 演示WorkerScript的使用
        GroupBox {
            title: "后台计算任务"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                // 数值输入控件 - 选择要计算的斐波那契数
                SpinBox {
                    id: fibInput
                    width: parent.width
                    from: 1
                    to: 40
                    value: 30
                }

                // 开始计算按钮
                Button {
                    text: "计算斐波那契数列"
                    width: parent.width
                    onClicked: {
                        resultText.text = "计算中..."
                        progressBar.visible = true
                        workerScript.running = true
                        // 向WorkerScript发送消息，开始后台计算
                        worker.sendMessage({
                                               "n": fibInput.value
                                           })
                    }
                }

                // 结果显示文本
                Text {
                    id: resultText
                    text: "点击按钮开始计算"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                // 进度指示器 - 显示计算进行中
                ProgressBar {
                    id: progressBar
                    width: parent.width
                    indeterminate: true // 不确定进度的动画
                    visible: false
                }
            }
        }

        // 任务状态组 - 显示WorkerScript的状态信息
        GroupBox {
            title: "任务状态"
            width: parent.width

            Column {
                spacing: 8
                width: parent.width

                // 计算状态显示
                Text {
                    text: "计算状态: " + (workerScript.running ? "运行中" : "空闲")
                    font.pixelSize: 12
                }

                // 最后结果显示
                Text {
                    text: "最后结果: " + (workerScript.lastResult || "无")
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }
            }
        }
    }

    // WorkerScript组件 - 在后台线程中执行JavaScript
    WorkerScript {
        id: worker
        source: "worker.js" // 指定工作线程的JavaScript文件

        // 处理来自工作线程的消息
        onMessage: function (messageObject) {
            resultText.text = "斐波那契 F(" + fibInput.value + ") = " + messageObject.result
            progressBar.visible = false
            workerScript.lastResult = messageObject.result
            workerScript.running = false
        }
    }

    // 状态管理对象 - 跟踪WorkerScript的状态
    QtObject {
        id: workerScript
        property bool running: false // 是否正在运行
        property string lastResult: "" // 最后的计算结果
    }
}
