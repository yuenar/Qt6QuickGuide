#include "optimizedmodel.h"
#include <QRandomGenerator>
#include <QDebug>

OptimizedModel::OptimizedModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_autoUpdate(false)
{
    m_updateTimer = new QTimer(this);
    m_updateTimer->setInterval(2000); // 每2秒更新一次
    connect(m_updateTimer, &QTimer::timeout, this, &OptimizedModel::onUpdateTimer);
    
    // 初始化一些数据
    generateData(100);
}

int OptimizedModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_data.size();
}

QVariant OptimizedModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_data.size())
        return QVariant();
    
    const DataItem &item = m_data[index.row()];
    
    switch (role) {
    case TitleRole:
        return item.title;
    case DescriptionRole:
        return item.description;
    case CategoryRole:
        return item.category;
    case ValueRole:
        return item.value;
    case IsActiveRole:
        return item.isActive;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> OptimizedModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TitleRole] = "title";
    roles[DescriptionRole] = "description";
    roles[CategoryRole] = "category";
    roles[ValueRole] = "value";
    roles[IsActiveRole] = "isActive";
    return roles;
}

void OptimizedModel::setAutoUpdate(bool autoUpdate)
{
    if (m_autoUpdate != autoUpdate) {
        m_autoUpdate = autoUpdate;
        emit autoUpdateChanged();
        
        if (autoUpdate) {
            m_updateTimer->start();
        } else {
            m_updateTimer->stop();
        }
    }
}

void OptimizedModel::generateData(int count)
{
    beginResetModel();
    
    m_data.clear();
    m_data.reserve(count);
    
    QStringList categories = {"工作", "学习", "娱乐", "运动", "购物"};
    
    for (int i = 0; i < count; ++i) {
        DataItem item;
        item.title = QString("项目 %1").arg(i + 1);
        item.description = QString("这是第%1个项目的详细描述").arg(i + 1);
        item.category = categories[QRandomGenerator::global()->bounded(categories.size())];
        item.value = QRandomGenerator::global()->bounded(100);
        item.isActive = QRandomGenerator::global()->bounded(2) == 1;
        
        m_data.append(item);
    }
    
    endResetModel();
    emit countChanged();
    
    qDebug() << "Generated" << count << "items";
}

void OptimizedModel::updateRandomItems()
{
    if (m_data.isEmpty()) return;
    
    // 随机更新10%的项目
    int updateCount = qMax(1, m_data.size() / 10);
    
    for (int i = 0; i < updateCount; ++i) {
        int index = QRandomGenerator::global()->bounded(m_data.size());
        
        m_data[index].value = QRandomGenerator::global()->bounded(100);
        m_data[index].isActive = QRandomGenerator::global()->bounded(2) == 1;
        
        // 发出数据变化信号
        QModelIndex modelIndex = createIndex(index, 0);
        emit dataChanged(modelIndex, modelIndex, {ValueRole, IsActiveRole});
    }
    
    qDebug() << "Updated" << updateCount << "random items";
}

void OptimizedModel::clearData()
{
    beginResetModel();
    m_data.clear();
    endResetModel();
    emit countChanged();
}

void OptimizedModel::onUpdateTimer()
{
    updateRandomItems();
}