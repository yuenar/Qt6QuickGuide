
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   C++与QML集成示例
 * 文件名:     CppIntegrationExample.qml
 * 模块功能:
 * 			- 演示C++属性在QML中的绑定
 * 			- 展示QML调用C++方法
 * 			- 演示C++信号在QML中的处理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示C++与QML的基本交互
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 500
    visible: true
    title: qsTr("C++ 集成示例")

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // 标题文本
        Text {
            text: "C++ 与 QML 集成示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        // C++ 属性绑定 - 演示QML绑定到C++对象的属性
        GroupBox {
            title: "C++ 属性绑定"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                // 绑定到C++对象的message属性
                Text {
                    text: "消息: " + cppBackend.message
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                // 绑定到C++对象的counter属性
                Text {
                    text: "计数器: " + cppBackend.counter
                    font.pixelSize: 14
                }

                // 进度条绑定到C++计数器值
                ProgressBar {
                    width: parent.width
                    value: cppBackend.counter % 100 / 100 // 将计数器转换为0-1的进度值
                }
            }
        }

        // C++ 方法调用 - 演示QML调用C++方法
        GroupBox {
            title: "C++ 方法调用"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                // 调用C++方法获取数据
                Button {
                    text: "获取用户数据"
                    width: parent.width
                    onClicked: {
                        // 调用C++的Q_INVOKABLE方法
                        userDataText.text = cppBackend.getUserData()
                    }
                }

                // 显示从C++获取的数据
                Text {
                    id: userDataText
                    text: "点击按钮获取数据"
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                // 调用C++方法执行操作
                Button {
                    text: "执行操作"
                    width: parent.width
                    onClicked: {
                        // 调用C++方法并传递参数
                        cppBackend.performAction("QML 按钮点击")
                    }
                }
            }
        }

        // C++ 信号处理 - 演示处理C++发出的信号
        GroupBox {
            title: "C++ 信号处理"
            width: parent.width

            Column {
                spacing: 8
                width: parent.width

                // 显示最新的信号信息
                Text {
                    id: signalText
                    text: "等待 C++ 信号..."
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                // 信号历史列表
                ListView {
                    id: signalListView
                    width: parent.width
                    height: 100
                    model: signalListModel

                    // 信号项委托
                    delegate: Text {
                        text: model.display
                        font.pixelSize: 10
                        wrapMode: Text.WordWrap
                        width: parent.width
                    }
                }
            }
        }
    }

    // 处理 C++ 信号 - 使用Connections对象监听C++信号
    Connections {
        target: cppBackend // 连接到C++后端对象

        // 处理dataReady信号
        function onDataReady(data, value) {
            signalText.text = "收到 C++ 信号 - 数据: " + data + ", 值: " + value
            signalListModel.insert(0, {
                                       "display": "信号: " + data + " (值: " + value + ")"
                                   })

            // 保持列表不超过10项
            if (signalListModel.count > 10) {
                signalListModel.remove(9)
            }
        }
    }

    // 信号历史数据模型
    ListModel {
        id: signalListModel
    }
}
