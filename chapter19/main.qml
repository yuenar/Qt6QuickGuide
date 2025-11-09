/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Qt RHI 累积纹理三角形渲染器主界面
 * 文件名:     main.qml
 * 模块功能:  
 * 			- 展示Qt RHI渲染技术
 * 			- 提供三角形累积渲染演示
 * 			- 支持实时参数调节和控制
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      演示Qt RHI(Rendering Hardware Interface)的累积纹理渲染功能
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 添加注释，遵循编码规范
 ***************************************************************************/

import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts

import SceneGraphRendering

/**
 * 主窗口容器
 * 使用Rectangle作为根容器，提供固定尺寸的窗口
 */
Rectangle {
    id: window
    width: 1000                    // 窗口宽度
    height: 700                    // 窗口高度
    visible: true                  // 窗口可见性
    // title: "Qt RHI 累积纹理三角形渲染器"

    /**
     * 主布局容器
     * 使用RowLayout实现左右分栏布局
     */
    RowLayout {
        anchors.fill: parent
        anchors.margins: 10

        /**
         * 左侧渲染区域
         * 包含RHI渲染组件和状态显示
         */
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            /**
             * RHI渲染组件
             * 负责三角形的累积渲染和动画效果
             */
            ExampleRhiItem {
                id: rhiItem
                anchors.fill: parent
                anchors.margins: 5

                /**
                 * 渲染区域边框
                 * 用于清晰显示渲染区域边界
                 */
                Rectangle {
                    anchors.fill: parent
                    color: "transparent"
                    border.color: "gray"
                    border.width: 2
                    z: -1                  // 置于背景层
                }

                /**
                 * 连续旋转动画
                 * 为渲染内容添加旋转效果，展示动态渲染能力
                 */
                NumberAnimation on angle {
                    from: 0
                    to: 360
                    duration: 8000         // 8秒完成一次旋转
                    loops: Animation.Infinite
                }
            }

            /**
             * 状态信息显示
             * 实时显示当前渲染状态和参数
             */
            Text {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 10
                text: "累积模式: " + (rhiItem.accumulationMode ? "开启" : "关闭") +
                      "\n透明度: " + rhiItem.backgroundAlpha.toFixed(2) +
                      "\n角度: " + rhiItem.angle.toFixed(1) + "°"
                color: "white"
                style: Text.Outline      // 文字描边效果
                styleColor: "black"      // 描边颜色
            }
        }

        /**
         * 右侧控制面板
         * 提供各种渲染参数控制和操作按钮
         */
        Rectangle {
            Layout.preferredWidth: 280
            Layout.fillHeight: true
            color: "#f0f0f0"           // 浅灰色背景
            border.color: "#d0d0d0"    // 边框颜色
            border.width: 1

            /**
             * 滚动视图容器
             * 当控制项过多时提供滚动功能
             */
            ScrollView {
                anchors.fill: parent
                anchors.margins: 10

                /**
                 * 控制项垂直布局
                 * 包含所有控制组件的主容器
                 */
                ColumnLayout {
                    width: 260
                    spacing: 15

                    /**
                     * 面板标题
                     */
                    Text {
                        text: "三角形控制面板"
                        font.bold: true
                        font.pixelSize: 16
                    }

                    /**
                     * 累积模式开关
                     * 控制是否启用累积渲染模式
                     */
                    CheckBox {
                        text: "累积模式"
                        checked: rhiItem.accumulationMode
                        onCheckedChanged: rhiItem.accumulationMode = checked
                    }

                    /**
                     * 背景透明度控制组
                     * 调节背景的透明度，影响累积效果
                     */
                    ColumnLayout {
                        Layout.fillWidth: true
                        Text { text: "背景透明度: " + backgroundSlider.value.toFixed(2) }
                        Slider {
                            id: backgroundSlider
                            Layout.fillWidth: true
                            from: 0.0              // 最小值：完全透明
                            to: 1.0                // 最大值：完全不透明
                            value: 1.0             // 默认值：完全不透明
                            onValueChanged: rhiItem.backgroundAlpha = value
                        }
                    }

                    /**
                     * 分隔线
                     * 用于视觉分组
                     */
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    /**
                     * 预设三角形按钮组
                     * 提供快速添加不同颜色三角形的功能
                     */
                    Text {
                        text: "预设三角形"
                        font.bold: true
                    }

                    /**
                     * 添加红色三角形按钮
                     * 在指定位置添加纯红色三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加红色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                -0.5, 0.3, 1.0, 0.0, 0.0,  // 顶点1: 红色(x, y, r, g, b)
                                0.0, 0.3, 1.0, 0.0, 0.0,   // 顶点2: 红色
                                -0.25, 0.8, 1.0, 0.0, 0.0  // 顶点3: 红色
                            );
                        }
                    }

                    /**
                     * 添加绿色三角形按钮
                     * 在指定位置添加纯绿色三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加绿色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                0.1, -0.2, 0.0, 1.0, 0.0,  // 顶点1: 绿色(x, y, r, g, b)
                                0.6, -0.2, 0.0, 1.0, 0.0,  // 顶点2: 绿色
                                0.35, 0.3, 0.0, 1.0, 0.0   // 顶点3: 绿色
                            );
                        }
                    }

                    /**
                     * 添加蓝色三角形按钮
                     * 在指定位置添加纯蓝色三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加蓝色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                0.2, -0.7, 0.0, 0.0, 1.0,  // 顶点1: 蓝色(x, y, r, g, b)
                                0.7, -0.7, 0.0, 0.0, 1.0,  // 顶点2: 蓝色
                                0.45, -0.2, 0.0, 0.0, 1.0  // 顶点3: 蓝色
                            );
                        }
                    }

                    /**
                     * 添加彩色三角形按钮
                     * 添加具有渐变色效果的三角形（每个顶点不同颜色）
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加彩色三角形"
                        onClicked: {
                            rhiItem.addTriangle(
                                -0.3, -0.5, 1.0, 0.0, 0.0,  // 顶点1: 红色
                                0.3, -0.5, 0.0, 1.0, 0.0,   // 顶点2: 绿色
                                0.0, 0.0, 0.0, 0.0, 1.0     // 顶点3: 蓝色
                            );
                        }
                    }

                    /**
                     * 分隔线
                     */
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    /**
                     * 批量操作按钮组
                     * 提供随机生成和清除功能
                     */
                    Text {
                        text: "批量操作"
                        font.bold: true
                    }

                    /**
                     * 添加单个随机三角形按钮
                     * 在随机位置生成随机颜色的三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加随机三角形"
                        onClicked: rhiItem.addRandomTriangle()
                    }

                    /**
                     * 批量添加随机三角形按钮
                     * 一次性添加5个随机三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "添加5个随机三角形"
                        onClicked: {
                            for (var i = 0; i < 5; i++) {
                                rhiItem.addRandomTriangle();
                            }
                        }
                    }

                    /**
                     * 清除所有三角形按钮
                     * 移除当前场景中的所有三角形
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "清除所有三角形"
                        onClicked: rhiItem.clearTriangles()
                    }

                    /**
                     * 清除累积内容按钮
                     * 仅在累积模式下可用，清除累积的渲染内容
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "清除累积内容"
                        enabled: rhiItem.accumulationMode  // 仅在累积模式下启用
                        onClicked: rhiItem.clearAccumulation()
                    }

                    /**
                     * 分隔线
                     */
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    /**
                     * 自动模式控制组
                     * 提供自动化操作功能
                     */
                    Text {
                        text: "自动模式"
                        font.bold: true
                    }

                    /**
                     * 自动添加三角形开关
                     * 启用后每秒自动添加一个随机三角形
                     */
                    CheckBox {
                        id: autoAddCheck
                        text: "自动添加三角形"
                        checked: false
                    }

                    /**
                     * 自动添加定时器
                     * 每1秒触发一次，添加随机三角形
                     */
                    Timer {
                        id: autoAddTimer
                        interval: 1000                     // 1秒间隔
                        running: autoAddCheck.checked      // 跟随复选框状态
                        repeat: true                       // 重复执行
                        onTriggered: rhiItem.addRandomTriangle()
                    }

                    /**
                     * 定时清除开关
                     * 启用后每10秒自动清除所有三角形
                     */
                    CheckBox {
                        id: autoClearCheck
                        text: "定时清除 (10秒)"
                        checked: false
                    }

                    /**
                     * 自动清除定时器
                     * 每10秒触发一次，清除所有三角形
                     */
                    Timer {
                        id: autoClearTimer
                        interval: 10000                    // 10秒间隔
                        running: autoClearCheck.checked    // 跟随复选框状态
                        repeat: true                       // 重复执行
                        onTriggered: rhiItem.clearTriangles()
                    }

                    /**
                     * 分隔线
                     */
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    /**
                     * 导出功能组
                     * 提供图像保存功能
                     */
                    Text {
                        text: "导出功能"
                        font.bold: true
                    }

                    /**
                     * 保存当前图像按钮
                     * 将当前渲染结果保存为PNG图像文件
                     */
                    Button {
                        Layout.fillWidth: true
                        text: "保存当前图像"
                        onClicked: {
                            let image = rhiItem.getRenderedImage()
                            if (!image.isNull()) {
                                // 生成带时间戳的文件名
                                let filename = "triangles_" + Date.now() + ".png"
                                if (image.save(filename)) {
                                    console.log("图像已保存:", filename)
                                }
                            }
                        }
                    }

                    /**
                     * 分隔线
                     */
                    Rectangle {
                        Layout.fillWidth: true
                        height: 1
                        color: "#d0d0d0"
                    }

                    /**
                     * 性能监控组
                     * 显示实时性能指标
                     */
                    Text {
                        text: "性能监控"
                        font.bold: true
                    }

                    /**
                     * FPS显示文本
                     * 实时显示帧率信息
                     */
                    Text {
                        id: fpsText
                        text: "FPS: --"
                        color: "#666"

                        // 帧计数和时间记录属性
                        property int frameCount: 0
                        property real lastTime: 0

                        /**
                         * FPS计算定时器
                         * 每100ms更新一次FPS显示
                         */
                        Timer {
                            interval: 100              // 100ms更新间隔
                            running: true              // 自动运行
                            repeat: true               // 重复执行
                            onTriggered: {
                                let currentTime = Date.now()
                                if (parent.lastTime > 0) {
                                    // 计算FPS：1000ms / 时间差 * 10（因为100ms间隔）
                                    let fps = 1000.0 / (currentTime - parent.lastTime) * 10
                                    parent.text = "FPS: " + fps.toFixed(1)
                                }
                                parent.lastTime = currentTime
                            }
                        }
                    }

                    /**
                     * 填充剩余空间
                     * 确保控制面板底部对齐
                     */
                    Item {
                        Layout.fillHeight: true
                    }
                }
            }
        }
    }
}
