import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Basic
import Qt.labs.qmlmodels
import QtQuickGuide 1.0

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: qsTr("Qt Quick 6 完整编程指南")

    // 可执行文件查找器
    ExecutableFinder {
        id: executableFinder
    }

    // 文件加载器
    FileLoader {
        id: fileLoader
    }

    // 章节树形模型
    ChapterTreeModel {
        id: chapterTreeModel
        
        Component.onCompleted: {
            setExecutableFinder(executableFinder)
            buildModel(chapterList)
        }
    }

    // 章节项组件
    component ChapterItem: Column {
        id: chapterItem
        spacing: 2
        
        property var chapterData
        property var executableFinder
        property bool expanded: false
        property var chapterExecutables: executableFinder ? executableFinder.getExecutablesForChapter(chapterData.path) : []

        // 章节标题
        Rectangle {
            width: parent.width
            height: 50
            color: chapterMouseArea.containsMouse ? "#e3f2fd" : "transparent"
            radius: 5

            Row {
                anchors.left: parent.left
                anchors.leftMargin: 15
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10

                // 展开/收起图标
                Text {
                    text: chapterItem.expanded ? "▼" : "▶"
                    font.pixelSize: 12
                    color: "#666"
                    anchors.verticalCenter: parent.verticalCenter
                    visible: chapterItem.chapterExecutables && chapterItem.chapterExecutables.length > 1
                }

                // 章节名称
                Text {
                    text: chapterItem.chapterData.name
                    font.pixelSize: 14
                    color: "#333"
                    anchors.verticalCenter: parent.verticalCenter
                    wrapMode: Text.WordWrap
                    width: Math.min(implicitWidth, chapterItem.width + 80)
                }

                // 示例数量标识
                Rectangle {
                    width: countText.width + 12
                    height: 20
                    color: "#2196F3"
                    radius: 10
                    anchors.verticalCenter: parent.verticalCenter
                    visible: chapterItem.chapterExecutables && chapterItem.chapterExecutables.length > 0

                    Text {
                        id: countText
                        text: chapterItem.chapterExecutables ? chapterItem.chapterExecutables.length : 0
                        color: "white"
                        font.pixelSize: 11
                        anchors.centerIn: parent
                    }
                }
            }

            MouseArea {
                id: chapterMouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    console.log("选择了: " + chapterItem.chapterData.name)
                    
                    if (chapterItem.chapterExecutables.length === 0) {
                        console.log("未找到对应的可执行文件: " + chapterItem.chapterData.name)
                        console.log("章节示例可能尚未编译或开发中...")
                        return
                    }
                    
                    if (chapterItem.chapterExecutables.length === 1) {
                        // 只有一个可执行文件，直接启动
                        var success = chapterItem.executableFinder.launchExecutable(chapterItem.chapterExecutables[0])
                        if (success) {
                            console.log("成功启动: " + chapterItem.chapterData.name)
                        } else {
                            console.log("启动失败: " + chapterItem.chapterData.name)
                        }
                    } else {
                        // 多个可执行文件，展开/收起子菜单
                        chapterItem.expanded = !chapterItem.expanded
                    }
                }
            }
        }

        // 子菜单项
        Column {
            width: parent.width
            visible: chapterItem.expanded && chapterItem.chapterExecutables && chapterItem.chapterExecutables.length > 1
            spacing: 1

            Repeater {
                model: chapterItem.chapterExecutables

                Rectangle {
                    width: parent.width
                    height: 40
                    color: subMouseArea.containsMouse ? "#f0f8ff" : "#fafafa"
                    radius: 3

                    Rectangle {
                        width: 2
                        height: parent.height - 10
                        color: "#2196F3"
                        anchors.left: parent.left
                        anchors.leftMargin: 25
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: chapterItem.executableFinder.getExecutableDisplayName(modelData)
                        anchors.left: parent.left
                        anchors.leftMargin: 35
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 13
                        color: "#555"
                        wrapMode: Text.WordWrap
                        width: parent.width - 45
                    }

                    MouseArea {
                        id: subMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            console.log("启动可执行文件: " + modelData)
                            var success = chapterItem.executableFinder.launchExecutable(modelData)
                            if (success) {
                                console.log("成功启动: " + chapterItem.executableFinder.getExecutableDisplayName(modelData))
                            } else {
                                console.log("启动失败: " + chapterItem.executableFinder.getExecutableDisplayName(modelData))
                            }
                        }
                    }
                }
            }
        }
    }

    property var chapterList: [{
            "name": "三：基本可视元素",
            "path": "chapter03"
        }, {
            "name": "四：定位器和布局",
            "path": "chapter04"
        }, {
            "name": "五：用户输入处理",
            "path": "chapter05"
        }, {
            "name": "六：模型、视图与委托",
            "path": "chapter06"
        }, {
            "name": "七：动画系统",
            "path": "chapter07"
        }, {
            "name": "八：状态和转换",
            "path": "chapter08"
        }, {
            "name": "九：自定义组件开发",
            "path": "chapter09"
        }, {
            "name": "十：Qt Quick Controls",
            "path": "chapter10"
        }, {
            "name": "十一：数据绑定与属性",
            "path": "chapter11"
        }, {
            "name": "十二：JavaScript 集成",
            "path": "chapter12"
        }, {
            "name": "十三：Canvas 画布",
            "path": "chapter13"
        }, {
            "name": "十四：实战项目案例",
            "path": "chapter14"
        }, {
            "name": "十五：场景图机制",
            "path": "chapter15"
        }, {
            "name": "十六：性能优化",
            "path": "chapter16"
        }, {
            "name": "十七：高级渲染技术",
            "path": "chapter17"
         }, {
            "name": "十八：架构设计与工程实践",
            "path": "chapter18"
        }, {
            "name": "十九：RHI渲染技术",
            "path": "chapter19"
        }]

    // 计算最大文本宽度的函数
    function calculateMaxTextWidth() {
        var maxWidth = 0
        var testText = Qt.createQmlObject('import QtQuick; Text { font.pixelSize: 14; font.bold: true; visible: false }', window)
        
        for (var i = 0; i < chapterList.length; i++) {
            testText.text = chapterList[i].name
            if (testText.implicitWidth > maxWidth) {
                maxWidth = testText.implicitWidth
            }
        }
        
        testText.destroy()
        // 基础宽度：左边距(15) + 图标宽度(12) + 间距(15) + 文本宽度 + 数字标识宽度(40) + 右边距(15) + 缓冲(20)
        return Math.max(300, maxWidth + 117)
    }

    property real dynamicNavWidth: 350

    RowLayout {
        anchors.fill: parent
        spacing: 0        // 左侧导航栏
        Rectangle {
            Layout.preferredWidth: dynamicNavWidth
            Layout.fillHeight: true
            color: "#f5f5f5"
            border.color: "#e0e0e0"
            border.width: 1

            Column {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 5

                // 标题栏（固定不滚动）
                Text {
                    text: "章节导航"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#333"
                    anchors.horizontalCenter: parent.horizontalCenter
                    bottomPadding: 10
                }

                // TreeView 章节列表
                TreeView {
                    id: treeView
                    width: parent.width
                    height: parent.height - 50 // 减去标题的高度
                    clip: true
                    
                    model: chapterTreeModel
                    
                    delegate: Item {
                        implicitWidth: padding + label.x + label.implicitWidth + padding
                        implicitHeight: model.isChapter ? 50 : 40
                        
                        readonly property real indentation: 20
                        readonly property real padding: 5
                        
                        // TreeView 提供的必需属性
                        required property TreeView treeView
                        required property bool isTreeNode
                        required property bool expanded
                        required property bool hasChildren
                        required property int depth
                        required property int row
                        required property int column
                        required property bool current
                        
                        Rectangle {
                            id: background
                            anchors.fill: parent
                            color: delegateMouseArea.containsMouse ? (model.isChapter ? "#e3f2fd" : "#f0f8ff") : "transparent"
                            radius: model.isChapter ? 5 : 3
                        }
                        
                        // 左侧缩进指示器（仅子项显示）
                        Rectangle {
                            width: 2
                            height: parent.height - 10
                            color: "#2196F3"
                            anchors.left: parent.left
                            anchors.leftMargin: padding + (depth * indentation) + 15
                            anchors.verticalCenter: parent.verticalCenter
                            visible: !model.isChapter
                        }
                        
                        Row {
                                anchors.left: parent.left
                                anchors.leftMargin: padding + (depth * indentation) + (model.isChapter ? 15 : 35)
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 15
                            
                            // 展开/收起指示器（仅章节且有子项时显示）
                            Text {
                                id: indicator
                                text: expanded ? "▼" : "▶"
                                font.pixelSize: 12
                                color: "#666"
                                anchors.verticalCenter: parent.verticalCenter
                                visible: isTreeNode && hasChildren && model.isChapter
                            }
                            
                            // 章节/示例名称
                            Text {
                                id: label
                                text: model.name
                                font.pixelSize: model.isChapter ? 14 : 13
                                color: model.isChapter ? "#333" : "#555"
                                font.bold: model.isChapter
                                anchors.verticalCenter: parent.verticalCenter
                                width: Math.min(implicitWidth, treeView.width - parent.x - (model.isChapter ? 60 : 20))
                                wrapMode: Text.WordWrap
                            }
                        }
                        
                        // 示例数量标识（仅章节显示）
                        Rectangle {
                            id: countBadge
                            width: countText.width + 12
                            height: 20
                            color: "#2196F3"
                            radius: 10
                            anchors.right: parent.right
                            anchors.rightMargin: -padding-40
                            anchors.verticalCenter: parent.verticalCenter
                            visible: model.isChapter && model.executables && model.executables.length > 0
                            
                            Text {
                                id: countText
                                text: model.executables ? model.executables.length : 0
                                color: "white"
                                font.pixelSize: 11
                                anchors.centerIn: parent
                            }
                        }
                        
                        // 鼠标区域处理点击
                        MouseArea {
                            id: delegateMouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            
                            onClicked: {
                                if (model.isChapter) {
                                    console.log("选择了: " + model.name)
                                    
                                    // 显示章节README内容
                                    var readmePath = model.path + "/README.md"
                                    if (model.path === "chapter07") {
                                        readmePath = model.path + "/ReadMe.md"  // chapter07使用ReadMe.md
                                    }
                                    markdownViewer.loadMarkdown(readmePath)
                                    markdownViewer.visible = true
                                    
                                    if (!model.executables || model.executables.length === 0) {
                                        console.log("未找到对应的可执行文件: " + model.name)
                                        console.log("章节示例可能尚未编译或开发中...")
                                        return
                                    }
                                    
                                    if (model.executables.length === 1) {
                                        // 只有一个可执行文件，直接启动
                                        var success = executableFinder.launchExecutable(model.executables[0])
                                        if (success) {
                                            console.log("成功启动: " + model.name)
                                        } else {
                                            console.log("启动失败: " + model.name)
                                        }
                                    } else {
                                        // 多个可执行文件，展开/收起
                                        treeView.toggleExpanded(row)
                                    }
                                } else {
                                    // 启动具体的示例
                                    console.log("启动可执行文件: " + model.path)
                                    var success = executableFinder.launchExecutable(model.path)
                                    if (success) {
                                        console.log("成功启动: " + model.name)
                                    } else {
                                        console.log("启动失败: " + model.name)
                                    }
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
                visible: !markdownViewer.visible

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

            // Markdown内容显示区域
            MarkdownViewer {
                id: markdownViewer
                anchors.fill: parent
                anchors.margins: 20
                visible: false
            }
        }
    }
}
