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
        
        Text {
            text: "对话框组件示例"
            font.pixelSize: 24
            font.bold: true
            color: "#333"
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        // 基本对话框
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
                onClicked: basicDialog.visible = true
            }
        }
        
        // 确认对话框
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
                onClicked: confirmDialog.visible = true
            }
        }
        
        // 警告对话框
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
                onClicked: warningDialog.visible = true
            }
        }
        
        // 删除确认对话框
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
                onClicked: deleteDialog.visible = true
            }
        }
    }
    
    // 基本对话框
    CustomDialog {
        id: basicDialog
        title: "提示"
        message: "这是一个基本的对话框示例"
        confirmText: "好的"
        showCancel: false
        
        onConfirmed: {
            console.log("基本对话框已确认")
        }
    }
    
    // 确认对话框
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
    
    // 警告对话框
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
    
    // 删除确认对话框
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