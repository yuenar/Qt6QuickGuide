#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "fastrectitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    
    // 注册自定义类型
    qmlRegisterType<FastRectItem>("SceneGraphExample", 1, 0, "FastRect");
    
    const QUrl url(u"qrc:/qt/qml/SceneGraphExample/SceneGraphExample.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}