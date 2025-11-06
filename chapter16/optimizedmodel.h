#ifndef OPTIMIZEDMODEL_H
#define OPTIMIZEDMODEL_H

#include <QAbstractListModel>
#include <QTimer>
#include <QQmlEngine>

struct DataItem {
    QString title;
    QString description;
    QString category;
    int value;
    bool isActive;
};

class OptimizedModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)
    Q_PROPERTY(bool autoUpdate READ autoUpdate WRITE setAutoUpdate NOTIFY autoUpdateChanged)
    QML_NAMED_ELEMENT(OptimizedModel)

public:
    enum Roles {
        TitleRole = Qt::UserRole + 1,
        DescriptionRole,
        CategoryRole,
        ValueRole,
        IsActiveRole
    };

    explicit OptimizedModel(QObject *parent = nullptr);
    
    // QAbstractListModel interface
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;
    
    bool autoUpdate() const { return m_autoUpdate; }
    void setAutoUpdate(bool autoUpdate);

public slots:
    void generateData(int count);
    void updateRandomItems();
    void clearData();

signals:
    void countChanged();
    void autoUpdateChanged();

private slots:
    void onUpdateTimer();

private:
    QVector<DataItem> m_data;
    QTimer *m_updateTimer;
    bool m_autoUpdate;
};

#endif // OPTIMIZEDMODEL_H