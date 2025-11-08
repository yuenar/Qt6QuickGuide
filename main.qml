import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: qsTr("Qt Quick 6 完整编程指南")

    property var chapterList: [{
            "name": "第三章：基本可视元素",
            "path": "chapter03"
        }, {
            "name": "第四章：定位器和布局",
            "path": "chapter04"
        }, {
            "name": "第五章：用户输入处理",
            "path": "chapter05"
        }, {
            "name": "第六章：模型、视图与委托",
            "path": "chapter06"
        }, {
            "name": "第七章：动画系统",
            "path": "chapter07"
        }, {
            "name": "第八章：状态和转换",
            "path": "chapter08"
        }, {
            "name": "第九章：自定义组件开发",
            "path": "chapter09"
        }, {
            "name": "第十章：Qt Quick Controls",
            "path": "chapter10"
        }, {
            "name": "第十一章：数据绑定与属性",
            "path": "chapter11"
        }, {
            "name": "第十二章：JavaScript 集成",
            "path": "chapter12"
        }, {
            "name": "第十三章：Canvas 画布",
            "path": "chapter13"
        }, {
            "name": "第十四章：实战项目案例",
            "path": "chapter14"
        }, {
            "name": "第十五章：场景图机制",
            "path": "chapter15"
        }, {
            "name": "第十六章：性能优化",
            "path": "chapter16"
        }, {
            "name": "第十七章：高级渲染技术",
            "path": "chapter17"
        }, {
            "name": "第十八章：架构设计与工程实践",
            "path": "chapter18"
        }, {
            "name": "第十九章：RHI渲染技术",
            "path": "chapter19"
        }]

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // 左侧导航栏
        Rectangle {
            Layout.preferredWidth: 300
            Layout.fillHeight: true
            color: "#f5f5f5"
            border.color: "#e0e0e0"
            border.width: 1

            Column {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 5

                Text {
                    text: "章节导航"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#333"
                    anchors.horizontalCenter: parent.horizontalCenter
                    bottomPadding: 10
                }

                Repeater {
                    model: chapterList

                    Rectangle {
                        width: parent.width - 20
                        height: 50
                        color: mouseArea.containsMouse ? "#e3f2fd" : "transparent"
                        radius: 5

                        Text {
                            text: modelData.name
                            anchors.left: parent.left
                            anchors.leftMargin: 15
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: 14
                            color: "#333"
                        }

                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                console.log("选择了: " + modelData.name)
                                if (modelData.path === "chapter19") {
                                    // 启动第19章RHI渲染示例程序
                                    Qt.createQmlObject('
                                        import QtQuick
                                        import QtQuick.Window
                                        Window {
                                            id: rhiWindow
                                            width: 1000
                                            height: 700
                                            visible: true
                                            title: "第十九章：RHI渲染技术"
                                            
                                            Loader {
                                                anchors.fill: parent
                                                source: "qrc:/qt/qml/SceneGraphRendering/main.qml"
                                                onLoaded: console.log("RHI示例已加载")
                                            }
                                        }
                                    ', parent, "rhiWindow")
                                } else {
                                    // 其他章节暂时显示提示信息
                                    console.log("章节示例开发中...")
                                }
                            }
                        }
                    }
                }
            }
        }

        // 右侧内容区域
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"

            // 默认欢迎页面
            Column {
                id: welcomePage
                anchors.centerIn: parent
                spacing: 30
                visible: true

                Text {
                    text: "Qt Quick 6 完整编程指南"
                    font.pixelSize: 32
                    font.bold: true
                    color: "#2196F3"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "基于 Qt 6.8.3 版本"
                    font.pixelSize: 18
                    color: "#666"
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Rectangle {
                    width: 400
                    height: 200
                    color: "#f8f9fa"
                    border.color: "#dee2e6"
                    border.width: 1
                    radius: 8
                    anchors.horizontalCenter: parent.horizontalCenter

                    Column {
                        anchors.centerIn: parent
                        spacing: 15

                        Text {
                            text: "📚 学习指南"
                            font.pixelSize: 20
                            font.bold: true
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "• 点击左侧章节开始学习\n• 每章包含完整的示例代码\n• 所有代码基于Qt6语法\n• 遵循KISS原则设计"
                            font.pixelSize: 14
                            color: "#495057"
                            lineHeight: 1.5
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }
            }

            // 章节内容显示区域
            Text {
                anchors.centerIn: parent
                text: "请点击左侧章节查看示例"
                font.pixelSize: 18
                color: "#666"
                visible: welcomePage.visible
            }
        }
    }
}
