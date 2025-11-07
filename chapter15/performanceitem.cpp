#include "performanceitem.h"
#include <QSGGeometry>
#include <QDateTime>
#include <QtMath>
#include <QSGVertexColorMaterial>
#include <QRandomGenerator>

PerformanceItem::PerformanceItem(QQuickItem *parent)
    : QQuickItem(parent)
    , m_particleCount(1000)
    , m_animationEnabled(true)
    , m_lastUpdateTime(0)
{
    setFlag(ItemHasContents, true);
    
    m_animationTimer = new QTimer(this);
    m_animationTimer->setInterval(16); // ~60 FPS
    connect(m_animationTimer, &QTimer::timeout, this, &PerformanceItem::updateAnimation);
    
    initializeParticles();
    
    if (m_animationEnabled) {
        m_animationTimer->start();
    }
}

void PerformanceItem::setParticleCount(int count)
{
    if (m_particleCount != count) {
        m_particleCount = qMax(0, qMin(count, 10000)); // 限制范围
        emit particleCountChanged();
        initializeParticles();
        update();
    }
}

void PerformanceItem::setAnimationEnabled(bool enabled)
{
    if (m_animationEnabled != enabled) {
        m_animationEnabled = enabled;
        emit animationEnabledChanged();
        
        if (enabled) {
            m_lastUpdateTime = QDateTime::currentMSecsSinceEpoch();
            m_animationTimer->start();
        } else {
            m_animationTimer->stop();
        }
    }
}

void PerformanceItem::initializeParticles()
{
    m_particles.clear();
    m_particles.reserve(m_particleCount);
    
    QRectF rect = boundingRect();
    if (rect.isEmpty()) {
        rect = QRectF(0, 0, 400, 300); // 默认大小
    }
    
    for (int i = 0; i < m_particleCount; ++i) {
        Particle particle;
        particle.position = QPointF(
            QRandomGenerator::global()->bounded(rect.width()),
            QRandomGenerator::global()->bounded(rect.height())
        );
        particle.velocity = QPointF(
            (QRandomGenerator::global()->bounded(200) - 100) / 10.0f,
            (QRandomGenerator::global()->bounded(200) - 100) / 10.0f
        );
        particle.color = QColor::fromHsv(
            QRandomGenerator::global()->bounded(360),
            255,
            255
        );
        particle.size = QRandomGenerator::global()->bounded(3) + 2;
        
        m_particles.append(particle);
    }
}

void PerformanceItem::updateAnimation()
{
    qint64 currentTime = QDateTime::currentMSecsSinceEpoch();
    if (m_lastUpdateTime == 0) {
        m_lastUpdateTime = currentTime;
        return;
    }
    
    float deltaTime = (currentTime - m_lastUpdateTime) / 1000.0f;
    m_lastUpdateTime = currentTime;
    
    updateParticles();
    update();
}

void PerformanceItem::updateParticles()
{
    QRectF rect = boundingRect();
    if (rect.isEmpty()) return;
    
    for (auto &particle : m_particles) {
        // 更新位置
        particle.position += particle.velocity;
        
        // 边界反弹
        if (particle.position.x() <= 0 || particle.position.x() >= rect.width()) {
            particle.velocity.setX(-particle.velocity.x());
            particle.position.setX(qBound(0.0, particle.position.x(), rect.width()));
        }
        if (particle.position.y() <= 0 || particle.position.y() >= rect.height()) {
            particle.velocity.setY(-particle.velocity.y());
            particle.position.setY(qBound(0.0, particle.position.y(), rect.height()));
        }
    }
}

QSGNode *PerformanceItem::updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data)
{
    Q_UNUSED(data)
    
    QSGGeometryNode *node = nullptr;
    QSGGeometry *geometry = nullptr;
    
    if (!oldNode) {
        node = new QSGGeometryNode;
        
        // 为每个粒子创建一个小矩形（2个三角形 = 6个顶点）
        geometry = new QSGGeometry(QSGGeometry::defaultAttributes_ColoredPoint2D(), m_particleCount * 6);
        geometry->setDrawingMode(QSGGeometry::DrawTriangles);
        node->setGeometry(geometry);
        node->setFlag(QSGNode::OwnsGeometry);
        
        // 使用顶点颜色材质
        QSGMaterial *material = new QSGVertexColorMaterial;
        node->setMaterial(material);
        node->setFlag(QSGNode::OwnsMaterial);
    } else {
        node = static_cast<QSGGeometryNode *>(oldNode);
        geometry = node->geometry();
        
        // 如果粒子数量改变，重新分配几何体
        if (geometry->vertexCount() != m_particleCount * 6) {
            geometry->allocate(m_particleCount * 6);
        }
    }
    
    // 更新顶点数据
    QSGGeometry::ColoredPoint2D *vertices = geometry->vertexDataAsColoredPoint2D();
    
    for (int i = 0; i < m_particles.size(); ++i) {
        const Particle &particle = m_particles[i];
        
        float x = particle.position.x();
        float y = particle.position.y();
        float size = particle.size;
        
        // 创建小矩形的6个顶点（2个三角形）
        int baseIndex = i * 6;
        
        // 第一个三角形
        vertices[baseIndex + 0].set(x - size, y - size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
        vertices[baseIndex + 1].set(x + size, y - size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
        vertices[baseIndex + 2].set(x - size, y + size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
        
        // 第二个三角形
        vertices[baseIndex + 3].set(x + size, y - size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
        vertices[baseIndex + 4].set(x + size, y + size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
        vertices[baseIndex + 5].set(x - size, y + size, particle.color.red(), particle.color.green(), particle.color.blue(), 255);
    }
    
    node->markDirty(QSGNode::DirtyGeometry);
    
    return node;
}
