import QtQuick
import QtQuick.Window

Window {
    width: 600
    height: 500
    visible: true
    title: qsTr("Repeater 重复器示例")
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Column {
            spacing: 10
            
            Text {
                text: "数字模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }
            
            Row {
                spacing: 10
                
                Repeater {
                    model: 10
                    
                    Rectangle {
                        width: 50
                        height: 50
                        color: "#2196F3"
                        radius: 5
                        
                        Text {
                            text: index
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 20
                            font.bold: true
                        }
                    }
                }
            }
        }
        
        Column {
            spacing: 10
            
            Text {
                text: "列表模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }
            
            Column {
                spacing: 8
                
                Repeater {
                    model: ListModel {
                        ListElement { itemName: "首页"; icon: "🏠" }
                        ListElement { itemName: "搜索"; icon: "🔍" }
                        ListElement { itemName: "收藏"; icon: "⭐" }
                        ListElement { itemName: "设置"; icon: "⚙️" }
                    }
                    
                    Rectangle {
                        width: 540
                        height: 50
                        color: "#ffffff"
                        radius: 8
                        border.color: "#e0e0e0"
                        border.width: 1
                        
                        Row {
                            anchors.fill: parent
                            anchors.margins: 15
                            spacing: 15
                            
                            Text {
                                text: model.icon
                                font.pixelSize: 24
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            
                            Text {
                                text: model.itemName
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: parent.color = "#f5f5f5"
                            onExited: parent.color = "#ffffff"
                            onClicked: console.log("点击: " + model.itemName)
                        }
                    }
                }
            }
        }
        
        Column {
            spacing: 10
            
            Text {
                text: "JavaScript 数组"
                font.pixelSize: 18
                font.bold: true
            }
            
            Grid {
                columns: 4
                spacing: 10
                
                Repeater {
                    model: ["红", "橙", "黄", "绿", "青", "蓝", "紫", "粉"]
                    
                    Rectangle {
                        width: 60
                        height: 60
                        color: getColor(modelData)
                        radius: 30
                        
                        Text {
                            text: modelData
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                            font.bold: true
                        }
                        
                        function getColor(name) {
                            var colors = {
                                "红": "#F44336", "橙": "#FF9800",
                                "黄": "#FFEB3B", "绿": "#4CAF50",
                                "青": "#00BCD4", "蓝": "#2196F3",
                                "紫": "#9C27B0", "粉": "#E91E63"
                            }
                            return colors[name] || "#999"
                        }
                    }
                }
            }
        }
    }
}