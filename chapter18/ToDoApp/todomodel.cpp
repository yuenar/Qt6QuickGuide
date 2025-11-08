// todomodel.cpp
#include "todomodel.h"
#include <QJsonArray>
#include <QJsonObject>
#include <QStandardPaths>
#include <QDir>
#include <QDebug>

TodoModel::TodoModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_nextId(1)
{
    // 设置数据文件路径
    QString dataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir dir(dataPath);
    if (!dir.exists()) {
        dir.mkpath(".");
    }
    m_dataFilePath = dataPath + "/todos.json";
    
    qDebug() << "Data file path:" << m_dataFilePath;
    
    loadFromFile();
}

int TodoModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_todos.count();
}

QVariant TodoModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_todos.count())
        return QVariant();
    
    const TodoItem &item = m_todos.at(index.row());
    
    switch (role) {
    case IdRole:
        return item.id;
    case TitleRole:
        return item.title;
    case DescriptionRole:
        return item.description;
    case CompletedRole:
        return item.completed;
    case CreatedAtRole:
        return item.createdAt;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> TodoModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[TitleRole] = "title";
    roles[DescriptionRole] = "description";
    roles[CompletedRole] = "completed";
    roles[CreatedAtRole] = "createdAt";
    return roles;
}

void TodoModel::addTodo(const QString &title, const QString &description)
{
    beginInsertRows(QModelIndex(), m_todos.count(), m_todos.count());
    
    TodoItem item;
    item.id = m_nextId++;
    item.title = title;
    item.description = description;
    item.completed = false;
    item.createdAt = QDateTime::currentDateTime();
    
    m_todos.append(item);
    endInsertRows();
    
    emit countChanged();
    saveToFile();
}

void TodoModel::removeTodo(int index)
{
    if (index < 0 || index >= m_todos.count())
        return;
    
    beginRemoveRows(QModelIndex(), index, index);
    m_todos.removeAt(index);
    endRemoveRows();
    
    emit countChanged();
    saveToFile();
}

void TodoModel::toggleCompleted(int index)
{
    if (index < 0 || index >= m_todos.count())
        return;
    
    m_todos[index].completed = !m_todos[index].completed;
    
    QModelIndex modelIndex = createIndex(index, 0);
    emit QAbstractListModel::dataChanged(modelIndex, modelIndex, {CompletedRole});
    emit countChanged();
    
    saveToFile();
}

void TodoModel::updateTodo(int index, const QString &title, const QString &description)
{
    if (index < 0 || index >= m_todos.count())
        return;
    
    m_todos[index].title = title;
    m_todos[index].description = description;
    
    QModelIndex modelIndex = createIndex(index, 0);
    emit QAbstractListModel::dataChanged(modelIndex, modelIndex, {TitleRole, DescriptionRole});
    
    saveToFile();
}

void TodoModel::clearCompleted()
{
    for (int i = m_todos.count() - 1; i >= 0; --i) {
        if (m_todos[i].completed) {
            removeTodo(i);
        }
    }
}

void TodoModel::save()
{
    saveToFile();
}

void TodoModel::load()
{
    loadFromFile();
}

int TodoModel::getCompletedCount() const
{
    int count = 0;
    for (const auto &item : m_todos) {
        if (item.completed)
            count++;
    }
    return count;
}

void TodoModel::saveToFile()
{
    QJsonArray array;
    for (const auto &item : m_todos) {
        QJsonObject obj;
        obj["id"] = item.id;
        obj["title"] = item.title;
        obj["description"] = item.description;
        obj["completed"] = item.completed;
        obj["createdAt"] = item.createdAt.toString(Qt::ISODate);
        array.append(obj);
    }
    
    QJsonDocument doc(array);
    QFile file(m_dataFilePath);
    if (file.open(QIODevice::WriteOnly)) {
        file.write(doc.toJson());
        file.close();
        qDebug() << "Data saved to" << m_dataFilePath;
    } else {
        qWarning() << "Failed to save data to" << m_dataFilePath;
    }
}

void TodoModel::loadFromFile()
{
    QFile file(m_dataFilePath);
    bool success = false;
    
    // 1. 尝试打开持久化文件
    // 
    if (file.exists() && file.open(QIODevice::ReadOnly)) {
        qDebug() << "Loaded data from persistent file:" << m_dataFilePath;
        success = true;
    } else {
        // 2. 如果失败，尝试加载资源文件作为回退
        qDebug() << "Persistent data file not found or failed to open, trying resource file...";
        file.setFileName(":/todos.json"); // 设置为资源路径
        if (file.open(QIODevice::ReadOnly)) {
            qDebug() << "Loaded default data from resource.";
            success = true;
        } else {
            qDebug() << "Resource data file also not found, starting with empty list.";
            // 
            return;
        }
    }
    
    if (!success) {
        return;
    }
    
    // 以下加载 JSON 数据的逻辑保持不变
    QJsonDocument doc = QJsonDocument::fromJson(file.readAll());
    file.close();
    
    if (!doc.isArray()) {
        qWarning() << "Invalid data format";
        return;
    }
    
    beginResetModel();
    m_todos.clear();
    
    QJsonArray array = doc.array();
    for (const auto &value : array) {
        QJsonObject obj = value.toObject();
        TodoItem item;
        item.id = obj["id"].toInt();
        item.title = obj["title"].toString();
        item.description = obj["description"].toString();
        item.completed = obj["completed"].toBool();
        item.createdAt = QDateTime::fromString(obj["createdAt"].toString(), Qt::ISODate);
        
        m_todos.append(item);
        
        if (item.id >= m_nextId)
            m_nextId = item.id + 1;
    }
    
    endResetModel();
    emit countChanged();
    
    qDebug() << "Successfully loaded" << m_todos.count() << "todos.";
}
