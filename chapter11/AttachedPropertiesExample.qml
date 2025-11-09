

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   附加属性示例
 * 文件名:     AttachedPropertiesExample.qml
 * 模块功能:
 * 			- 演示Keys附加属性的键盘事件处理
 * 			- 展示Layout附加属性的布局控制
 * 			- 演示ListView附加属性的列表项状态
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示附加属性的使用方法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    width: 700
    height: 500
    visible: true
    title: "附加属性示例"
    color: "#f5f5f5"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20

        // 标题文本
        Text {
            text: "附加属性示例"
            font.pixelSize: 24
            font.bold: true
        }

        // Keys 附加属性 - 处理键盘事件
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: "white"
            radius: 8
            focus: true // 获取焦点以接收键盘事件

            Text {
                id: keyText
                text: "按下键盘上的任意键"
                anchors.centerIn: parent
                font.pixelSize: 16
            }

            // Keys附加属性 - 处理按键事件
            Keys.onPressed: function (event) {
                keyText.text = "按下了: " + event.text
            }
        }

        // Layout 附加属性 - 控制布局行为
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 8

            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10

                // 固定宽度的矩形 - 使用Layout.preferredWidth
                Rectangle {
                    Layout.preferredWidth: 100 // Layout附加属性 - 首选宽度
                    Layout.fillHeight: true // Layout附加属性 - 填充高度
                    color: "#2196F3"
                    radius: 5

                    Text {
                        text: "固定宽度\n100px"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }

                // 填充剩余空间的矩形 - 使用Layout.fillWidth
                Rectangle {
                    Layout.fillWidth: true // Layout附加属性 - 填充宽度
                    Layout.fillHeight: true // Layout附加属性 - 填充高度
                    color: "#4CAF50"
                    radius: 5

                    Text {
                        text: "填充剩余\n空间"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }

                // 另一个固定宽度的矩形
                Rectangle {
                    Layout.preferredWidth: 150 // Layout附加属性 - 首选宽度
                    Layout.fillHeight: true // Layout附加属性 - 填充高度
                    color: "#FF9800"
                    radius: 5

                    Text {
                        text: "固定宽度\n150px"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }
        }

        // ListView 附加属性 - 访问列表视图状态
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 150
            color: "white"
            radius: 8

            ListView {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 5
                clip: true

                model: 10

                // 委托项 - 使用ListView附加属性
                delegate: Rectangle {
                    id: delegateRoot

                    // 使用 id 明确引用附加属性
                    width: delegateRoot.ListView.view.width // 修正 width 绑定
                    height: 30
                    color: delegateRoot.ListView.isCurrentItem ? "#E3F2FD" : "#F5F5F5"
                    radius: 5

                    Text {
                        text: "项目 " + (index + 1)
                              + (delegateRoot.ListView.isCurrentItem ? " (当前)" : "")
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        // 使用 id 明确引用附加属性
                        onClicked: delegateRoot.ListView.view.currentIndex = index
                    }
                }
            }
        }
    }
}
