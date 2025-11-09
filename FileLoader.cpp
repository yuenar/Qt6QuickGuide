#include "FileLoader.h"
#include <QDebug>
#include <QCoreApplication>

FileLoader::FileLoader(QObject *parent)
    : QObject(parent)
{
}

QString FileLoader::loadFile(const QString &filePath)
{
    qDebug() << "尝试加载文件:" << filePath;
    
    // 根据main.qrc中的配置，资源路径应该是 :/chapter03/README.md
    QString qrcPath = ":/" + filePath;
    QString content = readFileContent(qrcPath);
    
    if (!content.isEmpty()) {
        qDebug() << "成功从qrc加载文件:" << qrcPath;
        return content;
    }
    
    // 尝试绝对路径形式
    QString absolutePath = QCoreApplication::applicationDirPath() + "/../" + filePath;
    content = readFileContent(absolutePath);
    if (!content.isEmpty()) {
        qDebug() << "成功从绝对路径加载文件:" << absolutePath;
        return content;
    }
    
    // 尝试相对路径
    content = readFileContent(filePath);
    if (!content.isEmpty()) {
        qDebug() << "成功从相对路径加载文件:" << filePath;
        return content;
    }
    
    qDebug() << "无法加载文件:" << filePath;
    return QString("无法加载文件: %1\n\n请确保文件已正确添加到qrc资源中。\n尝试的路径:\n- %2\n- %3\n- %4").arg(filePath, qrcPath, absolutePath, filePath);
}

QString FileLoader::readFileContent(const QString &path)
{
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        qDebug() << "无法打开文件:" << path << "错误:" << file.errorString();
        return QString();
    }
    
    QTextStream in(&file);
    in.setEncoding(QStringConverter::Utf8);
    QString content = in.readAll();
    file.close();
    
    return content;
}