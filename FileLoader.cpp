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

// 读取指定路径的文件内容，以UTF-8编码返回QString
QString FileLoader::readFileContent(const QString &path)
{
    QFile file(path); // 创建QFile对象并关联文件路径
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) { // 尝试以只读文本模式打开文件
        qDebug() << "无法打开文件:" << path << "错误:" << file.errorString(); // 输出调试信息及错误原因
        return QString(); // 打开失败返回空字符串
    }
    
    QTextStream in(&file); // 创建文本流对象用于读取内容
    in.setEncoding(QStringConverter::Utf8); // 设置字符编码为UTF-8
    QString content = in.readAll(); // 一次性读取文件全部内容
    file.close(); // 关闭文件释放资源
    
    return content; // 返回读取到的文件内容
}