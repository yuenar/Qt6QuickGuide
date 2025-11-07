#ifndef VIDEOPROCESSOR_H
#define VIDEOPROCESSOR_H

#include <QObject>
#include <QVideoSink>
#include <QVideoFrame>
#include <QMediaPlayer>

/**
 * VideoProcessor 类演示 Qt 6 中使用 QVideoSink 处理视频帧
 * 
 * Qt 5 到 Qt 6 的重要变化:
 * - Qt 5: 使用 QAbstractVideoSurface 作为基类
 * - Qt 6: 使用 QVideoSink 通过信号槽机制接收视频帧
 * 
 * 这个类展示了如何在 Qt 6 中访问和处理视频帧数据
 */
class VideoProcessor : public QObject
{
    Q_OBJECT

public:
    explicit VideoProcessor(QObject *parent = nullptr);
    ~VideoProcessor();
    
    // 设置要处理的媒体播放器
    void setPlayer(QMediaPlayer *player);
    
    // 获取视频帧统计信息
    int getProcessedFrameCount() const { return m_frameCount; }
    
signals:
    // 发送处理后的帧信息
    void frameProcessed(int frameNumber, QSize frameSize);

private slots:
    // Qt 6: 通过 QVideoSink::videoFrameChanged 信号接收视频帧
    void processVideoFrame(const QVideoFrame &frame);

private:
    QVideoSink *m_videoSink;  // Qt 6: 视频接收器
    int m_frameCount;         // 已处理的帧数
};

#endif // VIDEOPROCESSOR_H