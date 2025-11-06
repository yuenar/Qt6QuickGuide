import QtQuick
import QtQuick.Controls

// 未优化的组件 - 存在性能问题
Rectangle {
    id: root
    color: "lightcoral"
    
    property real animationValue: 0
    
    // 问题1：复杂的绑定表达式
    property real complexCalculation: Math.sin(animationValue) * Math.cos(animationValue * 2) * 100 + 
                                     Math.sqrt(animationValue * 10) * 50 +
                                     (animationValue > 0.5 ? animationValue * 200 : animationValue * 100)
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        Text {
            text: "未优化版本"
            font.pixelSize: 18
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        // 问题2：每次都重新计算的绑定
        Rectangle {
            width: 200
            height: 50
            color: Qt.rgba(
                Math.abs(Math.sin(root.animationValue)),
                Math.abs(Math.cos(root.animationValue * 1.5)),
                Math.abs(Math.sin(root.animationValue * 2)),
                1.0
            )
            
            Text {
                anchors.centerIn: parent
                text: "复杂颜色计算: " + parent.color.toString().substring(0, 7)
                color: "white"
                font.pixelSize: 12
            }
        }
        
        // 问题3：多层嵌套的条件绑定
        Text {
            text: root.animationValue < 0.2 ? "阶段1" :
                  root.animationValue < 0.4 ? "阶段2" :
                  root.animationValue < 0.6 ? "阶段3" :
                  root.animationValue < 0.8 ? "阶段4" : "阶段5"
            font.pixelSize: 16
            color: root.animationValue < 0.2 ? "red" :
                   root.animationValue < 0.4 ? "orange" :
                   root.animationValue < 0.6 ? "yellow" :
                   root.animationValue < 0.8 ? "green" : "blue"
        }
        
        // 问题4：频繁的字符串拼接
        Text {
            text: "值: " + root.complexCalculation.toFixed(2) + 
                  " | 动画: " + root.animationValue.toFixed(3) +
                  " | 状态: " + (root.animationValue > 0.5 ? "高" : "低")
            font.pixelSize: 14
        }
        
        ProgressBar {
            width: 200
            from: 0
            to: 1
            value: root.animationValue
        }
    }
    
    // 连续动画导致频繁的绑定更新
    SequentialAnimation on animationValue {
        running: true
        loops: Animation.Infinite
        NumberAnimation { to: 1; duration: 2000 }
        NumberAnimation { to: 0; duration: 2000 }
    }
}