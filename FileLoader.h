#ifndef FILELOADER_H
#define FILELOADER_H

#include <QObject>
#include <QString>
#include <QFile>
#include <QTextStream>
#include <QQmlEngine>

class FileLoader : public QObject
{
    Q_OBJECT
   // QML_ELEMENT

public:
    explicit FileLoader(QObject *parent = nullptr);

public slots:
    QString loadFile(const QString &filePath);

private:
    QString readFileContent(const QString &path);
};

#endif // FILELOADER_H