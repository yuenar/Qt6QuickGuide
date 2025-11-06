#include "customrenderitem.h"
#include <QSGGeometryNode>
#include <QSGFlatColorMaterial>
#include <QElapsedTimer>
#include <QDebug>

CustomRenderItem::CustomRenderItem(QQuickItem *parent)
    : QQuickItem(parent)
    , m_enableProfiling(false)
    , m_frameCount(0)
    , m_lastTime(0)
    , m_renderStartTime(0)
{
    setFlag(ItemHasContents, true);
    
    // 监听窗口变化
    connect(this, &QQuickItem::windowChanged, this, &CustomRenderItem::onWindowChanged);
    
    // FPS计时器
    m_fpsTimer = new QTimer(this);
    m_fpsTimer->setInterval(1000); // 每秒更新一次
    connect(m_fpsTimer, &QTimer::timeout, [this]() {
        if (m_enableProfiling) {
            emit renderStatsChanged(m_frameCount, 0);
            m_frameCount = 0;
        }
    });
}

void CustomRenderItem::setEnableProfiling(bool enable)
{
    if (m_enableProfiling != enable) {
        m_enableProfiling = enable;
        emit enableProfilingChanged();
        
        if (enable) {
            m_fpsTimer->start();
            m_frameCount = 0;
        } else {
            m_fpsTimer->stop();
        }
    }
}

void CustomRenderItem::onWindowChanged(QQuickWindow *window)
{
    if (window) {
        connect(window, &QQuickWindow::beforeRendering, this, &CustomRenderItem::beforeRendering, Qt::DirectConnection);
        connect(window, &QQuickWindow::afterRendering, this, &CustomRenderItem::afterRendering, Qt::DirectConnection);
    }
}

void CustomRenderItem::beforeRendering()
{
    if (m_enableProfiling) {
        m_renderStartTime = QDateTime::currentMSecsSinceEpoch();
    }
}

void CustomRenderItem::afterRendering()
{
    if (m_enableProfiling) {
        qint64 renderTime = QDateTime::currentMSecsSinceEpoch() - m_renderStartTime;
        m_frameCount++;
        
        // 每100帧输出一次渲染时间统计
        if (m_frameCount % 100 == 0) {
            qDebug() << "Render time:" << renderTime << "ms";
        }
    }
}

QSGNode *CustomRenderItem::updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data)
{
    Q_UNUSED(data)
    
    QSGGeometryNode *node = nullptr;
    QSGGeometry *geometry = nullptr;
    
    if (!oldNode) {
        node = new QSGGeometryNode;
        
        // 创建复杂几何体 - 多个三角形
        geometry = new QSGGeometry(QSGGeometry::defaultAttributes_Point2D(), 6);
        geometry->setDrawingMode(QSGGeometry::DrawTriangles);
        node->setGeometry(geometry);
        node->setFlag(QSGNode::OwnsGeometry);
        
        QSGFlatColorMaterial *material = new QSGFlatColorMaterial;
        material->setColor(QColor::fromHsv((QDateTime::currentMSecsSinceEpoch() / 10) % 360, 255, 255));
        node->setMaterial(material);
        node->setFlag(QSGNode::OwnsMaterial);
    } else {
        node = static_cast<QSGGeometryNode *>(oldNode);
        geometry = node->geometry();
        
        // 动态更新颜色
        QSGFlatColorMaterial *material = static_cast<QSGFlatColorMaterial *>(node->material());
        material->setColor(QColor::fromHsv((QDateTime::currentMSecsSinceEpoch() / 10) % 360, 255, 255));
    }
    
    // 更新几何体 - 创建动态三角形
    QRectF rect = boundingRect();
    QSGGeometry::Point2D *vertices = geometry->vertexDataAsPoint2D();
    
    float centerX = rect.center().x();
    float centerY = rect.center().y();
    float radius = qMin(rect.width(), rect.height()) * 0.4f;
    
    // 创建两个三角形组成六边形
    for (int i = 0; i < 6; ++i) {
        float angle = i * M_PI / 3.0f;
        vertices[i].set(centerX + radius * cos(angle), centerY + radius * sin(angle));
    }
    
    node->markDirty(QSGNode::DirtyGeometry | QSGNode::DirtyMaterial);
    
    return node;
}