/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   自定义图标按钮组件
 * 文件名:     IconButton.qml
 * 模块功能:  
 * 			- 提供可复用的图标按钮组件
 * 			- 支持多种图标类型和状态
 * 			- 提供悬停、点击、禁用等交互效果
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      通用图标按钮组件，支持多种图标和交互状态
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

// 自定义图标按钮组件 - 可复用的图标按钮
Item {
    id: iconButton
    
    // 公共属性定义
    property string iconSource: ""      // 图标源标识
    property color color: "#666666"     // 图标颜色
    property real iconSize: 24          // 图标大小
    property bool enabled: true         // 启用状态
    property bool pressed: false        // 按下状态
    property bool hovered: false        // 悬停状态
    
    // 组件尺寸（图标大小加上内边距）
    width: iconSize + 16
    height: iconSize + 16
    
    // 图标显示组件 - 使用文本字符显示图标
    Text {
        id: iconImage
        anchors.centerIn: parent
        text: getIconText()                           // 根据iconSource获取对应字符
        color: iconButton.color
        font.pixelSize: iconButton.iconSize * 0.6     // 字体大小为图标大小的60%
        font.family: "Segoe UI Symbol"                // 使用系统符号字体
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
    
    // 图标文本映射函数 - 将图标源转换为对应的Unicode字符
    function getIconText() {
        var source = iconButton.iconSource
        if (source.includes("play")) return "▶"        // 播放图标
        if (source.includes("pause")) return "⏸"       // 暂停图标
        if (source.includes("next")) return "⏭"        // 下一首图标
        if (source.includes("previous")) return "⏮"    // 上一首图标
        if (source.includes("shuffle")) return "🔀"     // 随机播放图标
        if (source.includes("repeat")) return "🔁"      // 重复播放图标
        if (source.includes("favorite")) return "♥"     // 收藏图标
        if (source.includes("menu")) return "☰"        // 菜单图标
        if (source.includes("more")) return "⋯"        // 更多选项图标
        if (source.includes("back")) return "←"        // 返回图标
        if (source === "") return ""                    // 空图标
        return "●"                                      // 默认圆点图标
    }
    
    // 鼠标交互区域 - 处理点击、悬停等交互
    MouseArea {
        anchors.fill: parent
        enabled: iconButton.enabled
        hoverEnabled: true                    // 启用悬停检测
        
        // 鼠标按下时的处理
        onPressed: {
            iconButton.pressed = true
            iconImage.scale = 0.9             // 缩放效果提供视觉反馈
        }
        
        // 鼠标释放时的处理
        onReleased: {
            iconButton.pressed = false
            iconImage.scale = 1.0             // 恢复原始大小
        }
        
        // 点击事件处理
        onClicked: {
            if (iconButton.enabled) {
                iconButton.clicked()          // 发射点击信号
            }
        }
        
        // 点击取消时的处理
        onCanceled: {
            iconButton.pressed = false
            iconImage.scale = 1.0
        }
        
        // 鼠标进入时的处理
        onEntered: {
            iconButton.hovered = true
        }
        
        // 鼠标离开时的处理
        onExited: {
            iconButton.hovered = false
        }
    }
    
    // 悬停和按下效果背景
    Rectangle {
        anchors.fill: parent
        // 按下时颜色更深，悬停时颜色较浅
        color: pressed ? Qt.rgba(0.5, 0.5, 0.5, 0.15) : 
                Qt.rgba(0.5, 0.5, 0.5, 0.05)
        // 只在启用状态且有交互时显示
        visible: enabled && (pressed || hovered) && iconImage.text !== ""
        radius: width / 2                     // 圆形背景
        
        // 颜色变化动画
        Behavior on color {
            ColorAnimation { duration: 150 }
        }
    }
    
    // 禁用状态遮罩 - 显示禁用效果
    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: enabled ? 0 : 0.3            // 禁用时显示半透明黑色遮罩
        visible: !enabled && iconImage.text !== ""
        radius: width / 2
    }
    
    // 公共信号定义
    signal clicked()                          // 点击信号
    
    // 公共方法 - 程序化点击
    function click() {
        if (enabled) {
            iconButton.clicked()
        }
    }
    
    // 模拟点击方法 - 带视觉效果的程序化点击
    function simulateClick() {
        if (enabled) {
            iconButton.pressed = true
            iconImage.scale = 0.9
            
            // 延迟执行释放效果和点击信号
            Qt.callLater(function() {
                iconButton.pressed = false
                iconImage.scale = 1.0
                iconButton.clicked()
            }, 100)
        }
    }
    
    // 工具提示属性
    property string toolTip: ""               // 提示文本内容
    
    // 工具提示组件 - 悬停时显示说明文字
    ToolTip {
        visible: iconButton.hovered && iconButton.toolTip !== ""
        text: iconButton.toolTip
        delay: 500                            // 悬停500ms后显示提示
    }
}