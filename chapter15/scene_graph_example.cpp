#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "fastrectitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    // 注册自定义类型
    qmlRegisterType<FastRectItem>("Chapter15.SceneGraph", 1, 0, "FastRect");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter15/SceneGraph/SceneGraphExample.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}