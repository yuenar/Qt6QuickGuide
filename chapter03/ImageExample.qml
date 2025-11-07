

/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   Image图像示例
 * 文件名:     ImageExample.qml
 * 模块功能:   演示Image组件的各种使用方式和填充模式
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    id: root

    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("Image 图像示例")
    color: "#f0f0f0"

    // 主要内容区域
    Flickable {
        anchors.fill: parent
        contentHeight: imageGrid.height + 60

        Grid {
            id: imageGrid

            anchors {
                left: parent.left
                right: parent.right
                margins: 30
            }
            columns: 3
            spacing: 20

            // 标题
            Item {
                width: parent.width
                height: titleText.height + 20

                Text {
                    id: titleText
                    text: "Image 图像显示示例"
                    color: "#333"

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 10

                    font {
                        pixelSize: 24
                        bold: true
                    }
                }
            }

            // 占位项，使标题占据3列
            Item {
                width: 1
                height: 1
                visible: false
            }
            Item {
                width: 1
                height: 1
                visible: false
            }

            // 本地图片示例
            LocalImageExample {}

            // 网络图片示例
            NetworkImageExample {}

            // 裁剪填充示例
            CropFillExample {}

            // 拉伸填充示例
            StretchFillExample {}

            // 平铺模式示例
            TileModeExample {}

            // 异步加载示例
            AsyncLoadExample {}

            // 圆形图片示例
            CircularImageExample {}

            // 旋转图片示例
            RotatingImageExample {}

            // 说明文字
            Item {
                width: parent.width
                height: descriptionText.height + 20

                ImageModeDescription {
                    id: descriptionText
                    width: parent.width
                    anchors.top: parent.top
                    anchors.topMargin: 10
                }
            }

            // 占位项，使说明文字占据3列
            Item {
                width: 1
                height: 1
                visible: false
            }
            Item {
                width: 1
                height: 1
                visible: false
            }
        }
    }

    // 图片状态日志函数
    function logImageStatus(imageName, status) {
        if (status === Image.Loading) {
            console.log("正在加载" + imageName + "...")
        } else if (status === Image.Ready) {
            console.log(imageName + "加载完成")
        } else if (status === Image.Error) {
            console.log(imageName + "加载失败")
        }
    }

    // 本地图片示例组件
    component LocalImageExample: ImageExampleItem {
        title: "本地图片"

        Rectangle {
            width: 200
            height: 150
            color: "#e3f2fd"
            radius: 8

            border {
                color: "#2196F3"
                width: 2
            }

            Text {
                anchors.centerIn: parent
                text: "本地图片\n(占位符)"
                color: "#2196F3"
                horizontalAlignment: Text.AlignHCenter

                font {
                    pixelSize: 14
                }
            }
        }
    }

    // 网络图片示例组件
    component NetworkImageExample: ImageExampleItem {
        title: "网络图片"

        Image {
            width: 200
            height: 150

            // --- 修改后的 URL ---
            source: "https://picsum.photos/seed/network/300/200"
            fillMode: Image.PreserveAspectFit

            // 加载状态指示
            LoadingIndicator {
                anchors.fill: parent
                visible: parent.status === Image.Loading
                    text: "加载中..."
                }

                ErrorIndicator {
                    anchors.fill: parent
                    visible: parent.status === Image.Error
                    text: "加载失败"
                }

                onStatusChanged: {
                    root.logImageStatus("网络图片", status)
                }
            }
        }

        // 裁剪填充示例组件
        component CropFillExample: ImageExampleItem {
            title: "裁剪填充"

            Rectangle {
                width: 200
                height: 150
                color: "#fff3e0"
                radius: 8
                clip: true

                border {
                    color: "#FF9800"
                    width: 2
                }

                Image {
                    anchors.fill: parent

                    // --- 修改后的 URL ---
                    source: "https://picsum.photos/seed/wide/400/200"
                    fillMode: Image.PreserveAspectCrop
                }
            }
        }

        // 拉伸填充示例组件
        component StretchFillExample: ImageExampleItem {
            title: "拉伸填充"

            Rectangle {
                width: 200
                height: 150
                color: "#f3e5f5"
                radius: 8

                border {
                    color: "#9C27B0"
                    width: 2
                }

                Image {
                    anchors.fill: parent

                    // --- 修改后的 URL ---
                    source: "https://picsum.photos/seed/tall/100/200"
                    fillMode: Image.Stretch
                }
            }
        }

        // 平铺模式示例组件
        component TileModeExample: ImageExampleItem {
            title: "平铺模式"

            Rectangle {
                width: 200
                height: 150
                color: "#e8f5e9"
                radius: 8
                clip: true

                border {
                    color: "#4CAF50"
                    width: 2
                }

                Image {
                    anchors.fill: parent
                    // --- 修改后的 URL (使用 seed 确保图片一致以便平铺) ---
                    source: "https://picsum.photos/seed/tile/50/50"
                    fillMode: Image.Tile
                }
            }
        }

        // 异步加载示例组件
        component AsyncLoadExample: ImageExampleItem {
            title: "异步加载"

            Image {
                width: 200
                height: 150

                // --- 修改后的 URL ---
                source: "https://picsum.photos/seed/async/300/200"
                asynchronous: true // 异步加载，不阻塞UI
                fillMode: Image.PreserveAspectFit

            AsyncLoadingIndicator {
                    anchors.fill: parent
                    visible: parent.status === Image.Loading
                    progress: parent.progress
                }
            }
        }

        // 圆形图片示例组件
        component CircularImageExample: ImageExampleItem {
            title: "圆形图片"

            Rectangle {
                width: 150
                height: 150
                radius: 75
                color: "#e1f5fe"
                clip: true

                anchors.horizontalCenter: parent.horizontalCenter

                border {
                    color: "#00BCD4"
                    width: 3
                }

                Image {
                    anchors.fill: parent
                    // --- 修改后的 URL ---
                    source: "https://picsum.photos/seed/circle/150/150"
                    fillMode: Image.PreserveAspectCrop
                }
            }
        }

        // 旋转图片示例组件
        component RotatingImageExample: ImageExampleItem {
            title: "旋转图片"

            Image {
                width: 150
                height: 150
                // --- 修改后的 URL ---
                source: "https://picsum.photos/seed/rotate/150/150"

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
        }

        // 图片示例项基础组件
        component ImageExampleItem: Column {
            spacing: 10

            property string title: ""
            default property alias content: contentItem.children

            Item {
                id: contentItem

                width: 200
                height: 150
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: title
                color: "#666"

                font {
                    pixelSize: 12
                }
            }
        }

        // 加载指示器组件
        component LoadingIndicator: Rectangle {
            color: "#40000000"
            radius: 8

            property string text: "加载中..."

            Text {
                anchors.centerIn: parent
                text: parent.text
                color: "white"

                font {
                    pixelSize: 16
                }
            }
        }

        // 错误指示器组件
        component ErrorIndicator: Rectangle {
            color: "#ffebee"
            radius: 8

            property string text: "加载失败"

            Text {
                anchors.centerIn: parent
                text: parent.text
                color: "#c62828"

                font {
                    pixelSize: 16
                }
            }
        }

        // 异步加载指示器组件
        component AsyncLoadingIndicator: Rectangle {
            color: "#40000000"
            radius: 8

            property real progress: 0

            Column {
                anchors.centerIn: parent
                spacing: 10

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "异步加载中..."
                    color: "white"

                    font {
                        pixelSize: 14
                    }
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Math.round(parent.parent.progress * 100) + "%"
                    color: "white"

                    font {
                        pixelSize: 20
                        bold: true
                    }
                }
            }
        }

        // 图片模式说明组件
        component ImageModeDescription: Text {
            text: "Image 填充模式说明：\n" + "• PreserveAspectFit: 保持纵横比，完整显示\n"
                  + "• PreserveAspectCrop: 保持纵横比，裁剪超出部分\n" + "• Stretch: 拉伸填充（默认）\n"
                  + "• Tile: 平铺\n" + "• 异步加载: 使用 asynchronous: true"
            color: "#666"
            lineHeight: 1.4
            wrapMode: Text.WordWrap

            font {
                pixelSize: 14
        }
    }
}
