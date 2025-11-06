import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 600
    height: 700
    title: "滑块和进度条"
    
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        
        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30
            
            // Slider 示例
            GroupBox {
                title: "Slider 滑块"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本滑块
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "音量:"
                            Layout.preferredWidth: 80
                        }
                        
                        Slider {
                            id: volumeSlider
                            from: 0
                            to: 100
                            value: 50
                            stepSize: 1
                            Layout.fillWidth: true
                            
                            onValueChanged: {
                                volumeText.text = Math.round(value) + "%"
                            }
                        }
                        
                        Text {
                            id: volumeText
                            text: "50%"
                            Layout.preferredWidth: 50
                        }
                    }
                    
                    // 带刻度的滑块
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "亮度:"
                            Layout.preferredWidth: 80
                        }
                        
                        Slider {
                            id: brightnessSlider
                            from: 0
                            to: 100
                            value: 75
                            stepSize: 25
                            snapMode: Slider.SnapAlways
                            Layout.fillWidth: true
                            
                            background: Rectangle {
                                x: brightnessSlider.leftPadding
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                implicitWidth: 200
                                implicitHeight: 4
                                width: brightnessSlider.availableWidth
                                height: implicitHeight
                                radius: 2
                                color: "#E0E0E0"
                                
                                Rectangle {
                                    width: brightnessSlider.visualPosition * parent.width
                                    height: parent.height
                                    color: "#2196F3"
                                    radius: 2
                                }
                            }
                            
                            handle: Rectangle {
                                x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * 
                                   (brightnessSlider.availableWidth - width)
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                implicitWidth: 20
                                implicitHeight: 20
                                radius: 10
                                color: brightnessSlider.pressed ? "#1976D2" : "#2196F3"
                                border.color: "white"
                                border.width: 2
                            }
                        }
                        
                        Text {
                            text: Math.round(brightnessSlider.value) + "%"
                            Layout.preferredWidth: 50
                        }
                    }
                    
                    // 垂直滑块
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 30
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 30
                            Layout.preferredHeight: 150
                        }
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 60
                            Layout.preferredHeight: 150
                        }
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 90
                            Layout.preferredHeight: 150
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                }
            }
            
            // ProgressBar 示例
            GroupBox {
                title: "ProgressBar 进度条"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "下载进度"
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            id: downloadProgress
                            from: 0
                            to: 100
                            value: 45
                            Layout.fillWidth: true
                        }
                        
                        Text {
                            text: Math.round(downloadProgress.value) + "%"
                            font.pixelSize: 12
                            color: "#666"
                        }
                    }
                    
                    // 不确定进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "正在加载..."
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            indeterminate: true
                            Layout.fillWidth: true
                        }
                    }
                    
                    // 自定义样式进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "安装进度"
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            id: customProgress
                            from: 0
                            to: 100
                            value: 70
                            Layout.fillWidth: true
                            
                            background: Rectangle {
                                implicitWidth: 200
                                implicitHeight: 12
                                color: "#E0E0E0"
                                radius: 6
                            }
                            
                            contentItem: Item {
                                implicitWidth: 200
                                implicitHeight: 12
                                
                                Rectangle {
                                    width: customProgress.visualPosition * parent.width
                                    height: parent.height
                                    radius: 6
                                    color: customProgress.value < 30 ? "#F44336" :
                                           customProgress.value < 70 ? "#FF9800" : "#4CAF50"
                                    
                                    Behavior on color {
                                        ColorAnimation { duration: 300 }
                                    }
                                }
                            }
                        }
                    }
                    
                    // 控制按钮
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Button {
                            text: "开始"
                            onClicked: progressTimer.start()
                        }
                        
                        Button {
                            text: "暂停"
                            onClicked: progressTimer.stop()
                        }
                        
                        Button {
                            text: "重置"
                            onClicked: {
                                progressTimer.stop()
                                downloadProgress.value = 0
                                customProgress.value = 0
                            }
                        }
                    }
                    
                    Timer {
                        id: progressTimer
                        interval: 100
                        repeat: true
                        onTriggered: {
                            downloadProgress.value = (downloadProgress.value + 2) % 100
                            customProgress.value = (customProgress.value + 2) % 100
                        }
                    }
                }
            }
            
            // RangeSlider 示例
            GroupBox {
                title: "RangeSlider 范围滑块"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 15
                    
                    Text {
                        text: "价格范围选择"
                        font.pixelSize: 14
                    }
                    
                    RangeSlider {
                        id: priceRange
                        from: 0
                        to: 1000
                        first.value: 200
                        second.value: 800
                        stepSize: 50
                        Layout.fillWidth: true
                    }
                    
                    Text {
                        text: "价格范围: ¥" + Math.round(priceRange.first.value) + " - ¥" + Math.round(priceRange.second.value)
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
            }
            
            Item {
                Layout.fillHeight: true
            }
        }
    }
}