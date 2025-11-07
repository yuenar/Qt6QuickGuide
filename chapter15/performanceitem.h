#ifndef PERFORMANCEITEM_H
#define PERFORMANCEITEM_H

#include <QQuickItem>
#include <QSGNode>
#include <QSGGeometryNode>
#include <QSGVertexColorMaterial>
#include <QTimer>

class PerformanceItem : public QQuickItem
{
    Q_OBJECT
    Q_PROPERTY(int particleCount READ particleCount WRITE setParticleCount NOTIFY particleCountChanged)
    Q_PROPERTY(bool animationEnabled READ animationEnabled WRITE setAnimationEnabled NOTIFY animationEnabledChanged)
    QML_NAMED_ELEMENT(PerformanceItem)

public:
    PerformanceItem(QQuickItem *parent = nullptr);
    
    int particleCount() const { return m_particleCount; }
    void setParticleCount(int count);
    
    bool animationEnabled() const { return m_animationEnabled; }
    void setAnimationEnabled(bool enabled);

signals:
    void particleCountChanged();
    void animationEnabledChanged();

protected:
    QSGNode *updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data) override;

private slots:
    void updateAnimation();

private:
    struct Particle {
        QPointF position;
        QPointF velocity;
        QColor color;
        float size;
    };
    
    void initializeParticles();
    void updateParticles();
    
    int m_particleCount;
    bool m_animationEnabled;
    QVector<Particle> m_particles;
    QTimer *m_animationTimer;
    qint64 m_lastUpdateTime;
};

#endif // PERFORMANCEITEM_H