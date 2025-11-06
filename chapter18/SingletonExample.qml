import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "单例模式示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: "单例模式示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Rectangle {
                width: 400
                height: 300
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 15
                    
                    Text {
                        text: "配置管理器"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    Row {
                        spacing: 10
                        Text {
                            text: "应用名称:"
                            width: 100
                        }
                        TextField {
                            id: appNameField
                            width: 200
                            text: "QtQuick应用"
                        }
                    }
                    
                    Row {
                        spacing: 10
                        Text {
                            text: "版本号:"
                            width: 100
                        }
                        TextField {
                            id: versionField
                            width: 200
                            text: "1.0.0"
                        }
                    }
                    
                    Row {
                        spacing: 10
                        Text {
                            text: "调试模式:"
                            width: 100
                        }
                        CheckBox {
                            id: debugCheckBox
                            checked: true
                        }
                    }
                    
                    Row {
                        spacing: 10
                        Button {
                            text: "保存配置"
                            onClicked: {
                                console.log("配置已保存")
                                console.log("应用名称:", appNameField.text)
                                console.log("版本号:", versionField.text)
                                console.log("调试模式:", debugCheckBox.checked)
                            }
                        }
                        
                        Button {
                            text: "加载配置"
                            onClicked: {
                                console.log("配置已加载")
                            }
                        }
                    }
                }
            }
        }
    }
}