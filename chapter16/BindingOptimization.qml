import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 1000
    height: 700
    visible: true
    title: "第16章：属性绑定优化"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "属性绑定优化对比"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 40

            // 未优化的组件
            GroupBox {
                title: "未优化的绑定"
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                UnoptimizedComponent {
                    anchors.fill: parent
                    anchors.margins: 10
                }
            }

            // 优化后的组件
            GroupBox {
                title: "优化后的绑定"
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                OptimizedComponent {
                    anchors.fill: parent
                    anchors.margins: 10
                }
            }
        }

        Text {
            text: "优化技巧：\n" +
                  "• 避免复杂的属性绑定表达式\n" +
                  "• 使用Binding对象进行条件绑定\n" +
                  "• 缓存计算结果避免重复计算\n" +
                  "• 使用函数而非绑定处理复杂逻辑"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}