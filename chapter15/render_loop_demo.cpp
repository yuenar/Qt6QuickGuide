#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "customrenderitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    qmlRegisterType<CustomRenderItem>("Chapter15.RenderLoop", 1, 0, "CustomRenderItem");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter15/RenderLoop/RenderLoopDemo.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}