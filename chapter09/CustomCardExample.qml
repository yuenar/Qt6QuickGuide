import QtQuick
import QtQuick.Window

Window {
    width: 900
    height: 700
    visible: true
    title: qsTr("卡片组件示例")
    color: "#f5f5f5"
    
    Flow {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        CustomCard {
            title: "产品 A"
            subtitle: "新品推荐"
            description: "这是一款非常棒的产品,具有出色的性能和优雅的设计。"
            image: "📱"
            
            onActionClicked: {
                console.log("购买产品 A")
            }
            
            onClicked: {
                console.log("取消产品 A")
            }
        }
        
        CustomCard {
            title: "产品 B"
            subtitle: "限时优惠"
            description: "限时特价,优惠力度空前,机会难得,不容错过!"
            image: "💻"
            
            onActionClicked: {
                console.log("购买产品 B")
            }
            
            onClicked: {
                console.log("取消产品 B")
            }
        }
        
        CustomCard {
            title: "产品 C"
            subtitle: "热门推荐"
            description: "用户好评如潮,销量领先,品质保证。"
            image: "⌚"
            
            onActionClicked: {
                console.log("购买产品 C")
            }
            
            onClicked: {
                console.log("取消产品 C")
            }
        }
    }
}