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
        
        Text {
            text: "附加属性示例"
            font.pixelSize: 24
            font.bold: true
        }
        
        // Keys 附加属性
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: "white"
            radius: 8
            focus: true
            
            Text {
                id: keyText
                text: "按下键盘上的任意键"
                anchors.centerIn: parent
                font.pixelSize: 16
            }
            
            Keys.onPressed: function(event) {
                keyText.text = "按下了: " + event.text
            }
        }
        
        // Layout 附加属性
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 8
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                Rectangle {
                    Layout.preferredWidth: 100
                    Layout.fillHeight: true
                    color: "#2196F3"
                    radius: 5
                    
                    Text {
                        text: "固定宽度\n100px"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: "#4CAF50"
                    radius: 5
                    
                    Text {
                        text: "填充剩余\n空间"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                Rectangle {
                    Layout.preferredWidth: 150
                    Layout.fillHeight: true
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
        
        // ListView 附加属性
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
                
                delegate: Rectangle {
                    width: ListView.view.width
                    height: 30
                    color: ListView.isCurrentItem ? "#E3F2FD" : "#F5F5F5"
                    radius: 5
                    
                    Text {
                        text: "项目 " + (index + 1) + 
                              (ListView.isCurrentItem ? " (当前)" : "")
                        anchors.centerIn: parent
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: ListView.view.currentIndex = index
                    }
                }
            }
        }
    }
}
