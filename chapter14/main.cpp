#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
// --- 新增: 包含新的 C++ 类头文件 ---
#include "MusicApiManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    // 设置非原生样式，消除 Slider 警告
    QQuickStyle::setStyle("Fusion");

    // --- 新增: 注册 C++ 类型到 QML ---
    qmlRegisterType<MusicApiManager>("Chapter14.MusicApi", 1, 0, "MusicApiManager");

    QQmlApplicationEngine engine;
    const QUrl url(u"qrc:/qt/qml/MusicPlayer/main.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}
