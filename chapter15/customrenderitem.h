#ifndef CUSTOMRENDERITEM_H
#define CUSTOMRENDERITEM_H

#include <QQuickItem>
#include <QQuickWindow>
#include <QSGNode>
#include <QTimer>

class CustomRenderItem : public QQuickItem
{
    Q_OBJECT
    Q_PROPERTY(bool enableProfiling READ enableProfiling WRITE setEnableProfiling NOTIFY enableProfilingChanged)
    QML_NAMED_ELEMENT(CustomRenderItem)

public:
    CustomRenderItem(QQuickItem *parent = nullptr);
    
    bool enableProfiling() const { return m_enableProfiling; }
    void setEnableProfiling(bool enable);

signals:
    void enableProfilingChanged();
    void renderStatsChanged(int fps, qreal renderTime);

protected:
    QSGNode *updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data) override;

private slots:
    void onWindowChanged(QQuickWindow *window);
    void beforeRendering();
    void afterRendering();

private:
    bool m_enableProfiling;
    QTimer *m_fpsTimer;
    int m_frameCount;
    qint64 m_lastTime;
    qint64 m_renderStartTime;
};

#endif // CUSTOMRENDERITEM_H