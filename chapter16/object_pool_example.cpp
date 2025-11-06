#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "objectpool.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    qmlRegisterType<ObjectPool>("ObjectPoolExample", 1, 0, "ObjectPool");
    qmlRegisterType<PooledObject>("ObjectPoolExample", 1, 0, "PooledObject");
    
    const QUrl url(u"qrc:/qt/qml/ObjectPoolExample/ObjectPoolExample.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}