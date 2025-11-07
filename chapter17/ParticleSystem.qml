import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Particles

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第17章：粒子系统演示"

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: "#001122"
            }
            GradientStop {
                position: 1.0
                color: "#000000"
            }
        }

        TabBar {
            id: tabBar
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 20

            TabButton {
                text: "火焰效果"
            }
            TabButton {
                text: "雪花效果"
            }
            TabButton {
                text: "自定义粒子"
            }
        }

        StackLayout {
            anchors.top: tabBar.bottom
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 20
            currentIndex: tabBar.currentIndex

            // 火焰效果
            FireEffect {}

            // 雪花效果
            SnowEffect {}

            // 自定义粒子效果
            Item {
                ParticleSystem {
                    id: customSystem
                    anchors.fill: parent

                    ImageParticle {
                        source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAiIGhlaWdodD0iMTAiIHZpZXdCb3g9IjAgMCAxMCAxMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iNSIgY3k9IjUiIHI9IjUiIGZpbGw9IiNGRkZGRkYiLz4KPC9zdmc+"
                        color: "#ff6b35"
                        colorVariation: 0.3
                        alpha: 0.8
                        alphaVariation: 0.2
                    }

                    Emitter {
                        id: customEmitter
                        anchors.centerIn: parent
                        width: 50
                        height: 50

                        emitRate: emitRateSlider.value
                        lifeSpan: lifespanSlider.value
                        lifeSpanVariation: 1000

                        velocity: AngleDirection {
                            angle: 270
                            angleVariation: 45
                            magnitude: velocitySlider.value
                            magnitudeVariation: 50
                        }

                        size: sizeSlider.value
                        sizeVariation: 10
                    }

                    Gravity {
                        magnitude: gravitySlider.value
                        angle: 90
                    }

                    Turbulence {
                        strength: turbulenceSlider.value
                        frequency: 0.1
                    }
                }

                // 控制面板
                Rectangle {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: 250
                    color: "black"
                    opacity: 0.8

                    Column {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 20

                        Text {
                            text: "粒子参数控制"
                            color: "white"
                            font.pixelSize: 18
                            font.bold: true
                        }

                        Column {
                            spacing: 10
                            width: parent.width

                            Text {
                                text: "发射速率: " + emitRateSlider.value
                                color: "white"
                            }
                            Slider {
                                id: emitRateSlider
                                width: parent.width
                                from: 10
                                to: 500
                                value: 100
                            }

                            Text {
                                text: "生命周期: " + lifespanSlider.value + "ms"
                                color: "white"
                            }
                            Slider {
                                id: lifespanSlider
                                width: parent.width
                                from: 1000
                                to: 5000
                                value: 3000
                            }

                            Text {
                                text: "初始速度: " + velocitySlider.value
                                color: "white"
                            }
                            Slider {
                                id: velocitySlider
                                width: parent.width
                                from: 50
                                to: 300
                                value: 150
                            }

                            Text {
                                text: "粒子大小: " + sizeSlider.value
                                color: "white"
                            }
                            Slider {
                                id: sizeSlider
                                width: parent.width
                                from: 5
                                to: 50
                                value: 20
                            }

                            Text {
                                text: "重力: " + gravitySlider.value
                                color: "white"
                            }
                            Slider {
                                id: gravitySlider
                                width: parent.width
                                from: 0
                                to: 200
                                value: 50
                            }

                            Text {
                                text: "湍流: " + turbulenceSlider.value
                                color: "white"
                            }
                            Slider {
                                id: turbulenceSlider
                                width: parent.width
                                from: 0
                                to: 100
                                value: 20
                            }
                        }
                    }
                }
            }
        }
    }
}
