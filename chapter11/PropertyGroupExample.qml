

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   属性分组示例
 * 文件名:     PropertyGroupExample.qml
 * 模块功能:
 * 			- 演示内置属性分组的使用(border、font等)
 * 			- 展示自定义属性分组的创建
 * 			- 演示属性分组的访问和绑定
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示属性分组的使用方法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    title: "属性分组示例"
    color: "white"

    Rectangle {
        id: styledRect
        width: 300
        height: 200
        anchors.centerIn: parent

        // 内置属性分组：border - 边框相关属性的分组
        border.width: 3
        border.color: "#2196F3"

        // 内置属性分组：font - 字体相关属性的分组
        property font customFont: Qt.font({
                                              "family": "Arial",
                                              "pixelSize": 18,
                                              "bold": true,
                                              "italic": false
                                          })

        Text {
            text: "属性分组示例"
            anchors.centerIn: parent
            font: styledRect.customFont // 使用font属性分组
            color: styledRect.border.color // 使用border属性分组中的color
        }

        // 自定义属性分组 - 使用QtObject创建主题属性分组
        property QtObject theme: QtObject {
            property color primaryColor: "#2196F3" // 主色
            property color secondaryColor: "#4CAF50" // 辅色
            property color backgroundColor: "#F5F5F5" // 背景色
            property int spacing: 10 // 间距
            property int borderRadius: 8 // 圆角半径
        }

        // 使用自定义属性分组
        Column {
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 50
            spacing: styledRect.theme.spacing // 使用theme分组中的spacing

            // 主色矩形 - 使用theme分组中的属性
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.primaryColor // 使用主色
                radius: styledRect.theme.borderRadius // 使用圆角半径

                Text {
                    text: "主色"
                    anchors.centerIn: parent
                    color: "white"
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        //  改变主矩形的边框颜色来演示点击效果
                        styledRect.border.color = styledRect.theme.primaryColor
                    }
                }
            }

            // 辅色矩形 - 使用theme分组中的属性
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.secondaryColor // 使用辅色
                radius: styledRect.theme.borderRadius // 使用圆角半径

                Text {
                    text: "辅色"
                    anchors.centerIn: parent
                    color: "white"
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        // 改变主矩形的边框颜色来演示点击效果
                        styledRect.border.color = styledRect.theme.secondaryColor
                    }
                }
            }
        }
    }
}
