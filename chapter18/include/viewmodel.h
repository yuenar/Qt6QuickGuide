#ifndef VIEWMODEL_H
#define VIEWMODEL_H

#include <QObject>
#include "usermodel.h"
#include "asyncservice.h"

class ViewModel : public QObject
{
    Q_OBJECT
    Q_PROPERTY(UserModel* userModel READ userModel CONSTANT)
    Q_PROPERTY(AsyncService* asyncService READ asyncService CONSTANT)
    Q_PROPERTY(QString currentUserName READ currentUserName NOTIFY currentUserNameChanged)
    Q_PROPERTY(QString statusMessage READ statusMessage NOTIFY statusMessageChanged)
    Q_PROPERTY(bool isLoading READ isLoading NOTIFY isLoadingChanged)

public:
    explicit ViewModel(QObject *parent = nullptr);
    
    UserModel* userModel() const { return m_userModel; }
    AsyncService* asyncService() const { return m_asyncService; }
    QString currentUserName() const { return m_currentUserName; }
    QString statusMessage() const { return m_statusMessage; }
    bool isLoading() const { return m_isLoading; }

public slots:
    void loadUsers();
    void addUser(const QString &name, const QString &email);
    void removeUser(int index);
    void selectUser(int index);
    void updateCurrentUser(const QString &name, const QString &email);
    void testAsyncOperation();

signals:
    void currentUserNameChanged();
    void statusMessageChanged();
    void isLoadingChanged();

private slots:
    void onUserModelChanged();
    void onAsyncOperationCompleted(const QString &result);
    void onAsyncError(const QString &message);

private:
    void setCurrentUserName(const QString &name);
    void setStatusMessage(const QString &message);
    void setIsLoading(bool loading);
    
    UserModel *m_userModel;
    AsyncService *m_asyncService;
    QString m_currentUserName;
    QString m_statusMessage;
    bool m_isLoading;
    int m_currentUserIndex;
};

#endif // VIEWMODEL_H