import QtQuick 
import QtQuick.Controls 
import QtQuick.Layouts 
import ListViewOptimization 1.0

ApplicationWindow {
    id: window
    width: 1000
    height: 700
    visible: true
    title: "第16章：ListView优化"

    OptimizedModel {
        id: dataModel
        autoUpdate: true
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "ListView性能优化演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 20
            
            Button {
                text: "生成1000项"
                onClicked: dataModel.generateData(1000)
            }
            
            Button {
                text: "生成5000项"
                onClicked: dataModel.generateData(5000)
            }
            
            Button {
                text: "清空数据"
                onClicked: dataModel.clearData()
            }
            
            Switch {
                text: "自动更新"
                checked: dataModel.autoUpdate
                onCheckedChanged: dataModel.autoUpdate = checked
            }
            
            Text {
                text: "项目数量: " + dataModel.count
                font.pixelSize: 16
                Layout.alignment: Qt.AlignVCenter
            }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            
            ListView {
                id: listView
                model: dataModel
                
                // 优化设置
                cacheBuffer: 1000  // 缓存区域大小
                reuseItems: true   // 重用项目
                
                delegate: OptimizedDelegate {
                    width: listView.width
                    
                    // 优化：只在可见时更新动画
                    animationEnabled: ListView.view ? ListView.view.contentY <= y + height && 
                                                     ListView.view.contentY + ListView.view.height >= y : false
                }
                
                // 添加滚动指示器
                ScrollBar.vertical: ScrollBar {
                    active: true
                }
                
                // 性能监控
                onContentYChanged: {
                    // 可以在这里添加滚动性能监控
                }
            }
        }

        Text {
            text: "优化技巧：\n" +
                  "• 使用cacheBuffer预加载项目\n" +
                  "• 启用reuseItems重用委托\n" +
                  "• 简化委托组件结构\n" +
                  "• 避免在委托中使用复杂绑定"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
