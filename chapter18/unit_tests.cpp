#include <QCoreApplication>
#include <QQmlApplicationEngine>
#include <QtTest>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    engine.load(QUrl(QStringLiteral("qrc:/Chapter18/Tests/UnitTests.qml")));

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
