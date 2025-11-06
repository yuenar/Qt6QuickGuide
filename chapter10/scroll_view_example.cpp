#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    
    QQmlApplicationEngine engine;
    
    // 设置应用程序信息
    app.setApplicationName("QtQuickScrollViewExample");
    app.setApplicationVersion("1.0");
    app.setOrganizationName("QtQuickGuide");
    
    // 加载QML文件
    const QUrl url(u"qrc:/ScrollViewExample.qml"_qs);
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection
    );
    engine.load(url);
    
    return app.exec();
}