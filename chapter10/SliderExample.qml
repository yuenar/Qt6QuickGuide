
/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   滑块和进度条控件示例
 * 文件名:     SliderExample.qml
 * 模块功能:
 * 			- 演示Slider滑块控件的各种用法
 * 			- 展示ProgressBar进度条控件
 * 			- 演示RangeSlider范围滑块
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示滑块和进度条控件
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 600
    height: 900
    title: "滑块和进度条"

    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30

            // Slider 示例 - 滑块控件用于数值选择
            GroupBox {
                title: "Slider 滑块"
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20

                    // 基本滑块 - 音量控制示例
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "音量:"
                            Layout.preferredWidth: 80
                        }

                        // 音量滑块 - 0-100范围
                        Slider {
                            id: volumeSlider
                            from: 0 // 最小值
                            to: 100 // 最大值
                            value: 50 // 默认值
                            stepSize: 1 // 步长
                            Layout.fillWidth: true

                            // 值变化时更新显示文本
                            onValueChanged: {
                                volumeText.text = Math.round(value) + "%"
                            }
                        }

                        // 显示当前值
                        Text {
                            id: volumeText
                            text: "50%"
                            Layout.preferredWidth: 50
                        }
                    }

                    // 带刻度的滑块 - 亮度控制，支持步进吸附
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "亮度:"
                            Layout.preferredWidth: 80
                        }

                        // 自定义样式的滑块
                        Slider {
                            id: brightnessSlider
                            from: 0
                            to: 100
                            value: 75
                            stepSize: 25 // 步长为25，只能选择0、25、50、75、100
                            snapMode: Slider.SnapAlways // 总是吸附到步长
                            Layout.fillWidth: true

                            // 自定义背景
                            background: Rectangle {
                                x: brightnessSlider.leftPadding
                                y: brightnessSlider.topPadding
                                   + brightnessSlider.availableHeight / 2 - height / 2
                                implicitWidth: 200
                                implicitHeight: 4
                                width: brightnessSlider.availableWidth
                                height: implicitHeight
                                radius: 2
                                color: "#E0E0E0"

                                // 进度指示器
                                Rectangle {
                                    width: brightnessSlider.visualPosition * parent.width
                                    height: parent.height
                                    color: "#2196F3"
                                    radius: 2
                                }
                            }

                            // 自定义滑块手柄
                            handle: Rectangle {
                                x: brightnessSlider.leftPadding + brightnessSlider.visualPosition
                                   * (brightnessSlider.availableWidth - width)
                                y: brightnessSlider.topPadding
                                   + brightnessSlider.availableHeight / 2 - height / 2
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

                    // 垂直滑块 - 演示垂直方向的滑块
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 30

                        // 第一个垂直滑块
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 30
                            Layout.preferredHeight: 150
                        }

                        // 第二个垂直滑块
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 60
                            Layout.preferredHeight: 150
                        }

                        // 第三个垂直滑块
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 90
                            Layout.preferredHeight: 150
                        }

                        // 填充剩余空间
                        Item {
                            Layout.fillWidth: true
                        }
                    }
                }
            }

            // ProgressBar 示例 - 进度条控件用于显示进度
            GroupBox {
                title: "ProgressBar 进度条"
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20

                    // 基本进度条 - 显示确定的进度值
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Text {
                            text: "下载进度"
                            font.pixelSize: 14
                        }

                        // 下载进度条
                        ProgressBar {
                            id: downloadProgress
                            from: 0 // 最小值
                            to: 100 // 最大值
                            value: 45 // 当前进度
                            Layout.fillWidth: true
                        }

                        // 显示进度百分比
                        Text {
                            text: Math.round(downloadProgress.value) + "%"
                            font.pixelSize: 12
                            color: "#666"
                        }
                    }

                    // 不确定进度条 - 用于未知进度的加载状态
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Text {
                            text: "正在加载..."
                            font.pixelSize: 14
                        }

                        // 不确定进度条 - 显示动画效果
                        ProgressBar {
                            indeterminate: true // 不确定模式
                            Layout.fillWidth: true
                        }
                    }

                    // 自定义样式进度条 - 根据进度值改变颜色
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Text {
                            text: "安装进度"
                            font.pixelSize: 14
                        }

                        // 自定义样式的进度条
                        ProgressBar {
                            id: customProgress
                            from: 0
                            to: 100
                            value: 70
                            Layout.fillWidth: true

                            // 自定义背景
                            background: Rectangle {
                                implicitWidth: 200
                                implicitHeight: 12
                                color: "#E0E0E0"
                                radius: 6
                            }

                            // 自定义内容项
                            contentItem: Item {
                                implicitWidth: 200
                                implicitHeight: 12

                                // 进度指示器 - 根据进度值改变颜色
                                Rectangle {
                                    width: customProgress.visualPosition * parent.width
                                    height: parent.height
                                    radius: 6
                                    // 动态颜色：红色(0-30%) -> 橙色(30-70%) -> 绿色(70-100%)
                                    color: customProgress.value
                                           < 30 ? "#F44336" : customProgress.value
                                                  < 70 ? "#FF9800" : "#4CAF50"

                                    // 颜色变化动画
                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 300
                                        }
                                    }
                                }
                            }
                        }
                    }

                    // 控制按钮 - 用于控制进度条动画
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        // 开始按钮
                        Button {
                            text: "开始"
                            onClicked: progressTimer.start()
                        }

                        // 暂停按钮
                        Button {
                            text: "暂停"
                            onClicked: progressTimer.stop()
                        }

                        // 重置按钮
                        Button {
                            text: "重置"
                            onClicked: {
                                progressTimer.stop()
                                downloadProgress.value = 0
                                customProgress.value = 0
                            }
                        }
                    }

                    // 定时器 - 模拟进度更新
                    Timer {
                        id: progressTimer
                        interval: 100 // 100毫秒间隔
                        repeat: true // 重复执行
                        onTriggered: {
                            // 循环更新进度值
                            downloadProgress.value = (downloadProgress.value + 2) % 100
                            customProgress.value = (customProgress.value + 2) % 100
                        }
                    }
                }
            }

            // RangeSlider 示例 - 范围滑块用于选择数值范围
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

                    // 范围滑块 - 可以选择一个数值范围
                    RangeSlider {
                        id: priceRange
                        from: 0 // 最小值
                        to: 1000 // 最大值
                        first.value: 200 // 第一个手柄的值（最小值）
                        second.value: 800 // 第二个手柄的值（最大值）
                        stepSize: 50 // 步长
                        Layout.fillWidth: true
                    }

                    // 显示选择的范围
                    Text {
                        text: "价格范围: ¥" + Math.round(
                                  priceRange.first.value) + " - ¥" + Math.round(
                                  priceRange.second.value)
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
            }

            // 填充剩余空间
            Item {
                Layout.fillHeight: true
            }
        }
    }
}
