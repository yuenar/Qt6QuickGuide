import QtQuick
import QtQuick.Controls

GroupBox {
    title: "用户列表 (" + userModel.count + ")"
    
    property var userModel
    signal userSelected(int index)
    signal userRemoved(int index)
    
    ScrollView {
        anchors.fill: parent
        
        ListView {
            id: listView
            model: userModel
            
            delegate: Rectangle {
                width: listView.width
                height: 80
                color: mouseArea.containsMouse ? "#f0f0f0" : "white"
                border.color: "lightgray"
                border.width: 1
                
                Row {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 15
                    
                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 5
                        width: parent.width - 100
                        
                        Text {
                            text: model.name
                            font.pixelSize: 16
                            font.bold: true
                            elide: Text.ElideRight
                            width: parent.width
                        }
                        
                        Text {
                            text: model.email
                            font.pixelSize: 14
                            color: "gray"
                            elide: Text.ElideRight
                            width: parent.width
                        }
                        
                        Text {
                            text: "ID: " + model.id
                            font.pixelSize: 10
                            color: "lightgray"
                            elide: Text.ElideRight
                            width: parent.width
                        }
                    }
                    
                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 5
                        
                        Button {
                            text: "选择"
                            implicitWidth: 60
                            implicitHeight: 25
                            onClicked: userSelected(index)
                        }
                        
                        Button {
                            text: "删除"
                            implicitWidth: 60
                            implicitHeight: 25
                            onClicked: userRemoved(index)
                        }
                    }
                }
                
                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onDoubleClicked: userSelected(index)
                }
            }
            
            // 空状态提示
            Text {
                anchors.centerIn: parent
                text: "暂无用户数据\n点击'加载用户'按钮开始"
                color: "gray"
                font.pixelSize: 16
                horizontalAlignment: Text.AlignHCenter
                visible: listView.count === 0
            }
        }
    }
}