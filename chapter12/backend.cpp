#include "backend.h"
#include <QDebug>

Backend::Backend(QObject *parent) : QObject(parent), m_message("初始消息")
{
    m_timer = new QTimer(this);
    connect(m_timer, &QTimer::timeout, this, &Backend::updateMessage);
    m_timer->start(3000); // 每3秒更新一次
}

QString Backend::message() const
{
    return m_message;
}

int Backend::counter() const
{
    return m_counter;
}

void Backend::performAction(const QString &actionName)
{
    qDebug() << "C++: 执行操作:" << actionName;
    emit dataReady("操作完成: " + actionName, m_counter);
}

QString Backend::getUserData() const
{
    return "用户数据: 张三 (ID: 12345)";
}

void Backend::updateMessage()
{
    m_counter++;
    m_message = QString("C++ 消息更新: %1").arg(m_counter);
    qDebug() << "C++:" << m_message;

    emit messageChanged();
    emit counterChanged();
    
    // 每5次更新发送一次数据就绪信号
    if (m_counter % 5 == 0) {
        emit dataReady("定时数据", m_counter);
    }
}