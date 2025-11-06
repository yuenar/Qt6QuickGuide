#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "backend.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 创建 C++ 后端对象
    Backend backend;

    QQmlApplicationEngine engine;
    
    // 注册 C++ 对象到 QML 上下文
    engine.rootContext()->setContextProperty("cppBackend", &backend);

    const QUrl url(u"qrc:/Chapter12/CppIntegration/CppIntegrationExample.qml"_qs);
    
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}