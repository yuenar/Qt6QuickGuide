#include "objectpool.h"
#include <QDebug>
#include <QRandomGenerator>

// PooledObject implementation
PooledObject::PooledObject(QObject *parent)
    : QObject(parent)
    , m_inUse(false)
{
}

void PooledObject::setText(const QString &text)
{
    if (m_text != text) {
        m_text = text;
        emit textChanged();
    }
}

void PooledObject::setInUse(bool inUse)
{
    if (m_inUse != inUse) {
        m_inUse = inUse;
        emit inUseChanged();
    }
}

void PooledObject::reset()
{
    setText("");
    setInUse(false);
}

// ObjectPool implementation
ObjectPool::ObjectPool(QObject *parent)
    : QObject(parent)
    , m_totalCreated(0)
{
    // 预创建一些对象
    for (int i = 0; i < 10; ++i) {
        m_pool.enqueue(createNewObject());
    }
}

PooledObject* ObjectPool::acquire()
{
    PooledObject* obj = nullptr;
    
    if (!m_pool.isEmpty()) {
        // 从池中获取对象
        obj = m_pool.dequeue();
        qDebug() << "Acquired object from pool, pool size:" << m_pool.size();
    } else {
        // 池为空，创建新对象
        obj = createNewObject();
        qDebug() << "Created new object, total created:" << m_totalCreated;
    }
    
    obj->setInUse(true);
    m_activeObjects.append(obj);
    
    emit poolSizeChanged();
    emit activeObjectsChanged();
    
    return obj;
}

void ObjectPool::release(PooledObject* obj)
{
    if (!obj || !m_activeObjects.contains(obj)) {
        return;
    }
    
    // 重置对象状态
    obj->reset();
    
    // 从活跃列表移除
    m_activeObjects.removeOne(obj);
    
    // 放回池中
    m_pool.enqueue(obj);
    
    qDebug() << "Released object to pool, pool size:" << m_pool.size();
    
    emit poolSizeChanged();
    emit activeObjectsChanged();
}

void ObjectPool::createTestObjects(int count)
{
    qDebug() << "Creating" << count << "test objects";
    
    for (int i = 0; i < count; ++i) {
        PooledObject* obj = acquire();
        obj->setText(QString("测试对象 %1").arg(i + 1));
        
        // 模拟一些对象会被立即释放
        if (QRandomGenerator::global()->bounded(3) == 0) {
            release(obj);
        }
    }
}

void ObjectPool::releaseAllObjects()
{
    qDebug() << "Releasing all active objects";
    
    // 复制列表，因为release会修改m_activeObjects
    QList<PooledObject*> objectsToRelease = m_activeObjects;
    
    for (PooledObject* obj : objectsToRelease) {
        release(obj);
    }
}

PooledObject* ObjectPool::createNewObject()
{
    PooledObject* obj = new PooledObject(this);
    m_totalCreated++;
    emit totalCreatedChanged();
    return obj;
}