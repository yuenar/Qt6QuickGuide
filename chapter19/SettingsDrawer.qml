/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自适应设置抽屉组件
 * 文件名:     SettingsDrawer.qml
 * 模块功能:  
 * 			- 提供响应式设置面板
 * 			- 支持横屏/竖屏自适应
 * 			- 移动端和桌面端差异化处理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      基于Qt官方示例代码，添加注释说明
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 添加注释，遵循编码规范
 ***************************************************************************/

// Copyright (C) 2023 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR BSD-3-Clause

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

/**
 * 自适应设置抽屉组件
 * 根据屏幕方向和平台类型自动调整显示方式
 */
Page {
    id: settingsDrawer
    
    // 默认属性：将子组件添加到内容布局中
    default property alias content: contentLayout.children
    
    // 必需属性：屏幕方向状态
    required property bool isLandscape
    
    // 只读属性：检测是否为移动平台
    readonly property bool isMobile: Qt.platform.os === "android" || Qt.platform.os === "ios"
    
    // 抽屉开关状态（移动端默认关闭，桌面端默认开启）
    property bool isOpen: isMobile ? false : true

    title: "Settings"

    // 响应屏幕方向变化
    onIsLandscapeChanged: updateState();
    
    // 组件完成时初始化状态
    Component.onCompleted: updateState();
    
    // 响应开关状态变化
    onIsOpenChanged: updateState();
    
    // 初始位置
    x: 0
    y: 0

    /**
     * 状态更新函数
     * 根据当前的开关状态和屏幕方向设置对应的状态
     */
    function updateState() {
        if (isOpen)
            if (isLandscape)
                settingsDrawer.state = "Landscape_Visible"    // 横屏显示
            else
                settingsDrawer.state = "Portrait_Visible"     // 竖屏显示
        else
            if (isLandscape)
                settingsDrawer.state = "Landscape_Hidden"     // 横屏隐藏
            else
                settingsDrawer.state = "Portrait_Hidden"      // 竖屏隐藏
    }

    /**
     * 状态定义
     * 定义四种不同的显示状态
     */
    states: [
        /**
         * 横屏显示状态
         * 抽屉从左侧滑入
         */
        State {
            name: "Landscape_Visible"
            PropertyChanges {
                settingsDrawer.x: 0                          // 完全显示
            }
        },
        /**
         * 横屏隐藏状态
         * 抽屉向左侧滑出
         */
        State {
            name: "Landscape_Hidden"
            PropertyChanges {
                settingsDrawer.x: -settingsDrawer.width      // 完全隐藏
            }
        },
        /**
         * 竖屏显示状态
         * 抽屉从顶部滑入
         */
        State {
            name: "Portrait_Visible"
            PropertyChanges {
                settingsDrawer.y: 0                          // 完全显示
            }
        },
        /**
         * 竖屏隐藏状态
         * 抽屉向顶部滑出
         */
        State {
            name: "Portrait_Hidden"
            PropertyChanges {
                settingsDrawer.y: -settingsDrawer.height     // 完全隐藏
            }
        }
    ]

    /**
     * 状态转换动画
     * 定义状态切换时的动画效果
     */
    transitions: [
        /**
         * 横屏显示到隐藏的转换
         * X轴方向的滑动动画
         */
        Transition {
            from: "Landscape_Visible"
            to: "Landscape_Hidden"
            NumberAnimation {
                duration: 400                    // 动画持续时间400ms
                property: "x"                    // 动画属性为x坐标
                easing.type: Easing.InOutQuad    // 缓动类型：先加速后减速
            }
        },
        /**
         * 横屏隐藏到显示的转换
         * X轴方向的滑动动画
         */
        Transition {
            from: "Landscape_Hidden"
            to: "Landscape_Visible"
            NumberAnimation {
                duration: 400                    // 动画持续时间400ms
                property: "x"                    // 动画属性为x坐标
                easing.type: Easing.InOutQuad    // 缓动类型：先加速后减速
            }
        },
        /**
         * 竖屏显示到隐藏的转换
         * Y轴方向的滑动动画
         */
        Transition {
            from: "Portrait_Visible"
            to: "Portrait_Hidden"
            NumberAnimation {
                duration: 400                    // 动画持续时间400ms
                property: "y"                    // 动画属性为y坐标
                easing.type: Easing.InOutQuad    // 缓动类型：先加速后减速
            }
        },
        /**
         * 竖屏隐藏到显示的转换
         * Y轴方向的滑动动画
         */
        Transition {
            from: "Portrait_Hidden"
            to: "Portrait_Visible"
            NumberAnimation {
                duration: 400                    // 动画持续时间400ms
                property: "y"                    // 动画属性为y坐标
                easing.type: Easing.InOutQuad    // 缓动类型：先加速后减速
            }
        }
    ]

    /**
     * 页面头部
     * 显示设置面板标题
     */
    header: Label {
        text: settingsDrawer.title
        horizontalAlignment: Text.AlignHCenter    // 水平居中对齐
        verticalAlignment: Text.AlignVCenter      // 垂直居中对齐
        font.pointSize: 20                        // 字体大小
    }

    /**
     * 滚动视图容器
     * 当内容超出可视区域时提供滚动功能
     */
    ScrollView {
        anchors.fill: parent
        padding: 10                               // 内边距

        /**
         * 内容布局容器
         * 垂直排列所有设置项
         */
        ColumnLayout {
            id: contentLayout
        }
    }
}
