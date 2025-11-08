// todomodel.h
#ifndef TODOMODEL_H
#define TODOMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include <QList>
#include <QJsonDocument>
#include <QFile>
#include <QDateTime>

// 单个待办事项数据结构
struct TodoItem {
    int id;
    QString title;
    QString description;
    bool completed;
    QDateTime createdAt;
    
    Q_GADGET
    Q_PROPERTY(int id MEMBER id)
    Q_PROPERTY(QString title MEMBER title)
    Q_PROPERTY(QString description MEMBER description)
    Q_PROPERTY(bool completed MEMBER completed)
};

// Model：负责数据管理和持久化
class TodoModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)
    Q_PROPERTY(int completedCount READ getCompletedCount NOTIFY countChanged)
    
public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        TitleRole,
        DescriptionRole,
        CompletedRole,
        CreatedAtRole
    };
    
    explicit TodoModel(QObject *parent = nullptr);
    
    // QAbstractListModel 必须实现的方法
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;
    
    // 自定义方法
    Q_INVOKABLE void addTodo(const QString &title, const QString &description);
    Q_INVOKABLE void removeTodo(int index);
    Q_INVOKABLE void toggleCompleted(int index);
    Q_INVOKABLE void updateTodo(int index, const QString &title, const QString &description);
    Q_INVOKABLE void clearCompleted();
    
    // 持久化
    Q_INVOKABLE void save();
    Q_INVOKABLE void load();
    
    int getCompletedCount() const;
    
signals:
    void countChanged();
    void dataChanged();
    
private:
    QList<TodoItem> m_todos;
    int m_nextId;
    QString m_dataFilePath;
    
    void saveToFile();
    void loadFromFile();
};

#endif // TODOMODEL_H
