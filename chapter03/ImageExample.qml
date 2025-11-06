import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("Image 图像示例")
    color: "#f0f0f0"
    
    Flickable {
        anchors.fill: parent
        contentHeight: grid.height + 60
        
        Grid {
            id: grid
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 30
            columns: 3
            spacing: 20
            
            // 标题
            Text {
                text: "Image 图像显示示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333"
                Grid.columnSpan: 3
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            // 基本图像加载（使用占位符）
            Column {
                spacing: 10
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#e3f2fd"
                    border.color: "#2196F3"
                    border.width: 2
                    radius: 8
                    
                    Text {
                        text: "本地图片\n(占位符)"
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        color: "#2196F3"
                        font.pixelSize: 14
                    }
                }
                
                Text {
                    text: "本地图片"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 网络图像
            Column {
                spacing: 10
                
                Image {
                    width: 200
                    height: 150
                    source: "https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Network+Image"
                    fillMode: Image.PreserveAspectFit
                    
                    // 加载状态指示
                    Rectangle {
                        anchors.fill: parent
                        color: "#40000000"
                        visible: parent.status === Image.Loading
                        radius: 8
                        
                        Text {
                            text: "加载中..."
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                        }
                    }
                    
                    Rectangle {
                        anchors.fill: parent
                        color: "#ffebee"
                        visible: parent.status === Image.Error
                        radius: 8
                        
                        Text {
                            text: "加载失败"
                            anchors.centerIn: parent
                            color: "#c62828"
                            font.pixelSize: 16
                        }
                    }
                    
                    onStatusChanged: {
                        if (status === Image.Loading) {
                            console.log("正在加载网络图片...")
                        } else if (status === Image.Ready) {
                            console.log("网络图片加载完成")
                        } else if (status === Image.Error) {
                            console.log("网络图片加载失败")
                        }
                    }
                }
                
                Text {
                    text: "网络图片"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 不同的填充模式 - PreserveAspectCrop
            Column {
                spacing: 10
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#fff3e0"
                    border.color: "#FF9800"
                    border.width: 2
                    radius: 8
                    clip: true
                    
                    Image {
                        anchors.fill: parent
                        source: "https://via.placeholder.com/400x200/FF9800/FFFFFF?text=Wide+Image"
                        fillMode: Image.PreserveAspectCrop
                    }
                }
                
                Text {
                    text: "裁剪填充"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 拉伸填充
            Column {
                spacing: 10
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#f3e5f5"
                    border.color: "#9C27B0"
                    border.width: 2
                    radius: 8
                    
                    Image {
                        anchors.fill: parent
                        source: "https://via.placeholder.com/100x200/9C27B0/FFFFFF?text=Tall"
                        fillMode: Image.Stretch
                    }
                }
                
                Text {
                    text: "拉伸填充"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 平铺模式
            Column {
                spacing: 10
                
                Rectangle {
                    width: 200
                    height: 150
                    color: "#e8f5e9"
                    border.color: "#4CAF50"
                    border.width: 2
                    radius: 8
                    clip: true
                    
                    Image {
                        anchors.fill: parent
                        source: "https://via.placeholder.com/50x50/4CAF50/FFFFFF?text=Tile"
                        fillMode: Image.Tile
                    }
                }
                
                Text {
                    text: "平铺模式"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 异步加载
            Column {
                spacing: 10
                
                Image {
                    width: 200
                    height: 150
                    source: "https://via.placeholder.com/300x200/F44336/FFFFFF?text=Async+Loading"
                    asynchronous: true  // 异步加载，不阻塞UI
                    fillMode: Image.PreserveAspectFit
                    
                    Rectangle {
                        anchors.fill: parent
                        color: "#40000000"
                        visible: parent.status === Image.Loading
                        radius: 8
                        
                        Column {
                            anchors.centerIn: parent
                            spacing: 10
                            
                            Text {
                                text: "异步加载中..."
                                color: "white"
                                font.pixelSize: 14
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                            
                            Text {
                                text: Math.round(parent.parent.parent.progress * 100) + "%"
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                    }
                }
                
                Text {
                    text: "异步加载"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 圆形图片
            Column {
                spacing: 10
                
                Rectangle {
                    width: 150
                    height: 150
                    radius: 75
                    color: "#e1f5fe"
                    border.color: "#00BCD4"
                    border.width: 3
                    clip: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    Image {
                        anchors.fill: parent
                        source: "https://via.placeholder.com/150x150/00BCD4/FFFFFF?text=Circle"
                        fillMode: Image.PreserveAspectCrop
                    }
                }
                
                Text {
                    text: "圆形图片"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 带旋转效果的图片
            Column {
                spacing: 10
                
                Image {
                    width: 150
                    height: 150
                    source: "https://via.placeholder.com/150x150/795548/FFFFFF?text=Rotate"
                    fillMode: Image.PreserveAspectFit
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    RotationAnimation {
                        target: parent
                        property: "rotation"
                        from: 0
                        to: 360
                        duration: 3000
                        running: true
                        loops: Animation.Infinite
                    }
                }
                
                Text {
                    text: "旋转图片"
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                    color: "#666"
                }
            }
            
            // 说明文字
            Text {
                text: "Image 填充模式说明：\n" +
                      "• PreserveAspectFit: 保持纵横比，完整显示\n" +
                      "• PreserveAspectCrop: 保持纵横比，裁剪超出部分\n" +
                      "• Stretch: 拉伸填充（默认）\n" +
                      "• Tile: 平铺\n" +
                      "• 异步加载: 使用 asynchronous: true"
                font.pixelSize: 14
                color: "#666"
                lineHeight: 1.4
                Grid.columnSpan: 3
                width: parent.width
                wrapMode: Text.WordWrap
            }
        }
    }
}
