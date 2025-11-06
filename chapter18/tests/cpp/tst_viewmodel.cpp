#include <QTest>
#include <QSignalSpy>
#include <QTimer>
#include "viewmodel.h"

class TestViewModel : public QObject
{
    Q_OBJECT

private slots:
    void init();
    void cleanup();
    
    void test_initialState();
    void test_loadUsers();
    void test_addUser();
    void test_removeUser();
    void test_selectUser();
    void test_updateCurrentUser();
    void test_asyncOperations();

private:
    ViewModel *m_viewModel;
};

void TestViewModel::init()
{
    m_viewModel = new ViewModel(this);
}

void TestViewModel::cleanup()
{
    delete m_viewModel;
    m_viewModel = nullptr;
}

void TestViewModel::test_initialState()
{
    QVERIFY(m_viewModel->userModel() != nullptr);
    QVERIFY(m_viewModel->asyncService() != nullptr);
    QCOMPARE(m_viewModel->currentUserName(), QString(""));
    QCOMPARE(m_viewModel->isLoading(), false);
    QCOMPARE(m_viewModel->userModel()->rowCount(), 0);
}

void TestViewModel::test_loadUsers()
{
    QSignalSpy loadingSpy(m_viewModel, &ViewModel::isLoadingChanged);
    QSignalSpy statusSpy(m_viewModel, &ViewModel::statusMessageChanged);
    
    m_viewModel->loadUsers();
    
    // 应该立即进入加载状态
    QCOMPARE(m_viewModel->isLoading(), true);
    QCOMPARE(loadingSpy.count(), 1);
    
    // 等待异步操作完成
    QTRY_COMPARE_WITH_TIMEOUT(m_viewModel->isLoading(), false, 3000);
    
    QCOMPARE(m_viewModel->userModel()->rowCount(), 3);
    QVERIFY(!m_viewModel->statusMessage().isEmpty());
}

void TestViewModel::test_addUser()
{
    QSignalSpy countSpy(m_viewModel->userModel(), &UserModel::countChanged);
    
    m_viewModel->addUser("Test User", "test@example.com");
    
    QCOMPARE(m_viewModel->userModel()->rowCount(), 1);
    QCOMPARE(countSpy.count(), 1);
    QVERIFY(m_viewModel->statusMessage().contains("已添加用户"));
    
    // 测试空数据验证
    QString previousStatus = m_viewModel->statusMessage();
    m_viewModel->addUser("", "");
    QVERIFY(m_viewModel->statusMessage().contains("不能为空"));
}

void TestViewModel::test_removeUser()
{
    // 先添加测试数据
    m_viewModel->addUser("User1", "user1@example.com");
    m_viewModel->addUser("User2", "user2@example.com");
    
    QSignalSpy countSpy(m_viewModel->userModel(), &UserModel::countChanged);
    
    m_viewModel->removeUser(0);
    
    QCOMPARE(m_viewModel->userModel()->rowCount(), 1);
    QCOMPARE(countSpy.count(), 1);
    
    // 测试无效索引
    QString previousStatus = m_viewModel->statusMessage();
    m_viewModel->removeUser(100);
    QVERIFY(m_viewModel->statusMessage().contains("无效"));
}

void TestViewModel::test_selectUser()
{
    m_viewModel->addUser("Test User", "test@example.com");
    
    QSignalSpy nameSpy(m_viewModel, &ViewModel::currentUserNameChanged);
    
    m_viewModel->selectUser(0);
    
    QCOMPARE(m_viewModel->currentUserName(), QString("Test User"));
    QCOMPARE(nameSpy.count(), 1);
    
    // 测试无效选择
    m_viewModel->selectUser(100);
    QCOMPARE(m_viewModel->currentUserName(), QString(""));
}

void TestViewModel::test_updateCurrentUser()
{
    m_viewModel->addUser("Old Name", "old@example.com");
    m_viewModel->selectUser(0);
    
    m_viewModel->updateCurrentUser("New Name", "new@example.com");
    
    QCOMPARE(m_viewModel->currentUserName(), QString("New Name"));
    
    // 测试在没有选择用户时更新
    m_viewModel->selectUser(-1);
    QString previousStatus = m_viewModel->statusMessage();
    m_viewModel->updateCurrentUser("Name", "email");
    QVERIFY(m_viewModel->statusMessage().contains("请先选择"));
}

void TestViewModel::test_asyncOperations()
{
    QSignalSpy operationSpy(m_viewModel->asyncService(), &AsyncService::operationCompleted);
    
    m_viewModel->testAsyncOperation();
    
    // 等待异步操作完成
    QTRY_VERIFY_WITH_TIMEOUT(!m_viewModel->asyncService()->isProcessing(), 3000);
    QCOMPARE(operationSpy.count(), 1);
}

QTEST_MAIN(TestViewModel)
#include "tst_viewmodel.moc"