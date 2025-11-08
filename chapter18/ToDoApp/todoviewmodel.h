// todoviewmodel.h
#ifndef TODOVIEWMODEL_H
#define TODOVIEWMODEL_H

#include <QObject>
#include <QSortFilterProxyModel>
#include "todomodel.h"

// ViewModel：连接 View 和 Model，提供表示逻辑
class TodoViewModel : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QObject* model READ model CONSTANT)
    Q_PROPERTY(QObject* filteredModel READ filteredModel CONSTANT)
    Q_PROPERTY(FilterType currentFilter READ currentFilter WRITE setCurrentFilter NOTIFY currentFilterChanged)
    Q_PROPERTY(QString statusText READ statusText NOTIFY statusTextChanged)
    
public:
    enum FilterType {
        All,
        Active,
        Completed
    };
    Q_ENUM(FilterType)
    
    explicit TodoViewModel(QObject *parent = nullptr);
    
    QObject* model() { return m_model; }
    QObject* filteredModel() { return m_proxyModel; }
    FilterType currentFilter() const { return m_currentFilter; }
    QString statusText() const;
    
    void setCurrentFilter(FilterType filter);
    
    // 命令（Command）模式
    Q_INVOKABLE void addTodoCommand(const QString &title, const QString &description);
    Q_INVOKABLE void removeTodoCommand(int index);
    Q_INVOKABLE void toggleCompletedCommand(int index);
    Q_INVOKABLE void clearCompletedCommand();
    
signals:
    void currentFilterChanged();
    void statusTextChanged();
    void errorOccurred(const QString &message);
    
private:
    TodoModel *m_model;
    QSortFilterProxyModel *m_proxyModel;
    FilterType m_currentFilter;
    
    void updateFilter();
};

#endif // TODOVIEWMODEL_H
