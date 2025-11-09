/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   TableView表格视图示例主程序
 * 文件名:     tableview_example.cpp
 * 模块功能:   
 *           - 初始化Qt应用程序
 *           - 设置QML引擎和窗口
 *           - 加载TableView示例界面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      TableView表格视图示例，展示带翻页功能的表格数据显示
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QIcon>
#include <QtQml>
#include "ProjectTableModel.h"

/**
 * @brief 主函数 - TableView表格视图示例程序入口
 * @param argc 命令行参数个数
 * @param argv 命令行参数数组
 * @return 程序退出码
 */
int main(int argc, char *argv[])
{
    // 创建Qt应用程序实例
    QGuiApplication app(argc, argv);
    
    // 设置应用程序基本信息
    app.setApplicationName("TableView Example");
    app.setApplicationVersion("1.0.0");
    app.setOrganizationName("OwenZhang");
    
    // 创建QML应用程序引擎
    QQmlApplicationEngine engine;
    
    // 注册自定义类型到QML
    qmlRegisterType<ProjectTableModel>("ProjectModel", 1, 0, "ProjectTableModel");
    
    // 设置QML文件搜索路径
    engine.addImportPath("qrc:/");
    
    // 加载主QML文件
    const QUrl url(u"qrc:/qt/qml/TableViewExample/TableViewExample.qml"_qs);
    
    
    // 连接对象创建失败信号，用于错误处理
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        // 如果对象创建失败，退出应用程序
        if (!obj && url == objUrl) {
            QCoreApplication::exit(-1);
        }
    }, Qt::QueuedConnection);
    
    // 加载QML文件
    engine.load(url);
    
    // 启动应用程序事件循环
    return app.exec();
}