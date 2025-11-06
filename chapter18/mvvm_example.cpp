#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "viewmodel.h"
#include "usermodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    qmlRegisterType<ViewModel>("MVVMExample", 1, 0, "ViewModel");
    qmlRegisterType<UserModel>("MVVMExample", 1, 0, "UserModel");
    
    const QUrl url(u"qrc:/qt/qml/MVVMExample/MVVMExample.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}