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

        Text {
            text: "C++ 与 QML 集成示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
        }

        // C++ 属性绑定
        GroupBox {
            title: "C++ 属性绑定"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                Text {
                    text: "消息: " + cppBackend.message
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                Text {
                    text: "计数器: " + cppBackend.counter
                    font.pixelSize: 14
                }

                ProgressBar {
                    width: parent.width
                    value: cppBackend.counter % 100 / 100
                }
            }
        }

        // C++ 方法调用
        GroupBox {
            title: "C++ 方法调用"
            width: parent.width

            Column {
                spacing: 10
                width: parent.width

                Button {
                    text: "获取用户数据"
                    width: parent.width
                    onClicked: {
                        userDataText.text = cppBackend.getUserData()
                    }
                }

                Text {
                    id: userDataText
                    text: "点击按钮获取数据"
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                Button {
                    text: "执行操作"
                    width: parent.width
                    onClicked: {
                        cppBackend.performAction("QML 按钮点击")
                    }
                }
            }
        }

        // C++ 信号处理
        GroupBox {
            title: "C++ 信号处理"
            width: parent.width

            Column {
                spacing: 8
                width: parent.width

                Text {
                    id: signalText
                    text: "等待 C++ 信号..."
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                    width: parent.width
                }

                ListView {
                    id: signalListView
                    width: parent.width
                    height: 100
                    model: signalListModel
                    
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

    // 处理 C++ 信号
    Connections {
        target: cppBackend
        
        function onDataReady(data, value) {
            signalText.text = "收到 C++ 信号 - 数据: " + data + ", 值: " + value
            signalListModel.insert(0, {display: "信号: " + data + " (值: " + value + ")"})
            
            // 保持列表不超过10项
            if (signalListModel.count > 10) {
                signalListModel.remove(9)
            }
        }
    }

    ListModel {
        id: signalListModel
    }
}