/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   属性绑定优化演示页面
 * 文件名:     BindingOptimization.qml
 * 模块功能:  
 * 			- 对比优化前后的属性绑定性能
 * 			- 展示绑定优化技巧
 * 			- 提供性能对比界面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      演示QML属性绑定的性能优化方法
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    
    // 窗口基本属性
    width: 1000
    height: 700
    visible: true
    title: "第16章：属性绑定优化"

    ColumnLayout {
        // 主布局容器
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            // 标题文本
            text: "属性绑定优化对比"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            // 对比展示区域
            Layout.fillWidth: true
            spacing: 40

            GroupBox {
                // 未优化组件展示区
                title: "未优化的绑定"
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                UnoptimizedComponent {
                    // 未优化的组件实例
                    anchors.fill: parent
                    anchors.margins: 10
                }
            }

            GroupBox {
                // 优化后组件展示区
                title: "优化后的绑定"
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                OptimizedComponent {
                    // 优化后的组件实例
                    anchors.fill: parent
                    anchors.margins: 10
                }
            }
        }

        Text {
            // 优化技巧说明
            text: "优化技巧：\n" +
                  "• 避免复杂的属性绑定表达式\n" +
                  "• 使用Binding对象进行条件绑定\n" +
                  "• 缓存计算结果避免重复计算\n" +
                  "• 使用函数而非绑定处理复杂逻辑"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}