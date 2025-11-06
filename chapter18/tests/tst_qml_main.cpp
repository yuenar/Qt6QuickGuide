#include <QGuiApplication>
#include <QtQuickTest>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    return quick_test_main(argc, argv, "QmlTests", QUICK_TEST_SOURCE_DIR);
}