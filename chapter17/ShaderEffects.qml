import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    visible: true
    title: "第17章：ShaderEffect演示"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "自定义着色器效果演示"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        TabBar {
            id: tabBar
            Layout.fillWidth: true

            TabButton {
                text: "波浪效果"
            }
            TabButton {
                text: "发光效果"
            }
            TabButton {
                text: "噪声效果"
            }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: tabBar.currentIndex

            // 波浪效果
            WaveEffect {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }

            // 发光效果
            GlowEffect {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }

            // 噪声效果
            NoiseEffect {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }

        Text {
            text: "着色器技术：\n" + "• 使用GLSL编写自定义片段着色器\n" + "• 实现复杂的视觉效果\n"
                  + "• GPU加速，性能优异\n" + "• 支持实时参数调整"
            font.pixelSize: 14
            color: "gray"
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
