// main.cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QIcon>
#include "todoviewmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 设置应用程序信息
    app.setOrganizationName("MyCompany");
    app.setOrganizationDomain("mycompany.com");
    app.setApplicationName("TodoApp");

    // 注册类型
    qmlRegisterType<TodoViewModel>("com.example.todo", 1, 0, "TodoViewModel");
    qmlRegisterUncreatableMetaObject(
        TodoViewModel::staticMetaObject,
        "com.example.todo",
        1, 0,
        "FilterType",
        "Error: only enums"
        );

    QQmlApplicationEngine engine;

    // 使用 Qt 6 推荐的写法 (u""_qs) 和正确的 URI: TodoApp
    const QUrl url(u"qrc:/qt/qml/TodoApp/main.qml"_qs);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty()) {
        qWarning() << "Failed to load QML";
        return -1;
    }

    return app.exec();
}
