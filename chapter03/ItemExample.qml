

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Item基础示例
 * 文件名:     ItemExample.qml
 * 模块功能:   演示Item组件的基础属性和变换效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/
import QtQuick
import QtQuick.Window

Window {
    id: rootWindow

    // 窗口属性
    width: 640
    height: 480
    visible: true
    title: qsTr("Item 基础示例")

    Item {
        id: rootItem

        anchors.fill: parent

        // 基本几何属性演示
        BasicGeometryDemo {
            x: 50
            y: 50
        }

        // 变换效果演示
        TransformDemo {
            x: 400
            y: 50
        }

        // 裁剪效果演示
        ClipDemo {
            x: 50
            y: 300
        }

        // 说明文字
        Text {
            x: 50
            y: 420
            text: "上方橙色矩形演示了 clip: true 的效果"
            color: "#666"

            font {
                pixelSize: 14
            }
        }

        // Z轴顺序演示
        ZOrderDemo {
            x: 400
            y: 250
        }
    }

    // 基本几何属性演示组件
    component BasicGeometryDemo: Item {
        width: 300
        height: 200

        // 变换属性
        rotation: 30
        scale: 1.2
        opacity: 0.8

        // 裁剪属性
        clip: true

        // 可见性
        visible: true
        enabled: true

        // z轴顺序
        z: 1

        Rectangle {
            width: 100
            height: 100
            color: "blue"

            anchors.centerIn: parent

            Text {
                anchors.centerIn: parent
                text: "Item 子元素"
                color: "white"
            }
        }
    }

    // 变换效果演示组件
    component TransformDemo: Row {
        spacing: 20

        // 旋转效果
        TransformItem {
            transformType: "rotation"
            color: "red"
            rotation: 45
            text: "旋转45°"
        }

        // 缩放效果
        TransformItem {
            transformType: "scale"
            color: "green"
            scale: 0.7
            text: "缩放0.7"
        }

        // 透明度效果
        TransformItem {
            transformType: "opacity"
            color: "purple"
            opacity: 0.5
            text: "透明度0.5"
        }
    }

    // 变换项组件
    component TransformItem: Item {
        id: delegateItem
        width: 80
        height: 80

        property string transformType: ""
        property color color: "gray"
        property string text: ""

        Rectangle {
            anchors.fill: parent
            color: parent.color

            Text {
                anchors.centerIn: parent
                text: delegateItem.text
                color: "white"

                font {
                    pixelSize: 12
                }
            }
        }
    }

    // 裁剪效果演示组件
    component ClipDemo: Item {
        width: 150
        height: 100
        clip: true

        Rectangle {
            width: 200
            height: 150
            color: "orange"
            x: -25
            y: -25

            Text {
                anchors.centerIn: parent
                text: "被裁剪的内容"
                color: "white"

                font {
                    pixelSize: 16
                }
            }
        }
    }

    // Z轴顺序演示组件
    component ZOrderDemo: Item {
        width: 200
        height: 150

        ZOrderRect {
            color: "lightblue"
            z: 1
            text: "z: 1"
            x: 0
            y: 0
        }

        ZOrderRect {
            color: "lightcoral"
            z: 2
            text: "z: 2"
            x: 50
            y: 25
        }

        ZOrderRect {
            color: "lightgreen"
            z: 0
            text: "z: 0"
            x: 25
            y: 50
        }
    }

    // Z轴矩形组件
    component ZOrderRect: Rectangle {
        width: 100
        height: 100

        property string text: ""

        Text {
            anchors.centerIn: parent
            text: parent.text
        }
    }
}
