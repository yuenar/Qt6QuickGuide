#ifndef EXECUTABLEFINDER_H
#define EXECUTABLEFINDER_H

#include <QObject>
#include <QStringList>
#include <QDir>
#include <QCoreApplication>
#include <QtQml/qqmlregistration.h>

class ExecutableFinder : public QObject
{
    Q_OBJECT
    //QML_ELEMENT

public:
    explicit ExecutableFinder(QObject *parent = nullptr);

    Q_INVOKABLE QString findExecutableForChapter(const QString &chapterPath);
    Q_INVOKABLE QStringList getAllExecutables();
    Q_INVOKABLE QStringList getExecutablesForChapter(const QString &chapterPath);
    Q_INVOKABLE bool launchExecutable(const QString &executablePath);
    Q_INVOKABLE QString getExecutableDisplayName(const QString &executablePath);

private:
    QString getBinDirectory();
    QStringList scanForExecutables();
    QString mapChapterToExecutable(const QString &chapterPath);

    QStringList m_executableList;
    QString m_binDirectory;
};

#endif // EXECUTABLEFINDER_H
