#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "viewmodel.h"
#include "usermodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    
    qmlRegisterType<ViewModel>("Chapter18.MVVM", 1, 0, "ViewModel");
    qmlRegisterType<UserModel>("Chapter18.MVVM", 1, 0, "UserModel");
    
    const QUrl url(QStringLiteral("qrc:/qt/qml/Chapter18/MVVM/MVVMExample.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}