#include "performancemonitor.h"
#include <QCoreApplication>
#include <QProcess>
#include <QDebug>

#ifdef Q_OS_WIN
#include <windows.h>
#include <psapi.h>
#endif

PerformanceMonitor::PerformanceMonitor(QObject *parent)
    : QObject(parent)
    , m_fps(0)
    , m_cpuUsage(0.0)
    , m_memoryUsage(0.0)
    , m_objectCount(0)
    , m_monitoring(false)
    , m_frameCount(0)
    , m_lastTime(0)
    , m_lastCpuTime(0)
{
    m_updateTimer = new QTimer(this);
    m_updateTimer->setInterval(1000); // 每秒更新一次
    connect(m_updateTimer, &QTimer::timeout, this, &PerformanceMonitor::updateStats);
    
    m_elapsedTimer.start();
}

void PerformanceMonitor::setMonitoring(bool monitoring)
{
    if (m_monitoring != monitoring) {
        m_monitoring = monitoring;
        emit monitoringChanged();
        
        if (monitoring) {
            startProfiling();
        } else {
            stopProfiling();
        }
    }
}

void PerformanceMonitor::startProfiling()
{
    m_frameCount = 0;
    m_lastTime = m_elapsedTimer.elapsed();
    m_updateTimer->start();
    qDebug() << "Performance profiling started";
}

void PerformanceMonitor::stopProfiling()
{
    m_updateTimer->stop();
    qDebug() << "Performance profiling stopped";
}

void PerformanceMonitor::resetStats()
{
    m_fps = 0;
    m_cpuUsage = 0.0;
    m_memoryUsage = 0.0;
    m_objectCount = 0;
    m_frameCount = 0;
    
    emit fpsChanged();
    emit cpuUsageChanged();
    emit memoryUsageChanged();
    emit objectCountChanged();
}

void PerformanceMonitor::updateStats()
{
    calculateFPS();
    calculateCPUUsage();
    calculateMemoryUsage();
    calculateObjectCount();
}

void PerformanceMonitor::calculateFPS()
{
    qint64 currentTime = m_elapsedTimer.elapsed();
    qint64 deltaTime = currentTime - m_lastTime;
    
    if (deltaTime > 0) {
        m_fps = static_cast<int>((m_frameCount * 1000) / deltaTime);
        m_frameCount = 0;
        m_lastTime = currentTime;
        emit fpsChanged();
    }
    
    // 模拟帧计数增加
    m_frameCount += 60; // 假设60FPS
}

void PerformanceMonitor::calculateCPUUsage()
{
    // 简化的CPU使用率计算（实际应用中需要更复杂的实现）
    static int counter = 0;
    counter++;
    
    // 模拟CPU使用率波动
    m_cpuUsage = 20.0 + 30.0 * qSin(counter * 0.1);
    if (m_cpuUsage < 0) m_cpuUsage = 0;
    if (m_cpuUsage > 100) m_cpuUsage = 100;
    
    emit cpuUsageChanged();
}

void PerformanceMonitor::calculateMemoryUsage()
{
#ifdef Q_OS_WIN
    PROCESS_MEMORY_COUNTERS pmc;
    if (GetProcessMemoryInfo(GetCurrentProcess(), &pmc, sizeof(pmc))) {
        m_memoryUsage = pmc.WorkingSetSize / (1024.0 * 1024.0); // MB
    }
#else
    // 对于非Windows平台，使用简化的内存计算
    static qreal baseMemory = 50.0;
    static int memCounter = 0;
    memCounter++;
    
    m_memoryUsage = baseMemory + 10.0 * qSin(memCounter * 0.05);
#endif
    
    emit memoryUsageChanged();
}

void PerformanceMonitor::calculateObjectCount()
{
    // 简化的对象计数（实际应用中可以统计QML对象数量）
    static int objCounter = 0;
    objCounter++;
    
    m_objectCount = 100 + static_cast<int>(50 * qSin(objCounter * 0.02));
    if (m_objectCount < 0) m_objectCount = 0;
    
    emit objectCountChanged();
}