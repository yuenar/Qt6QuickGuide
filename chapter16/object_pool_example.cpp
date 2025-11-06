#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "objectpool.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    qmlRegisterType<ObjectPool>("Chapter16.ObjectPool", 1, 0, "ObjectPool");
    qmlRegisterType<PooledObject>("Chapter16.ObjectPool", 1, 0, "PooledObject");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter16/ObjectPool/ObjectPoolExample.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}