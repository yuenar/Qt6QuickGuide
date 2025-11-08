#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "performanceitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    qmlRegisterType<PerformanceItem>("PerformanceItemExample", 1, 0, "PerformanceItem");
    
    const QUrl url(u"qrc:/qt/qml/PerformanceItemExample/PerformanceItemExample.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}