/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   ListView优化演示页面
 * 文件名:     ListViewOptimization.qml
 * 模块功能:  
 * 			- 演示ListView性能优化技巧
 * 			- 展示大数据集的高效渲染
 * 			- 提供性能测试控制界面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      展示QML ListView的性能优化最佳实践
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick 
import QtQuick.Controls 
import QtQuick.Layouts 
import ListViewOptimization 1.0

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 1000
    height: 700
    visible: true
    title: "第16章：ListView优化"

    OptimizedModel {
        id: dataModel
        
        // 数据模型，启用自动更新
        autoUpdate: true
    }

    ColumnLayout {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            // 标题文本
            text: "ListView性能优化演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            // 控制面板
            Layout.fillWidth: true
            spacing: 20
            
            Button {
                // 生成1000项数据
                text: "生成1000项"
                onClicked: dataModel.generateData(1000)
            }
          
            Button {
                // 生成5000项数据
                text: "生成5000项"
                onClicked: dataModel.generateData(5000)
            }
            
            Button {
                // 清空所有数据
                text: "清空数据"
                onClicked: dataModel.clearData()
            }
            
            Switch {
                // 自动更新开关
                text: "自动更新"
                checked: dataModel.autoUpdate
                onCheckedChanged: dataModel.autoUpdate = checked
            }
            
            Text {
                // 显示当前项目数量
                text: "项目数量: " + dataModel.count
                font.pixelSize: 16
                Layout.alignment: Qt.AlignVCenter
            }
        }

        ScrollView {
            // 滚动视图容器
            Layout.fillWidth: true
            Layout.fillHeight: true
            
            ListView {
                id: listView
                
                // 绑定数据模型
                model: dataModel
                
                // 性能优化设置
                cacheBuffer: 1000  // 缓存区域大小，预加载更多项目
                reuseItems: true   // 启用项目重用，减少内存分配
                
                delegate: OptimizedDelegate {
                    // 优化的委托组件
                    width: listView.width
                    
                    // 性能优化：只在可见区域内启用动画
                    animationEnabled: ListView.view ? 
                        ListView.view.contentY <= y + height && 
                        ListView.view.contentY + ListView.view.height >= y : false
                }
                
                ScrollBar.vertical: ScrollBar {
                    // 垂直滚动条
                    active: true
                }
                
                // 滚动性能监控
                onContentYChanged: {
                    // 可以在这里添加滚动性能监控逻辑
                    // 例如：记录滚动FPS、检测卡顿等
                }
            }
        }

        Text {
            // 优化技巧说明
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
