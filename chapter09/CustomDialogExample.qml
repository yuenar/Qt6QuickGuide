

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   对话框组件示例
 * 文件名:     CustomDialogExample.qml
 * 模块功能:
 * 			- 演示自定义对话框组件的使用
 * 			- 展示不同类型的对话框
 * 			- 演示对话框的交互功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示对话框组件的实际应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("对话框组件示例")
    color: "#f5f5f5"

    Column {
        anchors.centerIn: parent
        spacing: 20

        // 页面标题
        Text {
            text: "对话框组件示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        // 基本对话框触发按钮 - 蓝色主题
        Rectangle {
            width: 200
            height: 50
            color: "#2196F3"
            radius: 25

            Text {
                text: "显示基本对话框"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }

            MouseArea {
                anchors.fill: parent
                onClicked: basicDialog.dialogVisible = true
            }
        }

        // 确认对话框触发按钮 - 绿色主题
        Rectangle {
            width: 200
            height: 50
            color: "#4CAF50"
            radius: 25

            Text {
                text: "显示确认对话框"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }

            MouseArea {
                anchors.fill: parent
                onClicked: confirmDialog.dialogVisible = true
            }
        }

        // 警告对话框触发按钮 - 橙色主题
        Rectangle {
            width: 200
            height: 50
            color: "#FF9800"
            radius: 25

            Text {
                text: "显示警告对话框"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }

            MouseArea {
                anchors.fill: parent
                onClicked: warningDialog.dialogVisible = true
            }
        }

        // 删除确认对话框触发按钮 - 红色主题
        Rectangle {
            width: 200
            height: 50
            color: "#F44336"
            radius: 25

            Text {
                text: "显示删除对话框"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }

            MouseArea {
                anchors.fill: parent
                onClicked: deleteDialog.dialogVisible = true
            }
        }
    }

    // 基本对话框 - 只有确认按钮的简单提示
    CustomDialog {
        id: basicDialog
        title: "提示"
        message: "这是一个基本的对话框示例"
        confirmText: "好的"
        showCancel: false // 不显示取消按钮

        onConfirmed: {
            console.log("基本对话框已确认")
        }
    }

    // 确认对话框 - 标准的确认/取消对话框
    CustomDialog {
        id: confirmDialog
        title: "确认操作"
        message: "您确定要执行此操作吗?"
        confirmText: "确认"
        cancelText: "取消"

        onConfirmed: {
            console.log("操作已确认")
        }

        onCancelled: {
            console.log("操作已取消")
        }
    }

    // 警告对话框 - 带有警告信息的对话框
    CustomDialog {
        id: warningDialog
        title: "警告"
        message: "此操作可能会导致数据丢失,请谨慎操作!"
        confirmText: "继续"
        cancelText: "返回"

        onConfirmed: {
            console.log("继续执行警告操作")
        }

        onCancelled: {
            console.log("取消警告操作")
        }
    }

    // 删除确认对话框 - 危险操作的确认对话框
    CustomDialog {
        id: deleteDialog
        title: "确认删除"
        message: "确定要删除这个项目吗?此操作不可恢复!"
        confirmText: "删除"
        cancelText: "取消"

        onConfirmed: {
            console.log("项目已删除")
        }

        onCancelled: {
            console.log("取消删除")
        }
    }
}
