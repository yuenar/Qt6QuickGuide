#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "performanceitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    qmlRegisterType<PerformanceItem>("Chapter15.Performance", 1, 0, "PerformanceItem");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter15/Performance/PerformanceItemExample.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}