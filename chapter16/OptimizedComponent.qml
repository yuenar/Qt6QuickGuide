import QtQuick
import QtQuick.Controls

// 优化后的组件
Rectangle {
    id: root
    color: "lightgreen"
    
    property real animationValue: 0
    
    // 优化1：缓存复杂计算结果
    property real cachedCalculation: 0
    
    // 优化2：使用函数而非绑定处理复杂逻辑
    function updateComplexCalculation() {
        cachedCalculation = Math.sin(animationValue) * Math.cos(animationValue * 2) * 100 + 
                           Math.sqrt(animationValue * 10) * 50 +
                           (animationValue > 0.5 ? animationValue * 200 : animationValue * 100);
    }
    
    // 优化3：缓存颜色计算
    property color cachedColor: "red"
    function updateColor() {
        cachedColor = Qt.rgba(
            Math.abs(Math.sin(animationValue)),
            Math.abs(Math.cos(animationValue * 1.5)),
            Math.abs(Math.sin(animationValue * 2)),
            1.0
        );
    }
    
    // 优化4：缓存状态文本
    property string stageText: "阶段1"
    property color stageColor: "red"
    function updateStage() {
        if (animationValue < 0.2) {
            stageText = "阶段1";
            stageColor = "red";
        } else if (animationValue < 0.4) {
            stageText = "阶段2";
            stageColor = "orange";
        } else if (animationValue < 0.6) {
            stageText = "阶段3";
            stageColor = "yellow";
        } else if (animationValue < 0.8) {
            stageText = "阶段4";
            stageColor = "green";
        } else {
            stageText = "阶段5";
            stageColor = "blue";
        }
    }
    
    // 优化5：使用Timer控制更新频率
    Timer {
        id: updateTimer
        interval: 50 // 20 FPS更新，而非每帧更新
        running: true
        repeat: true
        onTriggered: {
            root.updateComplexCalculation();
            root.updateColor();
            root.updateStage();
        }
    }
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        Text {
            text: "优化版本"
            font.pixelSize: 18
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Rectangle {
            width: 200
            height: 50
            color: root.cachedColor
            
            Text {
                anchors.centerIn: parent
                text: "缓存颜色: " + parent.color.toString().substring(0, 7)
                color: "white"
                font.pixelSize: 12
            }
        }
        
        Text {
            text: root.stageText
            font.pixelSize: 16
            color: root.stageColor
        }
        
        // 优化6：减少字符串拼接频率
        Text {
            id: infoText
            font.pixelSize: 14
            
            Connections {
                target: updateTimer
                function onTriggered() {
                    infoText.text = "值: " + root.cachedCalculation.toFixed(2) + 
                                   " | 动画: " + root.animationValue.toFixed(3) +
                                   " | 状态: " + (root.animationValue > 0.5 ? "高" : "低");
                }
            }
        }
        
        ProgressBar {
            width: 200
            from: 0
            to: 1
            value: root.animationValue
        }
    }
    
    // 同样的动画
    SequentialAnimation on animationValue {
        running: true
        loops: Animation.Infinite
        NumberAnimation { to: 1; duration: 2000 }
        NumberAnimation { to: 0; duration: 2000 }
    }
}