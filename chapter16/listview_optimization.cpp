#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "optimizedmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    qmlRegisterType<OptimizedModel>("ListViewOptimization", 1, 0, "OptimizedModel");
    
    const QUrl url(u"qrc:/qt/qml/ListViewOptimization/ListViewOptimization.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}