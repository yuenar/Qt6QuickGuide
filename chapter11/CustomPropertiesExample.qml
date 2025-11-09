/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义属性示例
 * 文件名:     CustomPropertiesExample.qml
 * 模块功能:  
 * 			- 演示各种类型的自定义属性定义
 * 			- 展示只读属性和属性别名的使用
 * 			- 演示属性变化监听和动态修改
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示自定义属性的使用方法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 500
    height: 400
    visible: true
    title: "自定义属性示例"
    color: "#f5f5f5"
    
    Rectangle {
        id: customPropertiesDemo
        width: 300
        height: 250
        color: "white"
        radius: 15
        anchors.centerIn: parent
        
        // 定义自定义属性 - 各种数据类型
        property string title: "用户信息"           // 字符串属性
        property int userAge: 25                    // 整数属性
        property real userScore: 85.5               // 实数属性
        property bool isActive: true                // 布尔属性
        property color themeColor: "#2196F3"        // 颜色属性
        property var userData: {                    // 对象属性
            "name": "张三",
            "email": "zhangsan@example.com",
            "phone": "138-0000-0000"
        }

        // 只读属性 - 使用readonly关键字
        readonly property string appVersion: "1.0.0"

        // 属性别名 - 暴露内部组件的属性
        property alias infoText: infoDisplay.text
        property alias mainColor: headerRect.color

        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 15

            // 标题栏 - 使用自定义属性
            Rectangle {
                id: headerRect
                width: parent.width
                height: 50
                color: customPropertiesDemo.themeColor  // 绑定到自定义颜色属性
                radius: 10

                Text {
                    text: customPropertiesDemo.title    // 绑定到自定义标题属性
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                }
            }

            // 信息显示区域 - 展示各种属性值
            Column {
                width: parent.width
                spacing: 10

                // 显示对象属性中的姓名
                Text {
                    text: "姓名: " + customPropertiesDemo.userData.name
                    font.pixelSize: 14
                }

                // 显示整数属性
                Text {
                    text: "年龄: " + customPropertiesDemo.userAge
                    font.pixelSize: 14
                }

                // 显示实数属性
                Text {
                    text: "分数: " + customPropertiesDemo.userScore
                    font.pixelSize: 14
                }

                // 显示对象属性中的邮箱
                Text {
                    text: "邮箱: " + customPropertiesDemo.userData.email
                    font.pixelSize: 14
                }

                // 显示布尔属性 - 根据值显示不同文本和颜色
                Text {
                    text: "状态: " + (customPropertiesDemo.isActive ? "在线" : "离线")
                    font.pixelSize: 14
                    color: customPropertiesDemo.isActive ? "#4CAF50" : "#F44336"
                }

                // 显示只读属性
                Text {
                    id: infoDisplay
                    text: "版本: " + customPropertiesDemo.appVersion
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }

        // 属性变化监听 - 当属性值改变时触发
        onUserAgeChanged: {
            console.log("年龄变更为:", userAge)
        }

        onIsActiveChanged: {
            console.log("状态变更为:", isActive ? "在线" : "离线")
        }
    }

    // 修改属性的按钮 - 演示动态修改属性值
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 10

        // 增加年龄按钮
        Button {
            text: "增加年龄"
            onClicked: customPropertiesDemo.userAge++
        }

        // 切换状态按钮
        Button {
            text: "切换状态"
            onClicked: customPropertiesDemo.isActive = !customPropertiesDemo.isActive
        }

        // 改变主题按钮 - 随机选择颜色
        Button {
            text: "改变主题"
            onClicked: {
                var colors = ["#2196F3", "#4CAF50", "#FF9800", "#E91E63"]
                var index = Math.floor(Math.random() * colors.length)
                customPropertiesDemo.themeColor = colors[index]
            }
        }
    }
}
