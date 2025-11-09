/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   卡片组件示例
 * 文件名:     CustomCardExample.qml
 * 模块功能:  
 * 			- 演示自定义卡片组件的使用
 * 			- 展示不同内容的卡片布局
 * 			- 演示卡片的交互功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示卡片组件的实际应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("卡片组件示例")
    color: "#f5f5f5"
    
    // 流式布局 - 自动排列卡片，支持换行
    Flow {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        // 产品A卡片 - 新品推荐
        CustomCard {
            title: "产品 A"
            subtitle: "新品推荐"
            description: "这是一款非常棒的产品,具有出色的性能和优雅的设计。"
            image: "📱"  // 手机图标
            
            // 操作按钮点击处理
            onActionClicked: {
                console.log("购买产品 A")
            }
            
            // 取消按钮点击处理
            onClicked: {
                console.log("取消产品 A")
            }
        }
        
        // 产品B卡片 - 限时优惠
        CustomCard {
            title: "产品 B"
            subtitle: "限时优惠"
            description: "限时特价,优惠力度空前,机会难得,不容错过!"
            image: "💻"  // 电脑图标
            
            onActionClicked: {
                console.log("购买产品 B")
            }
            
            onClicked: {
                console.log("取消产品 B")
            }
        }
        
        // 产品C卡片 - 热门推荐
        CustomCard {
            title: "产品 C"
            subtitle: "热门推荐"
            description: "用户好评如潮,销量领先,品质保证。"
            image: "⌚"  // 手表图标
            
            onActionClicked: {
                console.log("购买产品 C")
            }
            
            onClicked: {
                console.log("取消产品 C")
            }
        }
    }
}