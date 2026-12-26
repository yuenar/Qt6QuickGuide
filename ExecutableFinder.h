#ifndef EXECUTABLEFINDER_H
#define EXECUTABLEFINDER_H

#include <QObject>
#include <QStringList>
#include <QDir>
#include <QCoreApplication>
#include <QtQml/qqmlregistration.h>

/**
 * @brief ExecutableFinder 类 —— 用于查找、扫描并启动可执行文件。
 *
 * 该类封装了根据章节路径定位对应可执行文件的逻辑，支持：
 *   - 获取二进制目录
 *   - 扫描所有可用可执行文件
 *   - 将章节映射到对应的可执行文件
 *   - 启动指定的可执行文件并返回其显示名称
 */

// 移除 QML_ELEMENT 注册（如需在 QML 中暴露，请使用其他方式）

class ExecutableFinder : public QObject
{
    Q_OBJECT
public:
    /**
     * @brief 构造函数。
     * @param parent 可选的父对象指针，默认为 nullptr。
     */
    explicit ExecutableFinder(QObject *parent = nullptr);

    /**
     * @brief 根据章节路径查找对应的可执行文件。
     * @param chapterPath 章节所在的路径。
     * @return 对应可执行文件的完整路径；若未找到则返回空字符串。
     */
    Q_INVOKABLE QString findExecutableForChapter(const QString &chapterPath);

    /**
     * @brief 获取所有可用的可执行文件列表。
     * @return 包含所有可执行文件路径的 QStringList。
     */
    Q_INVOKABLE QStringList getAllExecutables();

    /**
     * @brief 获取指定章节对应的可执行文件列表。
     * @param chapterPath 章节路径。
     * @return 与该章节关联的可执行文件路径列表；若未找到则返回空列表。
     */
    Q_INVOKABLE QStringList getExecutablesForChapter(const QString &chapterPath);

    /**
     * @brief 启动指定的可执行文件。
     * @param executablePath 要启动的可执行文件的完整路径。
     * @return 如果成功启动则返回 true，否则返回 false。
     */
    Q_INVOKABLE bool launchExecutable(const QString &executablePath);

    /**
     * @brief 获取指定可执行文件的显示名称（例如去掉扩展名后的友好名称）。
     * @param executablePath 可执行文件的路径。
     * @return 用于界面显示的友好名称；若路径无效则返回空字符串。
     */
    Q_INVOKABLE QString getExecutableDisplayName(const QString &executablePath);

private:
    /**
     * @brief 获取二进制文件所在的目录路径。
     * @return 二进制目录的绝对路径。
     */
    QString getBinDirectory();

    /**
     * @brief 扫描并返回所有可执行文件的列表。
     * @return 包含扫描到的所有可执行文件路径的 QStringList。
     */
    QStringList scanForExecutables();

    /**
     * @brief 将章节路径映射到对应的可执行文件。
     * @param chapterPath 章节路径。
     * @return 与该章节匹配的可执行文件路径；若未找到则返回空字符串。
     */
    QString mapChapterToExecutable(const QString &chapterPath);

    QStringList m_executableList; ///< 缓存的可执行文件列表
    QString m_binDirectory;       ///< 缓存的二进制目录路径
};

#endif // EXECUTABLEFINDER_H
