#ifndef OBJECTPOOL_H
#define OBJECTPOOL_H

#include <QObject>
#include <QQmlEngine>
#include <QQueue>
#include <QTimer>

class PooledObject : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString text READ text WRITE setText NOTIFY textChanged)
    Q_PROPERTY(bool inUse READ inUse NOTIFY inUseChanged)
    QML_NAMED_ELEMENT(PooledObject)

public:
    explicit PooledObject(QObject *parent = nullptr);
    
    QString text() const { return m_text; }
    void setText(const QString &text);
    
    bool inUse() const { return m_inUse; }
    void setInUse(bool inUse);
    
    void reset();

signals:
    void textChanged();
    void inUseChanged();

private:
    QString m_text;
    bool m_inUse;
};

class ObjectPool : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int poolSize READ poolSize NOTIFY poolSizeChanged)
    Q_PROPERTY(int activeObjects READ activeObjects NOTIFY activeObjectsChanged)
    Q_PROPERTY(int totalCreated READ totalCreated NOTIFY totalCreatedChanged)
    QML_NAMED_ELEMENT(ObjectPool)

public:
    explicit ObjectPool(QObject *parent = nullptr);
    
    int poolSize() const { return m_pool.size(); }
    int activeObjects() const { return m_activeObjects.size(); }
    int totalCreated() const { return m_totalCreated; }

public slots:
    PooledObject* acquire();
    void release(PooledObject* obj);
    void createTestObjects(int count);
    void releaseAllObjects();

signals:
    void poolSizeChanged();
    void activeObjectsChanged();
    void totalCreatedChanged();

private:
    QQueue<PooledObject*> m_pool;
    QList<PooledObject*> m_activeObjects;
    int m_totalCreated;
    
    PooledObject* createNewObject();
};

#endif // OBJECTPOOL_H