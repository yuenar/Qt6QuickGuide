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

    QQmlApplicationEngine engine;
    const QUrl url(u"qrc:/qt/qml/QtQuickGuide/main.qml"_qs);
    
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}
