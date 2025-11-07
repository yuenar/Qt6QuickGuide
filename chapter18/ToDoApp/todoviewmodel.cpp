// todoviewmodel.cpp
#include "todoviewmodel.h"
#include <QDebug>

TodoViewModel::TodoViewModel(QObject *parent)
    : QObject(parent)
    , m_model(new TodoModel(this))
    , m_proxyModel(new QSortFilterProxyModel(this))
    , m_currentFilter(All)
{
    m_proxyModel->setSourceModel(m_model);
    m_proxyModel->setFilterRole(TodoModel::CompletedRole);
    
    connect(m_model, &TodoModel::countChanged, this, &TodoViewModel::statusTextChanged);
    
    updateFilter();
}

void TodoViewModel::setCurrentFilter(FilterType filter)
{
    if (m_currentFilter == filter)
        return;
    
    m_currentFilter = filter;
    updateFilter();
    emit currentFilterChanged();
}

QString TodoViewModel::statusText() const
{
    int total = m_model->rowCount();
    int completed = m_model->getCompletedCount();
    int active = total - completed;
    
    return QString("%1 项待办, %2 项已完成").arg(active).arg(completed);
}

void TodoViewModel::addTodoCommand(const QString &title, const QString &description)
{
    if (title.trimmed().isEmpty()) {
        emit errorOccurred("标题不能为空");
        return;
    }
    
    m_model->addTodo(title, description);
    qDebug() << "Added todo:" << title;
}

void TodoViewModel::removeTodoCommand(int index)
{
    // 如果使用了过滤，需要映射回原始索引
    QModelIndex proxyIndex = m_proxyModel->index(index, 0);
    QModelIndex sourceIndex = m_proxyModel->mapToSource(proxyIndex);
    
    if (sourceIndex.isValid()) {
        m_model->removeTodo(sourceIndex.row());
        qDebug() << "Removed todo at index:" << sourceIndex.row();
    }
}

void TodoViewModel::toggleCompletedCommand(int index)
{
    QModelIndex proxyIndex = m_proxyModel->index(index, 0);
    QModelIndex sourceIndex = m_proxyModel->mapToSource(proxyIndex);
    
    if (sourceIndex.isValid()) {
        m_model->toggleCompleted(sourceIndex.row());
        qDebug() << "Toggled completed for index:" << sourceIndex.row();
    }
}

void TodoViewModel::clearCompletedCommand()
{
    m_model->clearCompleted();
    qDebug() << "Cleared all completed todos";
}

void TodoViewModel::updateFilter()
{
    switch (m_currentFilter) {
    case All:
        m_proxyModel->setFilterFixedString("");
        break;
    case Active:
        m_proxyModel->setFilterFixedString("false");
        break;
    case Completed:
        m_proxyModel->setFilterFixedString("true");
        break;
    }
    
    qDebug() << "Filter updated to:" << m_currentFilter;
}
