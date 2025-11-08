#include <QtQuickTest>
#include <QQmlEngine>
#include <QtQml>
#include "../viewmodel.h"
#include "../usermodel.h"
#include "../include/asyncservice.h"

class Setup : public QObject
{
    Q_OBJECT

public slots:
    void qmlEngineAvailable(QQmlEngine *engine)
    {
        // 注册QML类型供测试使用
        qmlRegisterType<ViewModel>("Chapter18.MVVM", 1, 0, "ViewModel");
        qmlRegisterType<UserModel>("Chapter18.MVVM", 1, 0, "UserModel");
        qmlRegisterType<AsyncService>("Chapter18.MVVM", 1, 0, "AsyncService");
    }
};

QUICK_TEST_MAIN_WITH_SETUP(QmlTests, Setup)

#include "tst_qml_main.moc"
