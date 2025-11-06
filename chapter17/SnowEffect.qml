import QtQuick 6.8
import QtQuick.Particles 6.8

Item {
    ParticleSystem {
        id: snowSystem
        anchors.fill: parent
        
        ImageParticle {
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAiIGhlaWdodD0iMTAiIHZpZXdCb3g9IjAgMCAxMCAxMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBvbHlnb24gcG9pbnRzPSI1LDAgNi41LDMuNSAxMCwzLjUgNy41LDYgOC41LDEwIDUsOCAyLjUsMTAgMi41LDYgMCwzLjUgMy41LDMuNSIgZmlsbD0iI0ZGRkZGRiIvPgo8L3N2Zz4="
            color: "#ffffff"
            colorVariation: 0.1
            alpha: 0.8
            alphaVariation: 0.3
            rotation: 0
            rotationVariation: 360
            rotationVelocity: 45
            rotationVelocityVariation: 90
        }
        
        Emitter {
            id: snowEmitter
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 10
            
            emitRate: 100
            lifeSpan: 8000
            lifeSpanVariation: 2000
            
            velocity: AngleDirection {
                angle: 90
                angleVariation: 15
                magnitude: 50
                magnitudeVariation: 30
            }
            
            size: 8
            sizeVariation: 6
        }
        
        // 重力
        Gravity {
            magnitude: 30
            angle: 90
        }
        
        // 风力效果
        Wander {
            anchors.fill: parent
            xVariance: 100
            pace: 200
        }
        
        // 湍流
        Turbulence {
            strength: 15
            frequency: 0.1
        }
    }
    
    Text {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.margins: 20
        text: "雪花飘落效果"
        color: "white"
        font.pixelSize: 24
        font.bold: true
    }
    
    // 添加一些装饰性的雪堆
    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: 50
        
        Repeater {
            model: 10
            Rectangle {
                width: parent.width / 10
                height: Math.random() * 30 + 20
                color: "#f0f8ff"
                anchors.bottom: parent.bottom
            }
        }
    }
}