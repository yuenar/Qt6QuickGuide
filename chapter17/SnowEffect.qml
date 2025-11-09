/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   雪花粒子效果
 * 文件名:     SnowEffect.qml
 * 模块功能:  
 *             - 实现逼真的雪花飘落效果
 *             - 包含重力、风力和湍流等物理效果
 *             - 添加装饰性的雪堆效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      雪花粒子系统演示，展示Qt Quick粒子系统的冬季场景应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Particles

Item {
    // 雪花粒子系统：管理所有雪花效果
    ParticleSystem {
        id: snowSystem
        anchors.fill: parent
        
        // 雪花粒子：白色的雪花图像粒子
        ImageParticle {
            source: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAiIGhlaWdodD0iMTAiIHZpZXdCb3g9IjAgMCAxMCAxMCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBvbHlnb24gcG9pbnRzPSI1LDAgNi41LDMuNSAxMCwzLjUgNy41LDYgOC41LDEwIDUsOCAyLjUsMTAgMi41LDYgMCwzLjUgMy41LDMuNSIgZmlsbD0iI0ZGRkZGRiIvPgo8L3N2Zz4="
            color: "#ffffff"                    // 白色雪花
            colorVariation: 0.1               // 颜色变化范围
            alpha: 0.8                        // 透明度
            alphaVariation: 0.3               // 透明度变化
            rotation: 0                       // 初始旋转角度
            rotationVariation: 360            // 旋转角度变化范围
            rotationVelocity: 30              // 旋转速度
            rotationVelocityVariation: 60     // 旋转速度变化
        }
        
        // 雪花发射器：从顶部产生雪花粒子
        Emitter {
            id: snowEmitter
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 20
            
            emitRate: 120                     // 每秒发射120个雪花
            lifeSpan: 10000                   // 雪花生命周期10秒
            lifeSpanVariation: 3000           // 生命周期变化范围
            
            // 雪花速度：向下飘落
            velocity: AngleDirection {
                angle: 90                     // 向下方向（90度）
                angleVariation: 20            // 角度变化范围
                magnitude: 60                 // 速度大小
                magnitudeVariation: 40        // 速度变化范围
            }
            
            size: 12                          // 雪花大小
            sizeVariation: 8                  // 大小变化范围
        }
        
        // 重力效果：模拟雪花受重力影响下落
        Gravity {
            magnitude: 30                     // 重力强度
            angle: 90                         // 重力方向（向下）
        }
        
        // 风力效果：模拟风吹雪花的摆动
        Wander {
            anchors.fill: parent
            xVariance: 100                    // 水平摆动范围
            pace: 200                         // 摆动频率
        }
        
        // 湍流效果：增加雪花的随机飘动
        Turbulence {
            strength: 15                      // 湍流强度
        }
    }
    
    // 标题文字
    Text {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.margins: 20
        text: "雪花飘落效果"
        color: "white"
        font.pixelSize: 24
        font.bold: true
    }
    
    // 装饰性雪堆：底部的积雪效果
    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: 50
        
        // 雪堆重复器：创建多个不同高度的雪堆
        Repeater {
            model: 10
            Rectangle {
                width: parent.width / 10
                height: Math.random() * 30 + 20    // 随机高度的雪堆
                color: "#f0f8ff"                   // 淡蓝白色
                anchors.bottom: parent.bottom
            }
        }
    }
}