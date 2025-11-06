import QtQuick
import QtQuick.Window

Window {
    width: 800
    height: 600
    visible: true
    title: qsTr("PathView 路径视图示例")
    color: "#212121"

    Column {
        anchors.centerIn: parent
        spacing: 30

        Text {
            text: "3D 轮播效果"
            font.pixelSize: 32
            font.bold: true
            color: "white"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        PathView {
            id: pathView
            width: 700
            height: 400

            model: ListModel {
                ListElement {
                    title: "卡片 1"
                    color: "#F44336"
                }
                ListElement {
                    title: "卡片 2"
                    color: "#E91E63"
                }
                ListElement {
                    title: "卡片 3"
                    color: "#9C27B0"
                }
                ListElement {
                    title: "卡片 4"
                    color: "#673AB7"
                }
                ListElement {
                    title: "卡片 5"
                    color: "#3F51B5"
                }
                ListElement {
                    title: "卡片 6"
                    color: "#2196F3"
                }
                ListElement {
                    title: "卡片 7"
                    color: "#03A9F4"
                }
                ListElement {
                    title: "卡片 8"
                    color: "#00BCD4"
                }
            }

            delegate: Rectangle {
                id: delegateItem
                width: 250
                height: 350
                color: model.color
                radius: 15

                scale: PathView.iconScale
                opacity: PathView.iconOpacity
                z: PathView.iconZ

                Column {
                    anchors.centerIn: parent
                    spacing: 20

                    Text {
                        text: "📱"
                        font.pixelSize: 100
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: model.title
                        font.pixelSize: 28
                        font.bold: true
                        color: "white"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "点击查看详情"
                        font.pixelSize: 14
                        color: "white"
                        opacity: 0.7
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pathView.currentIndex = index
                    }
                }

                transform: Rotation {
                    origin.x: delegateItem.width / 2
                    origin.y: delegateItem.height / 2
                    axis {
                        x: 0
                        y: 1
                        z: 0
                    }
                    angle: delegateItem.PathView.iconAngle
                }
            }

            path: Path {
                startX: -100
                startY: 200

                PathAttribute {
                    name: "iconScale"
                    value: 0.6
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.4
                }
                PathAttribute {
                    name: "iconZ"
                    value: 0
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 70
                }

                PathLine {
                    x: 200
                    y: 150
                }

                PathAttribute {
                    name: "iconScale"
                    value: 0.8
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.7
                }
                PathAttribute {
                    name: "iconZ"
                    value: 10
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 40
                }

                PathLine {
                    x: 350
                    y: 200
                }

                PathAttribute {
                    name: "iconScale"
                    value: 1.0
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 1.0
                }
                PathAttribute {
                    name: "iconZ"
                    value: 100
                }
                PathAttribute {
                    name: "iconAngle"
                    value: 0
                }

                PathLine {
                    x: 500
                    y: 150
                }

                PathAttribute {
                    name: "iconScale"
                    value: 0.8
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.7
                }
                PathAttribute {
                    name: "iconZ"
                    value: 10
                }
                PathAttribute {
                    name: "iconAngle"
                    value: -40
                }

                PathLine {
                    x: 800
                    y: 200
                }

                PathAttribute {
                    name: "iconScale"
                    value: 0.6
                }
                PathAttribute {
                    name: "iconOpacity"
                    value: 0.4
                }
                PathAttribute {
                    name: "iconZ"
                    value: 0
                }
                PathAttribute {
                    name: "iconAngle"
                    value: -70
                }
            }

            pathItemCount: 7
            preferredHighlightBegin: 0.5
            preferredHighlightEnd: 0.5
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Repeater {
                model: pathView.count

                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: pathView.currentIndex === index ? "white" : "#666"

                    Behavior on color {
                        ColorAnimation {
                            duration: 200
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            pathView.currentIndex = index
                        }
                    }
                }
            }
        }
    }
}
