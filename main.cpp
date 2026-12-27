#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "ExecutableFinder.h"
#include "ChapterTreeModel.h"
#include "FileLoader.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 注册类型到QML
    qmlRegisterType<ExecutableFinder>("QtQuickGuide", 1, 0, "ExecutableFinder");
    qmlRegisterType<ChapterTreeModel>("QtQuickGuide", 1, 0, "ChapterTreeModel");
    qmlRegisterType<FileLoader>("QtQuickGuide", 1, 0, "FileLoader");

    // 创建QML应用引擎实例，用于加载和运行QML界面
    QQmlApplicationEngine engine;
    
    // 指定主QML文件的资源路径
    const QUrl url(u"qrc:/qt/qml/QtQuickGuide/main.qml"_qs);
    
    // 连接对象创建失败信号：当引擎无法创建根QML对象时，以错误码-1退出程序
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    
    // 加载主QML文件到引擎中，构建应用界面
    engine.load(url);

    // 启动事件循环，保持应用程序运行直到退出
    return app.exec();
}
