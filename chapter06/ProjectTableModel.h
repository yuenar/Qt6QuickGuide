/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   ProjectTableModel
 * 文件名:     ProjectTableModel.h
 * 模块功能:
 *           - 为TableView提供数据模型
 *           - 继承QAbstractTableModel实现表格数据管理
 *           - 支持分页显示和数据操作
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 ***************************************************************************/

#ifndef PROJECTTABLEMODEL_H
#define PROJECTTABLEMODEL_H

#include <QAbstractTableModel>
#include <QObject>
#include <QVariant>
#include <QHash>
#include <QByteArray>

struct ProjectData {
    QString id;
    QString name;
    QString status;
    int progress;
    QString manager;
    QString deadline;
};

class ProjectTableModel : public QAbstractTableModel
{
    Q_OBJECT

public:
    enum ProjectRoles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        StatusRole,
        ProgressRole,
        ManagerRole,
        DeadlineRole
    };

    explicit ProjectTableModel(QObject *parent = nullptr);

    // QAbstractTableModel interface
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;
    QVariant headerData(int section, Qt::Orientation orientation, int role = Qt::DisplayRole) const override;

    // 公共方法
    Q_INVOKABLE void initializeData();
    Q_INVOKABLE void setPageData(int page, int itemsPerPage);
    Q_INVOKABLE void addProject(const QString &name);
    Q_INVOKABLE void removeProject(int row);
    Q_INVOKABLE int totalCount() const;

private:
    QList<ProjectData> m_allData;      // 所有数据
    QList<ProjectData> m_pageData;     // 当前页数据
    
    QString getRandomDate() const;
};

#endif // PROJECTTABLEMODEL_H