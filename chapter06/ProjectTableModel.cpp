/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   ProjectTableModel
 * 文件名:     ProjectTableModel.cpp
 * 模块功能:
 *           - 为TableView提供数据模型实现
 *           - 继承QAbstractTableModel实现表格数据管理
 *           - 支持分页显示和数据操作
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 ***************************************************************************/

#include "ProjectTableModel.h"
#include <QRandomGenerator>
#include <QDate>
#include <QDebug>

ProjectTableModel::ProjectTableModel(QObject *parent)
    : QAbstractTableModel(parent)
{
}

int ProjectTableModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_pageData.size();
}

int ProjectTableModel::columnCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return 7; // ID, 名称, 状态, 进度, 负责人, 截止日期, 操作
}

QVariant ProjectTableModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_pageData.size())
        return QVariant();

    const ProjectData &project = m_pageData.at(index.row());
    
    // 处理所有角色请求
    switch (role) {
    case Qt::DisplayRole:
    case IdRole:
        switch (index.column()) {
        case 0: return project.id;
        case 1: return project.name;
        case 2: return project.status;
        case 3: return QString("%1%").arg(project.progress);
        case 4: return project.manager;
        case 5: return project.deadline;
        default: return QVariant();
        }
        break;
    case NameRole:
        return project.name;
    case StatusRole:
        return project.status;
    case ProgressRole:
        return project.progress;
    case ManagerRole:
        return project.manager;
    case DeadlineRole:
        return project.deadline;
    default:
        return QVariant();
    }
    
    return QVariant();
}

QHash<int, QByteArray> ProjectTableModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "projectId";
    roles[NameRole] = "projectName";
    roles[StatusRole] = "projectStatus";
    roles[ProgressRole] = "projectProgress";
    roles[ManagerRole] = "projectManager";
    roles[DeadlineRole] = "projectDeadline";
    return roles;
}

QVariant ProjectTableModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (orientation == Qt::Horizontal && role == Qt::DisplayRole) {
        switch (section) {
        case 0: return "项目ID";
        case 1: return "项目名称";
        case 2: return "状态";
        case 3: return "进度";
        case 4: return "负责人";
        case 5: return "截止日期";
        case 6: return "操作";
        default: return QVariant();
        }
    }
    return QVariant();
}

void ProjectTableModel::initializeData()
{
    beginResetModel();
    m_allData.clear();
    
    // 生成100条模拟数据
    for (int i = 1; i <= 100; ++i) {
        ProjectData project;
        project.id = QString("PRJ-%1").arg(i, 3, 10, QChar('0'));
        project.name = QString("项目 %1").arg(i);
        
        // 状态轮换
        if (i % 3 == 0) project.status = "已完成";
        else if (i % 3 == 1) project.status = "进行中";
        else project.status = "待开始";
        
        project.progress = QRandomGenerator::global()->bounded(100);
        project.manager = QString("负责人%1").arg(i % 10 + 1);
        project.deadline = getRandomDate();
        
        m_allData.append(project);
    }
    
    qDebug() << "initializeData: created" << m_allData.size() << "items";
    
    endResetModel();
}

void ProjectTableModel::setPageData(int page, int itemsPerPage)
{
    beginResetModel();
    
    m_pageData.clear();
    int startIndex = (page - 1) * itemsPerPage;
    int endIndex = qMin(startIndex + itemsPerPage, m_allData.size());
    
    qDebug() << "setPageData: page=" << page << "itemsPerPage=" << itemsPerPage 
             << "startIndex=" << startIndex << "endIndex=" << endIndex 
             << "allData.size=" << m_allData.size();
    
    for (int i = startIndex; i < endIndex; ++i) {
        m_pageData.append(m_allData.at(i));
    }
    
    qDebug() << "setPageData: pageData.size=" << m_pageData.size();
    
    endResetModel();
}

void ProjectTableModel::addProject(const QString &name)
{
    ProjectData project;
    project.id = QString("PRJ-%1").arg(m_allData.size() + 1, 3, 10, QChar('0'));
    project.name = name.isEmpty() ? QString("新项目 %1").arg(m_allData.size() + 1) : name;
    project.status = "待开始";
    project.progress = 0;
    project.manager = QString("负责人%1").arg((m_allData.size() + 1) % 10 + 1);
    project.deadline = "2024-12-31";
    
    m_allData.append(project);
}

void ProjectTableModel::removeProject(int row)
{
    if (row >= 0 && row < m_pageData.size()) {
        // 找到在全部数据中的索引
        const ProjectData &pageProject = m_pageData.at(row);
        for (int i = 0; i < m_allData.size(); ++i) {
            if (m_allData.at(i).id == pageProject.id) {
                m_allData.removeAt(i);
                break;
            }
        }
    }
}

int ProjectTableModel::totalCount() const
{
    return m_allData.size();
}

QString ProjectTableModel::getRandomDate() const
{
    QDate start(2024, 1, 1);
    QDate end(2024, 12, 31);
    int days = start.daysTo(end);
    int randomDays = QRandomGenerator::global()->bounded(days);
    QDate randomDate = start.addDays(randomDays);
    return randomDate.toString("yyyy-MM-dd");
}
