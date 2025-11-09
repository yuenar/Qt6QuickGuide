/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   输入控件综合示例
 * 文件名:     InputControlsExample.qml
 * 模块功能:  
 * 			- 演示各种输入控件的基本用法
 * 			- 展示文本输入、数值输入、选择控件
 * 			- 提供简洁的控件使用示例
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示常用输入控件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "输入控件示例"
    
    // 滚动视图 - 支持内容超出窗口时滚动
    ScrollView {
        anchors.fill: parent
        
        Column {
            width: parent.width
            spacing: 20
            padding: 20
            
            // 标题文本
            Text {
                text: "输入控件示例"
                font.pixelSize: 24
                font.bold: true
            }
            
            // 单行文本输入框 - 用于输入简短文本
            TextField {
                width: 300
                placeholderText: "请输入文本"  // 占位符文本
            }
            
            // 多行文本输入区域 - 用于输入长文本
            TextArea {
                width: 300
                height: 100
                placeholderText: "请输入多行文本"
                wrapMode: TextArea.Wrap  // 自动换行
            }
            
            // 数值选择框 - 用于输入数值，支持步进调节
            SpinBox {
                from: 0    // 最小值
                to: 100    // 最大值
                value: 50  // 默认值
            }
            
            // 滑动条 - 用于在范围内选择数值
            Slider {
                width: 300
                from: 0    // 最小值
                to: 100    // 最大值
                value: 50  // 默认值
            }
            
            // 复选框 - 用于多选操作
            CheckBox {
                text: "复选框"
                checked: true  // 默认选中
            }
            
            // 单选按钮 - 用于单选操作
            RadioButton {
                text: "单选按钮"
                checked: true  // 默认选中
            }
        }
    }
}