import QtQuick
import QtQuick.Particles

Item {
    ParticleSystem {
        id: fireSystem
        anchors.fill: parent
        
        // 火焰粒子
        ImageParticle {
            groups: ["fire"]
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAiIGhlaWdodD0iMTAiIHZpZXdCb3g9IjAgMCAxMCAxMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iNSIgY3k9IjUiIHI9IjUiIGZpbGw9IiNGRkZGRkYiLz4KPC9zdmc+"
            color: "#ff4500"
            colorVariation: 0.4
            alpha: 0.8
            alphaVariation: 0.3
            entryEffect: ImageParticle.Scale
        }
        
        // 烟雾粒子
        ImageParticle {
            groups: ["smoke"]
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIHZpZXdCb3g9IjAgMCAyMCAyMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTAiIGN5PSIxMCIgcj0iMTAiIGZpbGw9IiM4MDgwODAiLz4KPC9zdmc+"
            color: "#404040"
            colorVariation: 0.2
            alpha: 0.3
            alphaVariation: 0.2
        }
        
        // 火焰发射器
        Emitter {
            id: fireEmitter
            group: "fire"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            
            width: 100
            height: 20
            
            emitRate: 200
            lifeSpan: 2000
            lifeSpanVariation: 500
            
            velocity: AngleDirection {
                angle: 270
                angleVariation: 30
                magnitude: 150
                magnitudeVariation: 50
            }
            
            size: 15
            sizeVariation: 10
            endSize: 5
        }
        
        // 烟雾发射器
        Emitter {
            id: smokeEmitter
            group: "smoke"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 200
            
            width: 50
            height: 20
            
            emitRate: 50
            lifeSpan: 4000
            lifeSpanVariation: 1000
            
            velocity: AngleDirection {
                angle: 270
                angleVariation: 15
                magnitude: 80
                magnitudeVariation: 30
            }
            
            size: 25
            sizeVariation: 15
            endSize: 40
        }
        
        // 重力影响
        Gravity {
            groups: ["fire", "smoke"]
            magnitude: -50  // 向上的浮力
            angle: 270
        }
        
        // 湍流效果
        Turbulence {
            groups: ["fire", "smoke"]
            strength: 30
            frequency: 0.2
        }
        
        // 年龄影响器 - 让粒子随时间变化
        Age {
            groups: ["fire"]
            anchors.fill: parent
            once: false
            lifeLeft: 1000
            advancePosition: false
        }
    }
    
    Text {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.margins: 20
        text: "火焰粒子效果"
        color: "white"
        font.pixelSize: 24
        font.bold: true
    }
}