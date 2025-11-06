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
        
        // 定义自定义属性
        property string title: "用户信息"
        property int userAge: 25
        property real userScore: 85.5
        property bool isActive: true
        property color themeColor: "#2196F3"
        property var userData: {
            "name": "张三",
            "email": "zhangsan@example.com",
            "phone": "138-0000-0000"
        }

        // 只读属性
        readonly property string appVersion: "1.0.0"

        // 属性别名
        property alias infoText: infoDisplay.text
        property alias mainColor: headerRect.color

        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 15

            // 标题栏
            Rectangle {
                id: headerRect
                width: parent.width
                height: 50
                color: customPropertiesDemo.themeColor
                radius: 10

                Text {
                    text: customPropertiesDemo.title
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                }
            }

            // 信息显示
            Column {
                width: parent.width
                spacing: 10

                Text {
                    text: "姓名: " + customPropertiesDemo.userData.name
                    font.pixelSize: 14
                }

                Text {
                    text: "年龄: " + customPropertiesDemo.userAge
                    font.pixelSize: 14
                }

                Text {
                    text: "分数: " + customPropertiesDemo.userScore
                    font.pixelSize: 14
                }

                Text {
                    text: "邮箱: " + customPropertiesDemo.userData.email
                    font.pixelSize: 14
                }

                Text {
                    text: "状态: " + (customPropertiesDemo.isActive ? "在线" : "离线")
                    font.pixelSize: 14
                    color: customPropertiesDemo.isActive ? "#4CAF50" : "#F44336"
                }

                Text {
                    id: infoDisplay
                    text: "版本: " + customPropertiesDemo.appVersion
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }

        // 属性变化监听
        onUserAgeChanged: {
            console.log("年龄变更为:", userAge)
        }

        onIsActiveChanged: {
            console.log("状态变更为:", isActive ? "在线" : "离线")
        }
    }

    // 修改属性的按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 10

        Button {
            text: "增加年龄"
            onClicked: customPropertiesDemo.userAge++
        }

        Button {
            text: "切换状态"
            onClicked: customPropertiesDemo.isActive = !customPropertiesDemo.isActive
        }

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
