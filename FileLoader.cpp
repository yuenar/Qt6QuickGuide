#include "FileLoader.h"
#include <QDebug>

FileLoader::FileLoader(QObject *parent)
    : QObject(parent)
{
}

QString FileLoader::loadFile(const QString &filePath)
{
    qDebug() << "尝试加载文件:" << filePath;
    
    // 尝试从qrc资源加载
    QString qrcPath = ":/" + filePath;
    QString content = readFileContent(qrcPath);
    
    if (!content.isEmpty()) {
        qDebug() << "成功从qrc加载文件:" << qrcPath;
        return content;
    }
    
    // 如果qrc失败，尝试从文件系统加载
    content = readFileContent(filePath);
    if (!content.isEmpty()) {
        qDebug() << "成功从文件系统加载文件:" << filePath;
        return content;
    }
    
    qDebug() << "无法加载文件:" << filePath;
    return QString("无法加载文件: %1").arg(filePath);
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