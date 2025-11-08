#include "ChapterTreeModel.h"
#include "ExecutableFinder.h"
#include <QDebug>

ChapterTreeModel::ChapterTreeModel(QObject *parent)
    : QAbstractItemModel(parent)
    , m_rootNode(new ChapterNode())
    , m_executableFinder(nullptr)
{
}

ChapterTreeModel::~ChapterTreeModel()
{
    delete m_rootNode;
}

QModelIndex ChapterTreeModel::index(int row, int column, const QModelIndex &parent) const
{
    if (!hasIndex(row, column, parent))
        return QModelIndex();

    ChapterNode *parentNode = getNode(parent);
    if (!parentNode)
        return QModelIndex();

    if (row >= 0 && row < parentNode->children.size()) {
        ChapterNode *childNode = parentNode->children.at(row);
        return createIndex(row, column, childNode);
    }

    return QModelIndex();
}

QModelIndex ChapterTreeModel::parent(const QModelIndex &child) const
{
    if (!child.isValid())
        return QModelIndex();

    ChapterNode *childNode = getNode(child);
    if (!childNode || !childNode->parent || childNode->parent == m_rootNode)
        return QModelIndex();

    ChapterNode *parentNode = childNode->parent;
    ChapterNode *grandParentNode = parentNode->parent;
    if (!grandParentNode)
        return QModelIndex();

    int row = grandParentNode->children.indexOf(parentNode);
    return createIndex(row, 0, parentNode);
}

int ChapterTreeModel::rowCount(const QModelIndex &parent) const
{
    ChapterNode *parentNode = getNode(parent);
    return parentNode ? parentNode->children.size() : 0;
}

int ChapterTreeModel::columnCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return 1;
}

QVariant ChapterTreeModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid())
        return QVariant();

    ChapterNode *node = getNode(index);
    if (!node)
        return QVariant();

    switch (role) {
    case Qt::DisplayRole:
    case NameRole:
        return node->name;
    case PathRole:
        return node->path;
    case IsChapterRole:
        return node->isChapter;
    case ExecutablesRole:
        return QVariant::fromValue(node->executables);
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> ChapterTreeModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[NameRole] = "name";
    roles[PathRole] = "path";
    roles[IsChapterRole] = "isChapter";
    roles[ExecutablesRole] = "executables";
    return roles;
}

void ChapterTreeModel::setExecutableFinder(ExecutableFinder* finder)
{
    m_executableFinder = finder;
}

void ChapterTreeModel::buildModel(const QVariantList& chapterList)
{
    if (!m_executableFinder) {
        qWarning() << "ExecutableFinder not set";
        return;
    }

    beginResetModel();
    
    // 清除现有数据
    qDeleteAll(m_rootNode->children);
    m_rootNode->children.clear();

    // 构建新的树结构
    for (const QVariant& chapterVar : chapterList) {
        QVariantMap chapter = chapterVar.toMap();
        QString name = chapter["name"].toString();
        QString path = chapter["path"].toString();
        
        QStringList executables = m_executableFinder->getExecutablesForChapter(path);
        
        // 创建章节节点
        ChapterNode* chapterNode = new ChapterNode(name, path, true, m_rootNode);
        chapterNode->executables = executables;
        m_rootNode->children.append(chapterNode);
        
        // 如果有多个可执行文件，添加子节点
        if (executables.size() > 1) {
            for (const QString& execPath : executables) {
                QString displayName = m_executableFinder->getExecutableDisplayName(execPath);
                ChapterNode* execNode = new ChapterNode(displayName, execPath, false, chapterNode);
                chapterNode->children.append(execNode);
            }
        }
    }
    
    endResetModel();
}

ChapterNode* ChapterTreeModel::getNode(const QModelIndex &index) const
{
    if (index.isValid()) {
        ChapterNode *node = static_cast<ChapterNode*>(index.internalPointer());
        if (node)
            return node;
    }
    return m_rootNode;
}