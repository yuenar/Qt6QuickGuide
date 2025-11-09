/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   属性值源示例
 * 文件名:     PropertySourceExample.qml
 * 模块功能:  
 * 			- 演示Binding对象的条件绑定
 * 			- 展示Timer作为属性值源
 * 			- 演示Animation作为属性值源
 * 			- 展示属性绑定表达式
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示各种属性值源的使用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 700
    visible: true
    title: "属性值源示例"
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 40
        
        // Binding 对象 - 条件绑定示例
        Rectangle {
            id: bindingDemo
            width: 200
            height: 100
            color: "#2196F3"
            
            property bool useBinding: true
            
            // Binding对象 - 可以控制绑定的启用/禁用
            Binding {
                target: bindingDemo        // 绑定目标
                property: "color"          // 绑定属性
                value: "#4CAF50"           // 绑定值
                when: bindingDemo.useBinding  // 绑定条件
            }
            
            Text {
                text: "点击切换绑定"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: parent.useBinding = !parent.useBinding
            }
        }
        
        // Timer 属性值源 - 定时器驱动属性变化
        Rectangle {
            width: 200
            height: 100
            color: timerRect.active ? "#FF9800" : "#E0E0E0"
            
            property bool active: false
            
            Text {
                text: "定时器: " + (parent.active ? "运行中" : "已停止")
                anchors.centerIn: parent
                color: parent.active ? "white" : "#666"
            }
            
            // Timer作为属性值源 - 定期触发属性变化
            Timer {
                id: timerRect
                interval: 1000    // 1秒间隔
                running: true     // 自动运行
                repeat: true      // 重复执行
                onTriggered: parent.active = !parent.active  // 切换状态
            }
        }
        
        // Animation 属性值源 - 动画驱动属性变化
        Rectangle {
            id: animRect
            width: 100
            height: 100
            color: "#9C27B0"
            
            // SequentialAnimation作为rotation属性的值源
            SequentialAnimation on rotation {
                loops: Animation.Infinite  // 无限循环
                running: true              // 自动运行
                
                // 旋转动画
                NumberAnimation {
                    from: 0
                    to: 360
                    duration: 2000
                    easing.type: Easing.InOutQuad
                }
                
                // 暂停动画
                PauseAnimation {
                    duration: 500
                }
            }
            
            Text {
                text: "旋转"
                anchors.centerIn: parent
                color: "white"
            }
        }
        
        // 属性绑定表达式 - 表达式作为属性值源
        Row {
            spacing: 20
            
            // 源矩形 - 提供数据源
            Rectangle {
                id: sourceRect
                width: 80
                height: 80
                color: "#F44336"
                
                property int counter: 0
                
                Text {
                    text: parent.counter
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: parent.counter++  // 点击增加计数
                }
            }
            
            // 箭头指示
            Text {
                text: "→"
                font.pixelSize: 32
                anchors.verticalCenter: parent.verticalCenter
            }
            
            // 目标矩形 - 绑定到源数据
            Rectangle {
                width: 80
                height: 80
                color: "#4CAF50"
                
                // 属性绑定表达式 - 自动计算并更新
                property int value: sourceRect.counter * 2
                
                Text {
                    text: parent.value
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
            }
        }
    }
}
