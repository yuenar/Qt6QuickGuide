#include <QTest>
#include <QSignalSpy>
#include "usermodel.h"

class TestUserModel : public QObject
{
    Q_OBJECT

private slots:
    void init();
    void cleanup();
    
    void test_initialState();
    void test_addUser();
    void test_removeUser();
    void test_updateUser();
    void test_clear();
    void test_roleNames();
    void test_dataValidation();

private:
    UserModel *m_model;
};

void TestUserModel::init()
{
    m_model = new UserModel(this);
}

void TestUserModel::cleanup()
{
    delete m_model;
    m_model = nullptr;
}

void TestUserModel::test_initialState()
{
    QCOMPARE(m_model->rowCount(), 0);
    QVERIFY(m_model->roleNames().contains(UserModel::NameRole));
    QVERIFY(m_model->roleNames().contains(UserModel::EmailRole));
    QVERIFY(m_model->roleNames().contains(UserModel::IdRole));
}

void TestUserModel::test_addUser()
{
    QSignalSpy countSpy(m_model, &UserModel::countChanged);
    QSignalSpy rowsSpy(m_model, &UserModel::rowsInserted);
    
    m_model->addUser("Test User", "test@example.com");
    
    QCOMPARE(m_model->rowCount(), 1);
    QCOMPARE(countSpy.count(), 1);
    QCOMPARE(rowsSpy.count(), 1);
    
    QModelIndex index = m_model->index(0);
    QCOMPARE(m_model->data(index, UserModel::NameRole).toString(), QString("Test User"));
    QCOMPARE(m_model->data(index, UserModel::EmailRole).toString(), QString("test@example.com"));
    QVERIFY(!m_model->data(index, UserModel::IdRole).toString().isEmpty());
}

void TestUserModel::test_removeUser()
{
    // 先添加用户
    m_model->addUser("User1", "user1@example.com");
    m_model->addUser("User2", "user2@example.com");
    QCOMPARE(m_model->rowCount(), 2);
    
    QSignalSpy countSpy(m_model, &UserModel::countChanged);
    QSignalSpy rowsSpy(m_model, &UserModel::rowsRemoved);
    
    // 删除第一个用户
    m_model->removeUser(0);
    
    QCOMPARE(m_model->rowCount(), 1);
    QCOMPARE(countSpy.count(), 1);
    QCOMPARE(rowsSpy.count(), 1);
    
    // 验证剩下的用户
    QModelIndex index = m_model->index(0);
    QCOMPARE(m_model->data(index, UserModel::NameRole).toString(), QString("User2"));
}

void TestUserModel::test_updateUser()
{
    m_model->addUser("Old Name", "old@example.com");
    
    QSignalSpy dataSpy(m_model, &UserModel::dataChanged);
    
    m_model->updateUser(0, "New Name", "new@example.com");
    
    QCOMPARE(dataSpy.count(), 1);
    
    QModelIndex index = m_model->index(0);
    QCOMPARE(m_model->data(index, UserModel::NameRole).toString(), QString("New Name"));
    QCOMPARE(m_model->data(index, UserModel::EmailRole).toString(), QString("new@example.com"));
}

void TestUserModel::test_clear()
{
    // 添加一些数据
    m_model->addUser("User1", "user1@example.com");
    m_model->addUser("User2", "user2@example.com");
    QCOMPARE(m_model->rowCount(), 2);
    
    QSignalSpy countSpy(m_model, &UserModel::countChanged);
    
    m_model->clear();
    
    QCOMPARE(m_model->rowCount(), 0);
    QCOMPARE(countSpy.count(), 1);
}

void TestUserModel::test_roleNames()
{
    auto roles = m_model->roleNames();
    
    QVERIFY(roles.contains(UserModel::NameRole));
    QVERIFY(roles.contains(UserModel::EmailRole));
    QVERIFY(roles.contains(UserModel::IdRole));
    
    QCOMPARE(roles[UserModel::NameRole], QByteArray("name"));
    QCOMPARE(roles[UserModel::EmailRole], QByteArray("email"));
    QCOMPARE(roles[UserModel::IdRole], QByteArray("id"));
}

void TestUserModel::test_dataValidation()
{
    // 测试边界条件
    m_model->removeUser(-1); // 应该不会崩溃
    m_model->removeUser(100); // 应该不会崩溃
    
    m_model->updateUser(-1, "Name", "email"); // 应该不会崩溃
    m_model->updateUser(100, "Name", "email"); // 应该不会崩溃
    
    // 空数据测试
    m_model->addUser("", ""); // 应该能处理空数据
    QCOMPARE(m_model->rowCount(), 1);
}

QTEST_MAIN(TestUserModel)
#include "tst_usermodel.moc"