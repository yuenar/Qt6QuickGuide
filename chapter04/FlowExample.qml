import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 700
    visible: true
    title: qsTr("Flow 流式布局示例")
    color: "white"
    
    Flickable {
        anchors.fill: parent
        contentHeight: column.height + 60
        
        Column {
            id: column
            anchors.fill: parent
            anchors.margins: 30
            spacing: 30
            
            Text {
                text: "Flow 流式布局示例"
                font.pixelSize: 28
                font.bold: true
                color: "#333"
            }
            
            Text {
                text: "Flow 会自动将子元素排列成多行或多列，类似文本换行"
                font.pixelSize: 16
                color: "#666"
                width: parent.width
                wrapMode: Text.WordWrap
            }
            
            // 基本流式布局
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "1. 基本流式布局（自动换行）"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    color: "#f8f9fa"
                    border.color: "#dee2e6"
                    border.width: 1
                    radius: 8
                    
                    Flow {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10
                        
                        Repeater {
                            model: 20
                            Rectangle {
                                width: Math.random() * 80 + 60
                                height: 40
                                color: Qt.hsla(Math.random(), 0.7, 0.6, 1.0)
                                radius: 5
                                
                                Text {
                                    text: "标签 " + (index + 1)
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "随机宽度的元素会自动换行排列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 标签云效果
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "2. 标签云效果"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "#f5f5f5"
                    radius: 8
                    
                    Flow {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 8
                        
                        property var tags: ["Qt", "QML", "C++", "JavaScript", "Python", 
                                          "HTML", "CSS", "React", "Vue", "Angular",
                                          "Node.js", "Django", "Flask", "Spring", "Bootstrap",
                                          "TypeScript", "Kotlin", "Swift", "Dart", "Flutter"]
                        
                        Repeater {
                            model: parent.tags
                            
                            Rectangle {
                                height: 32
                                width: tagText.width + 20
                                color: "#2196F3"
                                radius: 16
                                
                                Text {
                                    id: tagText
                                    text: modelData
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.pixelSize: 14
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("点击了标签: " + modelData)
                                        parent.color = Qt.hsla(Math.random(), 0.7, 0.6, 1.0)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "点击标签可以改变颜色"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 垂直流向
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "3. 垂直流向布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 200
                    color: "#e8f5e9"
                    radius: 8
                    
                    Flow {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10
                        flow: Flow.TopToBottom  // 垂直流向
                        
                        Repeater {
                            model: 15
                            Rectangle {
                                width: 80
                                height: Math.random() * 40 + 30
                                color: "#4CAF50"
                                radius: 5
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "flow: Flow.TopToBottom - 先填充第一列，再填充第二列"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 响应式布局
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "4. 响应式卡片布局"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Rectangle {
                    width: parent.width
                    height: 300
                    color: "#fff3e0"
                    radius: 8
                    
                    Flow {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        property var cardData: [
                            {title: "项目 A", desc: "这是项目A的描述", color: "#F44336"},
                            {title: "项目 B", desc: "这是项目B的描述", color: "#E91E63"},
                            {title: "项目 C", desc: "这是项目C的描述", color: "#9C27B0"},
                            {title: "项目 D", desc: "这是项目D的描述", color: "#673AB7"},
                            {title: "项目 E", desc: "这是项目E的描述", color: "#3F51B5"},
                            {title: "项目 F", desc: "这是项目F的描述", color: "#2196F3"},
                            {title: "项目 G", desc: "这是项目G的描述", color: "#03A9F4"},
                            {title: "项目 H", desc: "这是项目H的描述", color: "#00BCD4"}
                        ]
                        
                        Repeater {
                            model: parent.cardData
                            
                            Rectangle {
                                width: 180
                                height: 120
                                color: "white"
                                radius: 8
                                border.color: "#e0e0e0"
                                border.width: 1
                                
                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 15
                                    spacing: 10
                                    
                                    Rectangle {
                                        width: parent.width
                                        height: 4
                                        color: modelData.color
                                        radius: 2
                                    }
                                    
                                    Text {
                                        text: modelData.title
                                        font.pixelSize: 16
                                        font.bold: true
                                        color: "#333"
                                    }
                                    
                                    Text {
                                        text: modelData.desc
                                        font.pixelSize: 12
                                        color: "#666"
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                    }
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("点击了: " + modelData.title)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "固定宽度的卡片会根据容器宽度自动换行"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 动态添加元素
            Column {
                spacing: 15
                width: parent.width
                
                Text {
                    text: "5. 动态元素管理"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#2196F3"
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "添加"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicFlow.itemCount < 20) {
                                    dynamicFlow.itemCount++
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#F44336"
                        radius: 5
                        
                        Text {
                            text: "删除"
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (dynamicFlow.itemCount > 0) {
                                    dynamicFlow.itemCount--
                                }
                            }
                        }
                    }
                    
                    Text {
                        text: "当前元素数量: " + dynamicFlow.itemCount
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 14
                        color: "#666"
                    }
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    color: "#f3e5f5"
                    radius: 8
                    
                    Flow {
                        id: dynamicFlow
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 8
                        
                        property int itemCount: 5
                        
                        Repeater {
                            model: dynamicFlow.itemCount
                            
                            Rectangle {
                                width: 60
                                height: 40
                                color: "#9C27B0"
                                radius: 5
                                
                                Text {
                                    text: index + 1
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.bold: true
                                }
                                
                                // 添加动画效果
                                NumberAnimation {
                                  target: parent
                                    property: "scale"
                                    from: 0
                                    to: 1
                                    duration: 200
                                    running: true
                                }
                            }
                        }
                    }
                }
                
                Text {
                    text: "Flow 布局会自动调整元素位置以适应容器大小"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}