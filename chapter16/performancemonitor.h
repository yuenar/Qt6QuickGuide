#ifndef PERFORMANCEMONITOR_H
#define PERFORMANCEMONITOR_H

#include <QObject>
#include <QTimer>
#include <QElapsedTimer>
#include <QQmlEngine>

class PerformanceMonitor : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int fps READ fps NOTIFY fpsChanged)
    Q_PROPERTY(qreal cpuUsage READ cpuUsage NOTIFY cpuUsageChanged)
    Q_PROPERTY(qreal memoryUsage READ memoryUsage NOTIFY memoryUsageChanged)
    Q_PROPERTY(int objectCount READ objectCount NOTIFY objectCountChanged)
    Q_PROPERTY(bool monitoring READ monitoring WRITE setMonitoring NOTIFY monitoringChanged)
    QML_NAMED_ELEMENT(PerformanceMonitor)

public:
    explicit PerformanceMonitor(QObject *parent = nullptr);
    
    int fps() const { return m_fps; }
    qreal cpuUsage() const { return m_cpuUsage; }
    qreal memoryUsage() const { return m_memoryUsage; }
    int objectCount() const { return m_objectCount; }
    bool monitoring() const { return m_monitoring; }
    
    void setMonitoring(bool monitoring);

public slots:
    void startProfiling();
    void stopProfiling();
    void resetStats();

signals:
    void fpsChanged();
    void cpuUsageChanged();
    void memoryUsageChanged();
    void objectCountChanged();
    void monitoringChanged();

private slots:
    void updateStats();

private:
    void calculateFPS();
    void calculateCPUUsage();
    void calculateMemoryUsage();
    void calculateObjectCount();
    
    QTimer *m_updateTimer;
    QElapsedTimer m_elapsedTimer;
    
    int m_fps;
    qreal m_cpuUsage;
    qreal m_memoryUsage;
    int m_objectCount;
    bool m_monitoring;
    
    int m_frameCount;
    qint64 m_lastTime;
    qint64 m_lastCpuTime;
};

#endif // PERFORMANCEMONITOR_H