#include "usermodel.h"
#include <QUuid>
#include <QDebug>

UserModel::UserModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int UserModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_users.size();
}

QVariant UserModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_users.size())
        return QVariant();
    
    const User &user = m_users[index.row()];
    
    switch (role) {
    case NameRole:
        return user.name;
    case EmailRole:
        return user.email;
    case IdRole:
        return user.id;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> UserModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[NameRole] = "name";
    roles[EmailRole] = "email";
    roles[IdRole] = "id";
    return roles;
}

void UserModel::addUser(const QString &name, const QString &email)
{
    beginInsertRows(QModelIndex(), m_users.size(), m_users.size());
    
    User user;
    user.name = name;
    user.email = email;
    user.id = generateId();
    
    m_users.append(user);
    
    endInsertRows();
    emit countChanged();
    
    qDebug() << "Added user:" << name << email;
}

void UserModel::removeUser(int index)
{
    if (index < 0 || index >= m_users.size())
        return;
    
    beginRemoveRows(QModelIndex(), index, index);
    
    QString userName = m_users[index].name;
    m_users.removeAt(index);
    
    endRemoveRows();
    emit countChanged();
    
    qDebug() << "Removed user:" << userName;
}

void UserModel::updateUser(int index, const QString &name, const QString &email)
{
    if (index < 0 || index >= m_users.size())
        return;
    
    m_users[index].name = name;
    m_users[index].email = email;
    
    QModelIndex modelIndex = createIndex(index, 0);
    emit dataChanged(modelIndex, modelIndex, {NameRole, EmailRole});
    
    qDebug() << "Updated user at index" << index << ":" << name << email;
}

void UserModel::clear()
{
    beginResetModel();
    m_users.clear();
    endResetModel();
    emit countChanged();
    
    qDebug() << "Cleared all users";
}

QString UserModel::generateId() const
{
    return QUuid::createUuid().toString(QUuid::WithoutBraces);
}