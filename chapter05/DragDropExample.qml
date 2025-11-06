/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   拖拽操作示例
 * 文件名:     DragDropExample.qml
 * 模块功能:   演示各种拖拽操作的实现方式
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("拖拽操作示例")
    color: "#f0f0f0"
    
    // 主容器
    Column {
        anchors {
            fill: parent
            margins: 30
        }
        spacing: 30
        
        // 标题
        Text {
            text: "拖拽操作示例"
            
            font {
                pixelSize: 28
                bold: true
            }
            color: "#333"
        }
        
        // 基本拖拽示例
        BasicDragSection {
            width: parent.width
        }
        
        // 限制拖拽范围示例
        ConstrainedDragSection {
            width: parent.width
        }
        
        // 拖拽到目标区域示例
        DropTargetSection {
            width: parent.width
        }
        
        // 回弹拖拽效果示例
        BounceDragSection {
            width: parent.width
        }
    }
    
    // 基本拖拽组件
    component BasicDragSection: Column {
        spacing: 15
        
        Text {
            text: "1. 基本拖拽操作"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Rectangle {
            width: parent.width
            height: 200
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            Rectangle {
                id: basicDragItem
                
                // 尺寸和位置
                width: 80
                height: 80
                x: 50
                y: 60
                
                // 外观
                color: "#2196F3"
                radius: 8
                
                Text {
                    anchors.centerIn: parent
                    text: "拖动我"
                    color: "white"
                    
                    font {
                        bold: true
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    
                    drag {
                        target: parent
                        axis: Drag.XAndYAxis
                    }
                    
                    onPressed: {
                        parent.opacity = 0.7
                        parent.scale = 1.1
                    }
                    
                    onReleased: {
                        parent.opacity = 1.0
                        parent.scale = 1.0
                    }
                }
            }
            
            Text {
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    margins: 10
                }
                text: "可以在整个区域内自由拖拽"
                color: "#666"
                
                font {
                    pixelSize: 12
                }
            }
        }
    }
    
    // 限制拖拽范围组件
    component ConstrainedDragSection: Column {
        spacing: 15
        
        Text {
            text: "2. 限制拖拽范围"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Row {
            spacing: 20
            
            // 水平拖拽容器
            Rectangle {
                width: 300
                height: 100
                color: "#e8f5e9"
                radius: 8
                
                border {
                    color: "#4CAF50"
                    width: 2
                }
                
                Rectangle {
                    id: horizontalDragItem
                    
                    // 尺寸和位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20
                    
                    // 外观
                    color: "#4CAF50"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "←→"
                        color: "white"
                        
                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        
                        drag {
                            target: parent
                            axis: Drag.XAxis
                            minimumX: 0
                            maximumX: parent.parent.width - parent.width
                        }
                    }
                }
                
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅水平拖拽"
                    color: "#2E7D32"
                    
                    font {
                        pixelSize: 10
                    }
                }
            }
            
            // 垂直拖拽容器
            Rectangle {
                width: 100
                height: 200
                color: "#fff3e0"
                radius: 8
                
                border {
                    color: "#FF9800"
                    width: 2
                }
                
                Rectangle {
                    id: verticalDragItem
                    
                    // 尺寸和位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20
                    
                    // 外观
                    color: "#FF9800"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "↕"
                        color: "white"
                        
                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        
                        drag {
                            target: parent
                            axis: Drag.YAxis
                            minimumY: 0
                            maximumY: parent.parent.height - parent.width
                        }
                    }
                }
                
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅垂直\n拖拽"
                    color: "#E65100"
                    horizontalAlignment: Text.AlignHCenter
                    
                    font {
                        pixelSize: 10
                    }
                }
            }
        }
    }
    
    // 拖拽到目标区域组件
    component DropTargetSection: Column {
        spacing: 15
        
        Text {
            text: "3. 拖拽到目标区域"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Row {
            spacing: 30
            
            // 源区域
            Rectangle {
                width: 200
                height: 150
                color: "#f3e5f5"
                radius: 8
                
                border {
                    color: "#9C27B0"
                    width: 2
                }
                
                Text {
                    anchors {
                        top: parent.top
                        horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
                    text: "源区域"
                    color: "#7B1FA2"
                    
                    font {
                        bold: true
                    }
                }
                
                Grid {
                    anchors.centerIn: parent
                    columns: 3
                    spacing: 10
                    
                    Repeater {
                        model: 6
                        
                        Rectangle {
                            required property int index
                            
                            width: 40
                            height: 40
                            color: "#9C27B0"
                            radius: 5
                            
                            Text {
                                anchors.centerIn: parent
                                text: parent.index + 1
                                color: "white"
                                
                                font {
                                    bold: true
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                drag.target: parent
                                
                                onPressed: {
                                    parent.z = 100
                                    parent.opacity = 0.8
                                }
                                
                                onReleased: {
                                    parent.z = 0
                                    parent.opacity = 1.0
                                    
                                    // 检查是否在目标区域内
                                    checkDropTarget()
                                }
                                
                                function checkDropTarget() {
                                    var targetArea = dropTarget
                                    var itemPos = parent.mapToItem(targetArea, 0, 0)
                                    
                                    if (itemPos.x >= 0 && itemPos.y >= 0 &&
                                        itemPos.x <= targetArea.width - parent.width &&
                                        itemPos.y <= targetArea.height - parent.height) {
                                        
                                        // 移动到目标区域
                                        parent.parent = targetArea
                                        parent.x = itemPos.x
                                        parent.y = itemPos.y
                                        
                                        console.log("项目", parent.index + 1, "已放置到目标区域")
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            // 目标区域
            Rectangle {
                id: dropTarget
                
                width: 200
                height: 150
                color: "#e1f5fe"
                radius: 8
                
                border {
                    color: "#03A9F4"
                    width: 2
                }
                
                Text {
                    anchors {
                        top: parent.top
                        horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
                    text: "目标区域"
                    color: "#0277BD"
                    
                    font {
                        bold: true
                    }
                }
                
                Text {
                    anchors.centerIn: parent
                    text: "将项目拖拽到这里"
                    color: "#0288D1"
                    visible: children.length <= 1
                    
                    font {
                        pixelSize: 14
                    }
                }
            }
        }
    }
    
    // 回弹拖拽组件
    component BounceDragSection: Column {
        spacing: 15
        
        Text {
            text: "4. 回弹拖拽效果"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Rectangle {
            width: parent.width
            height: 150
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            Repeater {
                model: 3
                
                Rectangle {
                    required property int index
                    
                    // 尺寸和位置
                    width: 80
                    height: 80
                    x: 100 + index * 120
                    y: 35
                    
                    // 外观
                    color: Qt.hsla(index * 0.3, 0.7, 0.6, 1.0)
                    radius: 40
                    
                    // 原始位置记录
                    readonly property real originalX: x
                    readonly property real originalY: y
                    
                    Text {
                        anchors.centerIn: parent
                        text: "弹性\n" + (parent.index + 1)
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        
                        font {
                            bold: true
                        }
                    }
                    
                    // 回弹动画
                    Behavior on x {
                        NumberAnimation { 
                            duration: 500
                            easing.type: Easing.OutBack
                        }
                    }
                    
                    Behavior on y {
                        NumberAnimation { 
                            duration: 500
                            easing.type: Easing.OutBack
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent
                        
                        onPressed: {
                            parent.scale = 1.2
                        }
                        
                        onReleased: {
                            parent.scale = 1.0
                            parent.x = parent.originalX
                            parent.y = parent.originalY
                        }
                    }
                }
            }
            
            Text {
                anchors {
                    bottom: parent.bottom
                    horizontalCenter: parent.horizontalCenter
                    bottomMargin: 10
                }
                text: "拖拽后会自动回到原位置"
                color: "#666"
                
                font {
                    pixelSize: 12
                }
            }
        }
    }
}/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   拖拽操作示例
 * 文件名:     DragDropExample.qml
 * 模块功能:   演示各种拖拽操作的实现方式
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("拖拽操作示例")
    color: "#f0f0f0"
    
    // 主容器
    Column {
        anchors {
            fill: parent
            margins: 30
        }
        spacing: 30
        
        // 标题
        Text {
            text: "拖拽操作示例"
            
            font {
                pixelSize: 28
                bold: true
            }
            color: "#333"
        }
        
        // 基本拖拽示例
        BasicDragSection {
            width: parent.width
        }
        
        // 限制拖拽范围示例
        ConstrainedDragSection {
            width: parent.width
        }
        
        // 拖拽到目标区域示例
        DropTargetSection {
            width: parent.width
        }
        
        // 回弹拖拽效果示例
        BounceDragSection {
            width: parent.width
        }
    }
    
    // 基本拖拽组件
    component BasicDragSection: Column {
        spacing: 15
        
        Text {
            text: "1. 基本拖拽操作"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Rectangle {
            width: parent.width
            height: 200
            color: "white"
            radius: 8
            
            border {
                color: "#e0e0e0"
                width: 1
            }
            
            Rectangle {
                id: basicDragItem
                
                // 尺寸和位置
                width: 80
                height: 80
                x: 50
                y: 60
                
                // 外观
                color: "#2196F3"
                radius: 8
                
                Text {
                    anchors.centerIn: parent
                    text: "拖动我"
                    color: "white"
                    
                    font {
                        bold: true
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    
                    drag {
                        target: parent
                        axis: Drag.XAndYAxis
                    }
                    
                    onPressed: {
                        parent.opacity = 0.7
                        parent.scale = 1.1
                    }
                    
                    onReleased: {
                        parent.opacity = 1.0
                        parent.scale = 1.0
                    }
                }
            }
            
            Text {
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    margins: 10
                }
                text: "可以在整个区域内自由拖拽"
                color: "#666"
                
                font {
                    pixelSize: 12
                }
            }
        }
    }
    
    // 限制拖拽范围组件
    component ConstrainedDragSection: Column {
        spacing: 15
        
        Text {
            text: "2. 限制拖拽范围"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Row {
            spacing: 20
            
            // 水平拖拽容器
            Rectangle {
                width: 300
                height: 100
                color: "#e8f5e9"
                radius: 8
                
                border {
                    color: "#4CAF50"
                    width: 2
                }
                
                Rectangle {
                    id: horizontalDragItem
                    
                    // 尺寸和位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20
                    
                    // 外观
                    color: "#4CAF50"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "←→"
                        color: "white"
                        
                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        
                        drag {
                            target: parent
                            axis: Drag.XAxis
                            minimumX: 0
                            maximumX: parent.parent.width - parent.width
                        }
                    }
                }
                
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅水平拖拽"
                    color: "#2E7D32"
                    
                    font {
                        pixelSize: 10
                    }
                }
            }
            
            // 垂直拖拽容器
            Rectangle {
                width: 100
                height: 200
                color: "#fff3e0"
                radius: 8
                
                border {
                    color: "#FF9800"
                    width: 2
                }
                
                Rectangle {
                    id: verticalDragItem
                    
                    // 尺寸和位置
                    width: 60
                    height: 60
                    x: 20
                    y: 20
                    
                    // 外观
                    color: "#FF9800"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "↕"
                        color: "white"
                        
                        font {
                            bold: true
                            pixelSize: 16
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        
                        drag {
                            target: parent
                            axis: Drag.YAxis
                            minimumY: 0
                            maximumY: parent.parent.height - parent.width
                        }
                    }
                }
                
                Text {
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                        bottomMargin: 5
                    }
                    text: "仅垂直\n拖拽"
                    color: "#E65100"
                    horizontalAlignment: Text.AlignHCenter
                    
                    font {
                        pixelSize: 10
                    }
                }
            }
        }
    }
    
    // 拖拽到目标区域组件
    component DropTargetSection: Column {
        spacing: 15
        
        Text {
            text: "3. 拖拽到目标区域"
            
            font {
                pixelSize: 18
                bold: true
            }
            color: "#2196F3"
        }
        
        Row {
            spacing: 30
            
            // 源区域
            Rectangle {
                width: 200
                height: 150
                color: "#f3e5f5"
                radius: 8
                
                border {
                    color: "#9C27B0"
                    width: 2
                }
                
                Text {
                    anchors {
                        top: parent.top
                        horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
                    text: "源区域"
                    color: "#7B1FA2"
                    
                    font {
                        bold: true
                    }
                }
                
                Grid {
                    anchors.centerIn: parent
                    columns: 3
                    spacing: 10
                    
                    Repeater {
                        model: 6
                        
                        Rectangle {
                            required property int index
                            
                            width: 40
                            height: 40
                            color: "#9C27B0"
                            radius: 5
                            
                            Text {
                                anchors.centerIn: parent
                                text: parent.index + 1
                                color: "white"
                                
                                font {
                                    bold: true
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                drag.target: parent
                                
                                onPressed: {
                                    parent.z = 100
                                    parent.opacity = 0.8
                                }
                                
                                onReleased: {
                                    parent.z = 0
                                    parent.opacity = 1.0
                                
                                    // 检查是否在目标区域内
                                    checkDropTarget()
                                }
                                
                                function checkDropTarget() {
                             var targetArea = dropTarget
                                    var itemPos = parent.mapToItem(targetArea, 0, 0)
                                    
                                    if (itemPos.x >= 0 && itemPos.y >= 0 &&                                   itemPos.x <= targetArea.width - parent.width &&
                                        itemPos.y <= targetArea.height - parent.height) {
                                        
                            // 移动到目标区域
                                        parent.parent = targetArea
                                        parent.x = itemPos.x
                                        parent.y = itemPos.y
                                                                       console.log("项目", parent.index + 1, "已放置到目标区域")
                                    }
                             }
                            }
                        }
                    }
         }
            }
            
            // 目标区域
            Rectangle {
                id: dropTarget
                
                width: 200
                height: 150
                color: "#e1f5fe"
           radius: 8
                
                border {
                    color: "#03A9F4"
                    width: 2
          }
                
                Text {
                    anchors {
                        top: parent.top
             horizontalCenter: parent.horizontalCenter
                        topMargin: 10
                    }
        text: "目标区域"
                    color: "#0277BD"
                    
                    font {
                   bold: true
                    }
                }
                
                Text {
                    anchors.centerIn: parent
                    text: "将项目拖拽到这里"
                    color: "#0288D1"
                    visibleren.length <= 1
                    
                    font {
                        pixelSize: 14
                    }
                }
            }
        }
    }
  // 回弹拖拽组件
    component BounceDragSection: Column {
      spacing: 15
        
        Text {
            text: "4. 回弹拖拽效果"
            
            font {
                pixelS              bold: true
            }
            colorF3"
        }
        
        Rectangle {
            width: paidth
            height: 150
            color: "white"
            radius: 8
            
       border {
                color: "#e0e0e0"
                width: 1
            }
            
            er {
                model: 3
                
                Rectangle {
                    required property int index
                    
                    // 尺寸和位置
                    width: 80
                    height: 80
                    x: 100 + index * 120
                    y: 35
                    
                    // 外观
                    color: Qt.hs* 0.3, 0.7, 0.6, 1.0)
                    radius: 40
                    
                    // 原始位置记录
                    readonly property real originalX: x
                    readonly property real originalY: y
                    
                    Text {
              anchors.centerIn: parent
                        text: "弹性\n" + (parent.index + 1)
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        
                        fo                      bold: true
                        }
                    }
                    
                    // 回弹动画
                    Behavior on x {
                        NumberAnimation { 
                            duration: 500
                  easing.type: Easing.OutBack
                        }
                    }
                    
                    Behavior on y {
                        NumberAnimation { 
                            duration: 500/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   拖拽操作示例
 * 文件名:     DragDropExample.qml
 * 模块功能:   演示各种拖拽操作的实现方式
 * 创建者:     zhangyu
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 900
    height: 700
    visible: true
    title: qsTr("拖拽操作示例")
    color: "#f0f0f0"
    
    // 主容器
    Column {
        anchors {
            fill: parent
            margins: 30
        }
        spacing: 30
        
        // 标题
        Text {
            text: "拖拽操作示例"
            
            font {
                pixelSize: 28
                bold: true
            }
            color: "#333"
        }
        
        // 基本拖拽示例
        BasicDragSection {
            width: parent.width
        }
        
        // 限制拖拽范围示例
        ConstrainedDragSection {
            width: parent.width
        }
        
        // 拖拽到目标区域示例
        DropTargetSection {
            width: parent.width
        }
        
        // 回弹拖拽
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "4. 回弹拖拽效果"
                font.pixelSize: 18
                font.bold: true
                color: "#2196F3"
            }
            
            Rectangle {
                width: parent.width
                height: 150
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                Repeater {
                    model: 3
                    
                    Rectangle {
                        width: 80
                        height: 80
                        color: Qt.hsla(index * 0.3, 0.7, 0.6, 1.0)
                        radius: 40
                        x: 100 + index * 120
                        y: 35
                        
                        property real originalX: x
                        property real originalY: y
                        
                        Text {
                            text: "弹性\n" + (index + 1)
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                        }
                        
                        Behavior on x {
                            NumberAnimation { 
                                duration: 500
                                easing.type: Easing.OutBack
                            }
                        }
                        
                        Behavior on y {
                            NumberAnimation { 
                                duration: 500
                                easing.type: Easing.OutBack
                            }
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            drag.target: parent
                            
                            onPressed: {
                                parent.scale = 1.2
                            }
                            
                            onReleased: {
                                parent.scale = 1.0
                                parent.x = parent.originalX
                                parent.y = parent.originalY
                            }
                        }
                    }
                }
                
                Text {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 10
                    text: "拖拽后会自动回到原位置"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}