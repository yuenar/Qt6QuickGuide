/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   火焰粒子效果
 * 文件名:     FireEffect.qml
 * 模块功能:  
 *             - 实现逼真的火焰粒子效果
 *             - 包含火焰和烟雾两种粒子类型
 *             - 应用重力、湍流等物理效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      火焰粒子系统演示，展示Qt Quick粒子系统的高级应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Particles

Item {
    // 火焰粒子系统：管理所有粒子效果
    ParticleSystem {
        id: fireSystem
        anchors.fill: parent
        
        // 火焰粒子：橙红色的火焰效果
        ImageParticle {
            groups: ["fire"]
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAiIGhlaWdodD0iMTAiIHZpZXdCb3g9IjAgMCAxMCAxMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iNSIgY3k9IjUiIHI9IjUiIGZpbGw9IiNGRkZGRkYiLz4KPC9zdmc+"
            color: "#ff4500"           // 橙红色火焰
            colorVariation: 0.4       // 颜色变化范围
            alpha: 0.8                // 透明度
            alphaVariation: 0.3       // 透明度变化
            entryEffect: ImageParticle.Scale  // 进入时缩放效果
        }
        
        // 烟雾粒子：灰色的烟雾效果
        ImageParticle {
            groups: ["smoke"]
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIHZpZXdCb3g9IjAgMCAyMCAyMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTAiIGN5PSIxMCIgcj0iMTAiIGZpbGw9IiM4MDgwODAiLz4KPC9zdmc+"
            color: "#404040"          // 深灰色烟雾
            colorVariation: 0.2       // 颜色变化范围
            alpha: 0.3                // 透明度
            alphaVariation: 0.2       // 透明度变化
        }
        
        // 火焰发射器：产生火焰粒子
        Emitter {
            id: fireEmitter
            group: "fire"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            
            width: 100
            height: 20
            
            emitRate: 200             // 每秒发射200个粒子
            lifeSpan: 2000            // 粒子生命周期2秒
            lifeSpanVariation: 500    // 生命周期变化范围
            
            // 粒子速度：向上发射
            velocity: AngleDirection {
                angle: 270            // 向上方向（270度）
                angleVariation: 30    // 角度变化范围
                magnitude: 150        // 速度大小
                magnitudeVariation: 50 // 速度变化范围
            }
            
            size: 15                  // 初始大小
            sizeVariation: 10         // 大小变化范围
            endSize: 5                // 结束时大小
        }
        
        // 烟雾发射器：产生烟雾粒子
        Emitter {
            id: smokeEmitter
            group: "smoke"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 200
            
            width: 50
            height: 20
            
            emitRate: 50              // 每秒发射50个粒子
            lifeSpan: 4000            // 粒子生命周期4秒
            lifeSpanVariation: 1000   // 生命周期变化范围
            
            // 粒子速度：向上缓慢移动
            velocity: AngleDirection {
                angle: 270            // 向上方向
                angleVariation: 15    // 角度变化范围
                magnitude: 80         // 速度大小
                magnitudeVariation: 30 // 速度变化范围
            }
            
            size: 25                  // 初始大小
            sizeVariation: 15         // 大小变化范围
            endSize: 40               // 结束时大小（扩散效果）
        }
        
        // 重力影响：模拟热气上升的浮力效果
        Gravity {
            groups: ["fire", "smoke"]
            magnitude: -50            // 负值表示向上的浮力
            angle: 270                // 向上方向
        }
        
        // 湍流效果：增加粒子的随机摆动
        Turbulence {
            groups: ["fire", "smoke"]
            strength: 30              // 湍流强度
        }
        
        // 年龄影响器：让火焰粒子随时间变化
        Age {
            groups: ["fire"]
            anchors.fill: parent
            once: false               // 持续影响
            lifeLeft: 1000            // 剩余生命时间
            advancePosition: false    // 不改变位置
        }
    }
    
    // 标题文字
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