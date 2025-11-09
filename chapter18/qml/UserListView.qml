/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   用户列表视图
 * 文件名:     UserListView.qml
 * 模块功能:  
 *             - 显示用户列表数据
 *             - 提供用户选择和删除功能
 *             - 支持鼠标悬停和双击交互
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      用户列表视图组件，用于MVVM示例中的用户管理
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls

GroupBox {
    title: "用户列表 (" + userModel.count + ")"
    
    // 公共属性和信号
    property var userModel                  // 用户数据模型
    signal userSelected(int index)          // 用户选择信号
    signal userRemoved(int index)           // 用户删除信号
    
    // 滚动视图：支持大量用户数据的滚动显示
    ScrollView {
        anchors.fill: parent
        
        // 用户列表：使用ListView显示用户数据
        ListView {
            id: listView
            model: userModel
            
            // 用户项委托：定义每个用户项的显示样式
            delegate: Rectangle {
                width: listView.width
                height: 80
                color: mouseArea.containsMouse ? "#f0f0f0" : "white"    // 悬停效果
                border.color: "lightgray"
                border.width: 1
                
                // 用户信息布局：左侧信息，右侧操作按钮
                Row {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 15
                    
                    // 用户信息列：显示用户的详细信息
                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 5
                        width: parent.width - 100
                        
                        // 用户姓名：主要信息
                        Text {
                            text: model.name
                            font.pixelSize: 16
                            font.bold: true
                            elide: Text.ElideRight
                            width: parent.width
                        }
                        
                        // 用户邮箱：次要信息
                        Text {
                            text: model.email
                            font.pixelSize: 14
                            color: "gray"
                            elide: Text.ElideRight
                            width: parent.width
                        }
                        
                        // 用户ID：辅助信息
                        Text {
                            text: "ID: " + model.id
                            font.pixelSize: 10
                            color: "lightgray"
                            elide: Text.ElideRight
                            width: parent.width
                        }
                    }
                    
                    // 操作按钮列：用户操作功能
                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 5
                        
                        // 选择按钮：选中当前用户
                        Button {
                            text: "选择"
                            implicitWidth: 60
                            implicitHeight: 25
                            onClicked: userSelected(index)
                        }
                        
                        // 删除按钮：删除当前用户
                        Button {
                            text: "删除"
                            implicitWidth: 60
                            implicitHeight: 25
                            onClicked: userRemoved(index)
                        }
                    }
                }
                
                // 鼠标交互区域：支持悬停和双击
                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true                      // 启用悬停检测
                    onDoubleClicked: userSelected(index)    // 双击选择用户
                }
            }
            
            // 空状态提示：当没有用户数据时显示
            Text {
                anchors.centerIn: parent
                text: "暂无用户数据\n点击'加载用户'按钮开始"
                color: "gray"
                font.pixelSize: 16
                horizontalAlignment: Text.AlignHCenter
                visible: listView.count === 0    // 只有在列表为空时显示
            }
        }
    }
}