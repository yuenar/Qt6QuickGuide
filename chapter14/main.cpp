#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QIcon>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    
    // 设置应用程序信息
    app.setApplicationName("QtQuickMusicPlayer");
    app.setApplicationVersion("1.0");
    app.setOrganizationName("QtQuickGuide");
    
    // 设置应用图标
    app.setWindowIcon(QIcon(":/app_icon.png"));
    
    QQmlApplicationEngine engine;
    
    // 加载主QML文件
    const QUrl url(u"qrc:/main.qml"_qs);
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