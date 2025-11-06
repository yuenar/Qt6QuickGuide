#include "viewmodel.h"
#include <QTimer>
#include <QDebug>

ViewModel::ViewModel(QObject *parent)
    : QObject(parent)
    , m_userModel(new UserModel(this))
    , m_asyncService(new AsyncService(this))
    , m_isLoading(false)
    , m_currentUserIndex(-1)
{
    connect(m_userModel, &UserModel::dataChanged, this, &ViewModel::onUserModelChanged);
    connect(m_userModel, &UserModel::rowsInserted, this, &ViewModel::onUserModelChanged);
    connect(m_userModel, &UserModel::rowsRemoved, this, &ViewModel::onUserModelChanged);
    
    connect(m_asyncService, &AsyncService::operationCompleted, 
            this, &ViewModel::onAsyncOperationCompleted);
    connect(m_asyncService, &AsyncService::errorOccurred,
            this, &ViewModel::onAsyncError);
    
    setStatusMessage("准备就绪");
}

void ViewModel::loadUsers()
{
    setIsLoading(true);
    setStatusMessage("正在加载用户数据...");
    
    // 模拟异步加载
    QTimer::singleShot(1500, this, [this]() {
        m_userModel->addUser("张三", "zhangsan@example.com");
        m_userModel->addUser("李四", "lisi@example.com");
        m_userModel->addUser("王五", "wangwu@example.com");
        
        setIsLoading(false);
        setStatusMessage(QString("已加载 %1 个用户").arg(m_userModel->rowCount()));
    });
}

void ViewModel::addUser(const QString &name, const QString &email)
{
    if (name.isEmpty() || email.isEmpty()) {
        setStatusMessage("用户名和邮箱不能为空");
        return;
    }
    
    m_userModel->addUser(name, email);
    setStatusMessage(QString("已添加用户: %1").arg(name));
}

void ViewModel::removeUser(int index)
{
    if (index < 0 || index >= m_userModel->rowCount()) {
        setStatusMessage("无效的用户索引");
        return;
    }
    
    QString userName = m_userModel->data(m_userModel->index(index), UserModel::NameRole).toString();
    m_userModel->removeUser(index);
    
    if (m_currentUserIndex == index) {
        m_currentUserIndex = -1;
        setCurrentUserName("");
    } else if (m_currentUserIndex > index) {
        m_currentUserIndex--;
    }
    
    setStatusMessage(QString("已删除用户: %1").arg(userName));
}

void ViewModel::selectUser(int index)
{
    if (index < 0 || index >= m_userModel->rowCount()) {
        m_currentUserIndex = -1;
        setCurrentUserName("");
        setStatusMessage("未选择用户");
        return;
    }
    
    m_currentUserIndex = index;
    QString userName = m_userModel->data(m_userModel->index(index), UserModel::NameRole).toString();
    setCurrentUserName(userName);
    setStatusMessage(QString("已选择用户: %1").arg(userName));
}

void ViewModel::updateCurrentUser(const QString &name, const QString &email)
{
    if (m_currentUserIndex < 0 || m_currentUserIndex >= m_userModel->rowCount()) {
        setStatusMessage("请先选择一个用户");
        return;
    }
    
    if (name.isEmpty() || email.isEmpty()) {
        setStatusMessage("用户名和邮箱不能为空");
        return;
    }
    
    m_userModel->updateUser(m_currentUserIndex, name, email);
    setCurrentUserName(name);
    setStatusMessage(QString("已更新用户: %1").arg(name));
}

void ViewModel::testAsyncOperation()
{
    setStatusMessage("开始异步操作...");
    m_asyncService->simulateAsyncOperation();
}

void ViewModel::onUserModelChanged()
{
    int userCount = m_userModel->rowCount();
    if (userCount == 0) {
        setStatusMessage("暂无用户数据");
    }
}

void ViewModel::onAsyncOperationCompleted(const QString &result)
{
    setStatusMessage("异步操作完成: " + result);
}

void ViewModel::onAsyncError(const QString &message)
{
    setStatusMessage("异步操作错误: " + message);
}

void ViewModel::setCurrentUserName(const QString &name)
{
    if (m_currentUserName != name) {
        m_currentUserName = name;
        emit currentUserNameChanged();
    }
}

void ViewModel::setStatusMessage(const QString &message)
{
    if (m_statusMessage != message) {
        m_statusMessage = message;
        emit statusMessageChanged();
        qDebug() << "Status:" << message;
    }
}

void ViewModel::setIsLoading(bool loading)
{
    if (m_isLoading != loading) {
        m_isLoading = loading;
        emit isLoadingChanged();
    }
}