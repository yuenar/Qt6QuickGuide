#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "optimizedmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    qmlRegisterType<OptimizedModel>("Chapter16.ListView", 1, 0, "OptimizedModel");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter16/ListView/ListViewOptimization.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}