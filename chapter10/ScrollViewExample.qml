import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "ScrollView 示例"
    
    Rectangle {
        anchors.fill: parent
        color: "#f0f0f0"
        
        Column {
            anchors.centerIn: parent
            spacing: 30
            
            Text {
                text: "ScrollView 滚动视图示例"
                font.pixelSize: 24
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 基本ScrollView示例
            Rectangle {
                width: 700
                height: 200
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 10
                    
                    Text {
                        text: "基本ScrollView"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    ScrollView {
                        width: parent.width - 40
                        height: 150
                        clip: true
                        
                        contentWidth: 1000
                        contentHeight: 300
                        
                        Rectangle {
                            width: 1000
                            height: 300
                            color: "#e8f4fd"
                            border.color: "#3498db"
                            border.width: 2
                            radius: 5
                            
                            Text {
                                anchors.centerIn: parent
                                text: "这是一个大于ScrollView的内容区域\n宽度: 1000px, 高度: 300px\n可以通过滚动条查看完整内容"
                                font.pixelSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                color: "#2c3e50"
                            }
                        }
                    }
                }
            }
            
            // ListView与ScrollView结合示例
            Rectangle {
                width: 700
                height: 250
                color: "white"
                border.color: "#ddd"
                border.width: 1
                radius: 10
                
                Column {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 10
                    
                    Text {
                        text: "ListView 滚动示例"
                        font.pixelSize: 18
                        font.bold: true
                    }
                    
                    ScrollView {
                        width: parent.width - 40
                        height: 200
                        clip: true
                        
                        ListView {
                            model: ListModel {
                                id: listModel
                                Component.onCompleted: {
                                    for (var i = 1; i <= 50; i++) {
                                        append({
                                            title: "列表项 " + i,
                                            description: "这是第 " + i + " 个列表项的描述信息"
                                        })
                                    }
                                }
                            }
                            
                            delegate: customDelegate
                        }
                    }
                }
            }
        }
    }
    
    // 自定义委托
    Component {
        id: customDelegate
        
        Rectangle {
            width: ListView.view.width
            height: 60
            color: index % 2 === 0 ? "#f8f9fa" : "white"
            border.color: "#e9ecef"
            border.width: 1
            
            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: 15
                spacing: 15
                
                Rectangle {
                    width: 40
                    height: 40
                    radius: 20
                    color: "#3498db"
                    
                    Text {
                        anchors.centerIn: parent
                        text: index + 1
                        color: "white"
                        font.bold: true
                    }
                }
                
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 5
                    
                    Text {
                        text: model.title
                        font.pixelSize: 16
                        font.bold: true
                        color: "#2c3e50"
                    }
                    
                    Text {
                        text: model.description
                        font.pixelSize: 12
                        color: "#7f8c8d"
                    }
                }
            }
            
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                
                onEntered: parent.color = "#e3f2fd"
                onExited: parent.color = index % 2 === 0 ? "#f8f9fa" : "white"
                onClicked: {
                    console.log("点击了:", model.title)
                }
            }
        }
    }
}