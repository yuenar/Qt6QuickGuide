#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "performancemonitor.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    qmlRegisterType<PerformanceMonitor>("PerformanceProfiler", 1, 0, "PerformanceMonitor");
    
    const QUrl url(u"qrc:/qt/qml/PerformanceProfiler/PerformanceProfiler.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}