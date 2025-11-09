/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Canvas画布绘制示例主窗口
 * 文件名:     CanvasDrawingExample.qml
 * 模块功能:  
 * 			- 提供Canvas绘制示例的主界面
 * 			- 集成基本绘制、图形绘制、特效绘制页面
 * 			- 支持滑动切换不同示例页面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      Canvas绘制功能的综合展示窗口
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: rootWindow

    height: 900
    width: 900
    visible: true
    title: qsTr("Canvas 画布绘制示例")

    // 滑动视图 - 包含多个绘制示例页面
    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0  // 默认显示第一页

        // 基本绘制功能页面
        BasicDrawingPage {}
        
        // 图形绘制功能页面
        ShapesDrawingPage {}
        
        // 特效绘制功能页面
        EffectsDrawingPage {}
    }

    // 页面指示器 - 显示当前页面位置
    PageIndicator {
        id: indicator
        count: swipeView.count                    // 总页数
        currentIndex: swipeView.currentIndex      // 当前页索引
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 10
    }
}
