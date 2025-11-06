#ifndef USERMODEL_H
#define USERMODEL_H

#include <QAbstractListModel>
#include <QVector>

struct User {
    QString name;
    QString email;
    QString id;
    
    bool operator==(const User &other) const {
        return id == other.id;
    }
};

class UserModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum Roles {
        NameRole = Qt::UserRole + 1,
        EmailRole,
        IdRole
    };

    explicit UserModel(QObject *parent = nullptr);
    
    // QAbstractListModel interface
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

public slots:
    void addUser(const QString &name, const QString &email);
    void removeUser(int index);
    void updateUser(int index, const QString &name, const QString &email);
    void clear();

signals:
    void countChanged();

private:
    QString generateId() const;
    
    QVector<User> m_users;
};

#endif // USERMODEL_H