// main.qml
import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts

import SceneGraphRendering




Rectangle {
    id: window
    width: 1000
    height: 700
    visible: true
    // title: "Qt RHI 累积纹理三角形渲染器"

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10

        // 左侧渲染区域
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            ExampleRhiItem {
                id: rhiItem
                anchors.fill: parent
                anchors.margins: 5

                // 添加边框显示渲染区域
                Rectangle {
                    anchors.fill: parent
                    color: "transparent"
                    border.color: "gray"
                    border.width: 2
                    z: -1
                }

                // 动画旋转
                NumberAnimation on angle {
                    from: 0
                    to: 360
                    duration: 8000
                    loops: Animation.Infinite
                }
            }

            // 状态显示
            Text {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 10
                text: "累积模式: " + (rhiItem.accumulationMode ? "开启" : "关闭") +
                      "\n透明度: " + rhiItem.backgroundAlpha.toFixed(2) +
                      "\n角度: " + rhiItem.angle.toFixed(1) + "°"
                color: "white"
                style: Text.Outline
                styleColor: "black"
            }
        }

        // 右侧控制面板
        Rectangle {
            Layout.preferredWidth: 280
            Layout.fillHeight: true
            color: "#f0f0f0"
            border.color: "#d0d0d0"
            border.width: 1

            ScrollView {
                anchors.fill: parent
                anchors.margins: 10

                ColumnLayout {
                    width: 260
                    spacing: 15

                    Text {
                        text: "三角形控制面板"
                        font.bold: true
                        font.pixelSize: 16
                    }

                    // 累积模式开关
                    CheckBox {
                        text: "累积模式"
                        checked: rhiItem.accumulationMode
                        onCheckedChanged: rhiItem.accumulationMode = checked
                    }

                    // 背景透明度控制
                    ColumnLayout {
                        Layout.fillWidth: true
                        Text { text: "背景透明度: " + backgroundSlider.value.toFixed(2) }
                        Slider {
                            id: backgroundSlider
                            Layout.fillWidth: true
                            from: 0.0
                            to: 1.0
                            value: 1.0
                            onValueChanged: rhiItem.backgroundAlpha = value
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    // 预设三角形按钮
                    Text {
                        text: "预设三角形"
                        font.bold: true
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加红色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                -0.5, 0.3, 1.0, 0.0, 0.0,  // 顶点1: 红色
                                0.0, 0.3, 1.0, 0.0, 0.0,   // 顶点2: 红色
                                -0.25, 0.8, 1.0, 0.0, 0.0  // 顶点3: 红色
                            );
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加绿色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                0.1, -0.2, 0.0, 1.0, 0.0,  // 顶点1: 绿色
                                0.6, -0.2, 0.0, 1.0, 0.0,  // 顶点2: 绿色
                                0.35, 0.3, 0.0, 1.0, 0.0   // 顶点3: 绿色
                            );
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加蓝色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                0.2, -0.7, 0.0, 0.0, 1.0,  // 顶点1: 蓝色
                                0.7, -0.7, 0.0, 0.0, 1.0,  // 顶点2: 蓝色
                                0.45, -0.2, 0.0, 0.0, 1.0  // 顶点3: 蓝色
                            );
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加彩色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                -0.3, -0.5, 1.0, 0.0, 0.0,  // 顶点1: 红色
                                0.3, -0.5, 0.0, 1.0, 0.0,   // 顶点2: 绿色
                                0.0, 0.0, 0.0, 0.0, 1.0     // 顶点3: 蓝色
                            );
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    // 随机和清除按钮
                    Text {
                        text: "批量操作"
                        font.bold: true
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加随机三角形"
                        onClicked: rhiItem.addRandomTriangle()
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "添加5个随机三角形"
                        onClicked: {
                            for (var i = 0; i < 5; i++) {
                                rhiItem.addRandomTriangle();
                            }
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "清除所有三角形"
                        onClicked: rhiItem.clearTriangles()
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "清除累积内容"
                        enabled: rhiItem.accumulationMode
                        onClicked: rhiItem.clearAccumulation()
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    // 自动添加模式
                    Text {
                        text: "自动模式"
                        font.bold: true
                    }

                    CheckBox {
                        id: autoAddCheck
                        text: "自动添加三角形"
                        checked: false
                    }

                    Timer {
                        id: autoAddTimer
                        interval: 1000
                        running: autoAddCheck.checked
                        repeat: true
                        onTriggered: rhiItem.addRandomTriangle()
                    }

                    CheckBox {
                        id: autoClearCheck
                        text: "定时清除 (10秒)"
                        checked: false
                    }

                    Timer {
                        id: autoClearTimer
                        interval: 10000
                        running: autoClearCheck.checked
                        repeat: true
                        onTriggered: rhiItem.clearTriangles()
                    }

                    // 导出功能
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    Text {
                        text: "导出功能"
                        font.bold: true
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "保存当前图像"
                        onClicked: {
                            let image = rhiItem.getRenderedImage()
                            if (!image.isNull()) {
                                let filename = "triangles_" + Date.now() + ".png"
                                if (image.save(filename)) {
                                    console.log("图像已保存:", filename)
                                }
                            }
                        }
                    }

                    // 性能监控
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    Text {
                        text: "性能监控"
                        font.bold: true
                    }

                    Text {
                        id: fpsText
                        text: "FPS: --"
                        color: "#666"

                        property int frameCount: 0
                        property real lastTime: 0

                        Timer {
                            interval: 100
                            running: true
                            repeat: true
                            onTriggered: {
                                let currentTime = Date.now()
                                if (parent.lastTime > 0) {
                                    let fps = 1000.0 / (currentTime - parent.lastTime) * 10
                                    parent.text = "FPS: " + fps.toFixed(1)
                                }
                                parent.lastTime = currentTime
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
    }
}
