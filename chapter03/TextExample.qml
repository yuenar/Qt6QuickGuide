/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   Text 文本示例
 * 文件名:     TextExample.qml
 * 模块功能:  
 *             - 展示Text基本用法
 *             - 演示字体属性、对齐方式
 *             - 展示文本换行、省略、富文本等功能
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-06
 * 版本号:     V1.0.0
 * 说明:      Text组件的各种显示示例
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-06
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Window

Window {
    id: rootWindow
    
    // 窗口属性
    width: 800
    height: 700
    visible: true
    title: qsTr("Text 文本示例")
    color: "white"
    
    Flickable {
        id: mainFlickable
        
        // 布局属性
        anchors.fill: parent
        contentHeight: mainColumn.height + 60
        
        Column {
            id: mainColumn
            
            // 布局属性
            anchors {
                left: parent.left
                right: parent.right
                margins: 30
            }
            spacing: 25
            
            Text {
                id: titleText
                text: "Text 文本显示示例"
                
                // 字体属性
                font {
                    pixelSize: 28
                    bold: true
                }
                color: "#333"
            }
            
            // 基本文本
            Rectangle {
                id: basicTextContainer
                
                // 尺寸属性
                width: parent.width
                height: 60
                
                // 外观属性
                color: "#f8f9fa"
                radius: 8
                
                Text {
                    id: basicText
                    text: "这是一段基本文本"
                    
                    // 布局属性
                    anchors.centerIn: parent
                    
                    // 字体属性
                    font.pixelSize: 16
                }
            }
            
            // 字体属性
            Rectangle {
                id: fontPropertiesContainer
                
                // 尺寸属性
                width: parent.width
                height: 80
                
                // 外观属性
                color: "#e3f2fd"
                radius: 8
                
                Column {
                    id: fontPropertiesColumn
                    
                    // 布局属性
                    anchors.centerIn: parent
                    spacing: 5
                    
                    Text {
                        id: customFontText
                        text: "自定义字体样式"
                        
                        // 布局属性
                        anchors.horizontalCenter: parent.horizontalCenter
                        
                        // 字体属性
                        font {
                            family: "Arial"
                            pixelSize: 20
                            bold: true
                            italic: true
                        }
                        color: "#2196F3"
                    }
                    
                    Text {
                        id: fontDescriptionText
                        text: "font.family: Arial, font.bold: true, font.italic: true"
                        
                        // 布局属性
                        anchors.horizontalCenter: parent.horizontalCenter
                        
                        // 字体属性
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
            }
            
            // 文本对齐
            Rectangle {
                id: textAlignmentContainer
                
                // 尺寸属性
                width: parent.width
                height: 100
                
                // 外观属性
                color: "#e8f5e9"
                radius: 8
                
                Column {
                    id: textAlignmentColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 10
                    
                    Text {
                        id: alignmentTitle
                        text: "文本对齐示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#4CAF50"
                    }
                    
                    Text {
                        id: leftAlignText
                        text: "左对齐文本 (默认)"
                        
                        // 尺寸属性
                        width: parent.width
                        
                        // 对齐属性
                        horizontalAlignment: Text.AlignLeft
                        
                        // 字体属性
                        font.pixelSize: 14
                    }
                    
                    Text {
                        id: centerAlignText
                        text: "居中对齐文本"
                        
                        // 尺寸属性
                        width: parent.width
                        
                        // 对齐属性
                        horizontalAlignment: Text.AlignHCenter
                        
                        // 字体属性
                        font.pixelSize: 14
                        color: "#4CAF50"
                    }
                    
                    Text {
                        id: rightAlignText
                        text: "右对齐文本"
                        
                        // 尺寸属性
                        width: parent.width
                        
                        // 对齐属性
                        horizontalAlignment: Text.AlignRight
                        
                        // 字体属性
                        font.pixelSize: 14
                    }
                }
            }
            
            // 文本换行
            Rectangle {
                id: textWrapContainer
                
                // 尺寸属性
                width: parent.width
                height: 120
                
                // 外观属性
                color: "#fff3e0"
                radius: 8
                
                Column {
                    id: textWrapColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 10
                    
                    Text {
                        id: wrapTitle
                        text: "文本换行示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#FF9800"
                    }
                    
                    Text {
                        id: wrappedText
                        text: "这是一段很长的文本，需要自动换行。当文本超过指定宽度时，会自动在合适的位置换行显示。wrapMode 属性控制换行行为。"
                        
                        // 尺寸属性
                        width: parent.width - 30
                        
                        // 换行属性
                        wrapMode: Text.WordWrap
                        
                        // 字体属性
                        font.pixelSize: 14
                        lineHeight: 1.3
                    }
                }
            }
            
            // 文本省略
            Rectangle {
                id: textElideContainer
                
                // 尺寸属性
                width: parent.width
                height: 80
                
                // 外观属性
                color: "#fce4ec"
                radius: 8
                
                Column {
                    id: textElideColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 10
                    
                    Text {
                        id: elideTitle
                        text: "文本省略示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#E91E63"
                    }
                    
                    Text {
                        id: elidedText
                        text: "这是一段会被省略的很长文本内容，超出部分会显示省略号"
                        
                        // 尺寸属性
                        width: 300
                        
                        // 省略属性
                        elide: Text.ElideRight  // 右侧省略
                        
                        // 字体属性
                        font.pixelSize: 14
                    }
                }
            }
            
            // 富文本（HTML）
            Rectangle {
                id: richTextContainer
                
                // 尺寸属性
                width: parent.width
                height: 100
                
                // 外观属性
                color: "#f3e5f5"
                radius: 8
                
                Column {
                    id: richTextColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 10
                    
                    Text {
                        id: richTextTitle
                        text: "富文本示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#9C27B0"
                    }
                    
                    Text {
                        id: richText
                        text: "<b>粗体</b> <i>斜体</i> <u>下划线</u> " +
                              "<font color='red'>红色文本</font> " +
                              "<font size='5'>大字体</font>"
                        
                        // 文本格式属性
                        textFormat: Text.RichText
                        
                        // 字体属性
                        font.pixelSize: 14
                    }
                }
            }
            
            // 文本阴影和样式
            Rectangle {
                id: textStyleContainer
                
                // 尺寸属性
                width: parent.width
                height: 100
                
                // 外观属性
                color: "#e1f5fe"
                radius: 8
                
                Column {
                    id: textStyleColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 15
                    
                    Text {
                        id: styleTitle
                        text: "文本样式示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#00BCD4"
                    }
                    
                    Row {
                        id: styleExamplesRow
                        spacing: 30
                        
                        Text {
                            id: raisedText
                            text: "凸起效果"
                            
                            // 字体属性
                            font {
                                pixelSize: 18
                                bold: true
                            }
                            
                            // 样式属性
                            color: "#673AB7"
                            style: Text.Raised
                            styleColor: "#E1BEE7"
                        }
                        
                        Text {
                            id: sunkenText
                            text: "凹陷效果"
                            
                            // 字体属性
                            font {
                                pixelSize: 18
                                bold: true
                            }
                            
                            // 样式属性
                            color: "#795548"
                            style: Text.Sunken
                            styleColor: "#D7CCC8"
                        }
                        
                        Text {
                            id: outlineText
                            text: "轮廓效果"
                            
                            // 字体属性
                            font {
                                pixelSize: 18
                                bold: true
                            }
                            
                            // 样式属性
                            color: "#FF5722"
                            style: Text.Outline
                            styleColor: "#FFCCBC"
                        }
                    }
                }
            }
            
            // 文本链接
            Rectangle {
                id: textLinkContainer
                
                // 尺寸属性
                width: parent.width
                height: 80
                
                // 外观属性
                color: "#e8eaf6"
                radius: 8
                
                Column {
                    id: textLinkColumn
                    
                    // 布局属性
                    anchors {
                        fill: parent
                        margins: 15
                    }
                    spacing: 10
                    
                    Text {
                        id: linkTitle
                        text: "文本链接示例"
                        
                        // 字体属性
                        font {
                            pixelSize: 16
                            bold: true
                        }
                        color: "#3F51B5"
                    }
                    
                    Text {
                        id: linkText
                        text: "访问 <a href='https://www.qt.io'>Qt 官网</a> 了解更多信息"
                        
                        // 文本格式属性
                        textFormat: Text.RichText
                        
                        // 字体属性
                        font.pixelSize: 14
                        
                        onLinkActivated: function(link) {
                            console.log("点击了链接: " + link)
                            // Qt.openUrlExternally(link)
                        }
                        
                        // 悬停时改变鼠标样式
                        MouseArea {
                            id: linkMouseArea
                            anchors.fill: parent
                            cursorShape: parent.hoveredLink ? Qt.PointingHandCursor : Qt.ArrowCursor
                            acceptedButtons: Qt.NoButton
                        }
                    }
                }
            }
        }
    }
}