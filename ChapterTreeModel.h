#ifndef CHAPTERTREEMODEL_H
#define CHAPTERTREEMODEL_H

#include <QAbstractItemModel>
#include <QObject>
#include <QStringList>
#include <QVariant>
#include <QtQmlIntegration/qqmlintegration.h>

class ExecutableFinder;

struct ChapterNode {
    QString name;
    QString path;
    bool isChapter;
    QStringList executables;
    ChapterNode* parent;
    QList<ChapterNode*> children;
    
    ChapterNode(const QString& n = "", const QString& p = "", bool chapter = true, ChapterNode* par = nullptr)
        : name(n), path(p), isChapter(chapter), parent(par) {}
    
    ~ChapterNode() {
        qDeleteAll(children);
    }
};

/// @brief 章节树模型，用于在 QML 中以树形结构展示项目目录与可执行文件。
class ChapterTreeModel : public QAbstractItemModel
{
    Q_OBJECT
public:
    enum Roles {
        NameRole = Qt::UserRole + 1,
        PathRole,
        IsChapterRole,
        ExecutablesRole
    };

    explicit ChapterTreeModel(QObject *parent = nullptr);
    ~ChapterTreeModel();

    // QAbstractItemModel interface
    QModelIndex index(int row, int column, const QModelIndex &parent = QModelIndex()) const override;
    QModelIndex parent(const QModelIndex &child) const override;
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void setExecutableFinder(ExecutableFinder* finder);
    Q_INVOKABLE void buildModel(const QVariantList& chapterList);

private:
    ChapterNode* getNode(const QModelIndex &index) const;
    
    ChapterNode* m_rootNode;
    ExecutableFinder* m_executableFinder;
};

#endif // CHAPTERTREEMODEL_H
