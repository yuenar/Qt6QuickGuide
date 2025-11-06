import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 600
    height: 700
    title: "滚动视图和列表视图"
    
    TabView {
        anchors.fill: parent
        tabBarPosition: Qt.BottomEdge
        
        tabPosition: Qt.BottomEdge
        
        Tab {
            title: "ScrollView"
            
            ScrollView {
                anchors.fill: parent
                contentWidth: availableWidth
                
                ColumnLayout {
                    width: parent.width
                    spacing: 30
                    anchors.margins: 30
                    
                    // 基本滚动视图
                    GroupBox {
                        title: "ScrollView 基本用法"
                        Layout.fillWidth: true
                        
                        ColumnLayout {
                            anchors.fill: parent
                            spacing: 20
                            
                            Text {
                                text: "这是一个包含大量内容的滚动区域，当内容超出视图边界时会自动显示滚动条。"
                                font.pixelSize: 14
                                wrapMode: Text.Wrap
                                Layout.fillWidth: true
                            }
                            
                            RowLayout {
                                Layout.fillWidth: true
                                
                                Repeater {
                                    model: 20
                                    delegate: Button {
                                        text: "按钮 " + (index + 1)
                                        onClicked: {
                                            console.log("点击按钮:", index + 1)
                                        }
                                    }
                                }
                            }
                            
                            Repeater {
                                model: 10
                                delegate: Rectangle {
                                    width: parent.width
                                    height: 60
                                    color: index % 2 === 0 ? "#F5F5F5" : "#FFFFFF"
                                    border.color: "#E0E0E0"
                                    border.width: 1
                                    
                                    Text {
                                        anchors.centerIn: parent
                                        text: "项目 " + (index + 1)
                                        font.pixelSize: 16
                                    }
                                    
                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: {
                                            console.log("点击项目:", index + 1)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // 水平滚动视图
                    GroupBox {
                        title: "水平滚动视图"
                        Layout.fillWidth: true
                        
                        ScrollView {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 100
                            horizontalScrollBarPolicy: Qt.ScrollBarAlwaysOn
                            verticalScrollBarPolicy: Qt.ScrollBarAlwaysOff
                            
                            contentWidth: 1000
                            contentHeight: parent.height
                            
                            Row {
                                spacing: 20
                                
                                Repeater {
                                    model: 20
                                    
                                    Card {
                                        width: 120
                                        height: 80
                                        
                                        Column {
                                            anchors.fill: parent
                                            anchors.margins: 10
                                            
                                            Text {
                                                text: "卡片 " + (index + 1)
                                                font.pixelSize: 14
                                                font.bold: true
                                            }
                                            
                                            Text {
                                                text: "这是一个水平滚动的卡片"
                                                font.pixelSize: 12
                                                color: "#666666"
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // 自定义滚动条
                    GroupBox {
                        title: "自定义滚动条样式"
                        Layout.fillWidth: true
                        
                        ScrollView {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 150
                            
                            contentWidth: parent.width
                            contentHeight: 400
                            
                            ScrollBar.vertical: ScrollBar {
                                policy: ScrollBar.AlwaysOn
                                
                                background: Rectangle {
                                    implicitWidth: 6
                                    color: "#E0E0E0"
                                    radius: 3
                                }
                                
                                groove: Rectangle {
                                    implicitWidth: 6
                                    color: "#E0E0E0"
                                    radius: 3
                                }
                                
                                handle: Rectangle {
                                    implicitWidth: 6
                                    color: "#2196F3"
                                    radius: 3
                                    
                                    Behavior on color {
                                        ColorAnimation { duration: 150 }
                                    }
                                }
                            }
                            
                            Column {
                                width: parent.width
                                anchors.margins: 20
                                
                                Repeater {
                                    model: 15
                                    delegate: Rectangle {
                                        width: parent.width
                                        height: 60
                                        color: index % 2 === 0 ? "#F5F5F5" : "#FFFFFF"
                                        border.color: "#E0E0E0"
                                        border.width: 1
                                        
                                        Text {
                                            anchors.centerIn: parent
                                            text: "自定义滚动条项目 " + (index + 1)
                                            font.pixelSize: 14
                                        }
                                        
                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: {
                                                console.log("点击:", index + 1)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        
        Tab {
            title: "ListView"
            
            ScrollView {
                anchors.fill: parent
                contentWidth: availableWidth
                
                ColumnLayout {
                    width: parent.width
                    spacing: 30
                    anchors.margins: 30
                    
                    // 基本列表视图
                    GroupBox {
                        title: "ListView 基本用法"
                        Layout.fillWidth: true
                        
                        ColumnLayout {
                            anchors.fill: parent
                            spacing: 15
                            
                            Text {
                                text: "ListView 是 Qt Quick 中最常用的列表控件，支持数据绑定和委托模式。"
                                font.pixelSize: 14
                                wrapMode: Text.Wrap
                                Layout.fillWidth: true
                            }
                            
                            ListView {
                                model: 20
                                delegate: listItemDelegate
                                width: parent.width
                                height: 300
                                
                                highlight: Rectangle {
                                    color: "#2196F3"
                                    radius: 4
                                    
                                    Behavior on color {
                                        ColorAnimation { duration: 150 }
                                    }
                                }
                                
                                highlightMoveDuration: 150
                            }
                        }
                    }
                    
                    // 自定义委托的列表
                    GroupBox {
                        title: "自定义委托列表"
                        Layout.fillWidth: true
                        
                        ListView {
                            model: [
                                {title: "邮件", subtitle: "收到新邮件", icon: "📧", time: "10:30"},
                                {title: "日历", subtitle: "重要会议", icon: "📅", time: "14:00"},
                                {title: "联系人", subtitle: "生日提醒", icon: "👤", time: "16:15"},
                                {title: "地图", subtitle: "导航路线", icon: "🗺️", time: "09:45"},
                                {title: "音乐", subtitle: "新歌推荐", icon: "🎵", time: "11:20"},
                                {title: "设置", subtitle: "系统更新", icon: "⚙️", time: "15:30"},
                                {title: "相机", subtitle: "拍摄模式", icon: "📷", time: "13:10"},
                                {title: "文件", subtitle: "文档管理", icon: "📁", time: "12:00"},
                                {title: "浏览器", subtitle: "收藏夹", icon: "🌐", time: "10:05"},
                                {title: "计算器", subtitle: "科学计算", icon: "🧮", time: "16:45"}
                            ]
                            
                            delegate: CustomDelegate {
                                title: model.title
                                subtitle: model.subtitle
                                icon: model.icon
                                time: model.time
                            }
                            
                            width: parent.width
                            height: 350
                        }
                    }
                    
                    // 横向列表
                    GroupBox {
                        title: "横向滚动列表"
                        Layout.fillWidth: true
                        
                        ListView {
                            orientation: Qt.Horizontal
                            model: 12
                            
                            delegate: Rectangle {
                                width: 100
                                height: 80
                                color: index % 2 === 0 ? "#4CAF50" : "#8BC34A"
                                radius: 8
                                margin: 5
                                
                                Text {
                                    anchors.centerIn: parent
                                    text: "项目 " + (index + 1)
                                    color: "white"
                                    font.pixelSize: 12
                                    font.bold: true
                                }
                                
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("点击横向项目:", index + 1)
                                    }
                                }
                            }
                            
                            width: parent.width
                            height: 100
                        }
                    }
                }
            }
        }
    }
    
    // 基本列表项委托
    Component {
        id: listItemDelegate
        
        Rectangle {
            width: parent.width
            height: 50
            color: index % 2 === 0 ? "#F5F5F5" : "#FFFFFF"
            border.color: "#E0E0E0"
            border.width: 1
            
            Text {
                anchors.left: parent.left
                anchors.leftMargin: 15
                anchors.verticalCenter: parent.verticalCenter
                text: "列表项 " + (index + 1)
                font.pixelSize: 16
            }
            
            Text {
                anchors.right: parent.right
                anchors.rightMargin: 15
                anchors.verticalCenter: parent.verticalCenter
                text: "第 " + (index + 1) + " 项"
                font.pixelSize: 12
                color: "#666666"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    parent.ListView.view.currentIndex = index
                    console.log("选择项目:", index + 1)
                }
            }
        }
    }
    
    // 自定义委托
    Component {
        id: CustomDelegate
        
        Rectangle {
            width: parent.width
            height: 60
            color: index % 2 === 0 ? "#FFFFFF" : "#F9F9F9"
            border.color: "#E0E0E0"
            border.width: 1
            
            Row {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 15
                
                Text {
                    text: icon
                    font.pixelSize: 20
                }
                
                Column {
                    spacing: 2
                    width: parent.width - 150
                    
                    Text {
                        text: title
                        font.pixelSize: 14
                        font.bold: true
                    }
                    
                    Text {
                        text: subtitle
                        font.pixelSize: 12
                        color: "#666666"
                    }
                }
                
                Text {
                    text: time
                    font.pixelSize: 12
                    color: "#999999"
                }
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    console.log("点击:", title)
                }
            }
        }
    }
}