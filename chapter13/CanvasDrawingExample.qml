import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: rootWindow

    height: 900
    width: 900
    visible: true
    title: qsTr("Canvas 画布绘制示例")

    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0

        BasicDrawingPage {}
        ShapesDrawingPage {}
        EffectsDrawingPage {}
    }

    PageIndicator {
        id: indicator
        count: swipeView.count
        currentIndex: swipeView.currentIndex
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 10
    }
}
