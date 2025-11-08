#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "ExecutableFinder.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 注册ExecutableFinder类型到QML
    qmlRegisterType<ExecutableFinder>("QtQuickGuide", 1, 0, "ExecutableFinder");

    QQmlApplicationEngine engine;
    const QUrl url(u"qrc:/qt/qml/QtQuickGuide/main.qml"_qs);
    
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}
