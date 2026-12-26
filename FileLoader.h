#ifndef FILELOADER_H
#define FILELOADER_H

#include <QObject>
#include <QString>
#include <QFile>
#include <QTextStream>
#include <QQmlEngine>

// FileLoader 类：继承自 QObject，用于加载文件内容
class FileLoader : public QObject
{
    Q_OBJECT

public:
    // 构造函数：创建 FileLoader 对象，可指定父对象
    explicit FileLoader(QObject *parent = nullptr);

public slots:
    // loadFile 槽函数：根据传入的文件路径加载并返回文件内容
    QString loadFile(const QString &filePath);

private:
    // readFileContent 私有方法：读取指定路径文件的实际内容
    QString readFileContent(const QString &path);
};

#endif // FILELOADER_H