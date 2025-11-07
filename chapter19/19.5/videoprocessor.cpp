#include "videoprocessor.h"
#include <QDebug>
#include <QImage>

VideoProcessor::VideoProcessor(QObject *parent)
    : QObject(parent)
    , m_videoSink(nullptr)
    , m_frameCount(0)
{
    // Qt 6: 创建 QVideoSink 对象
    // 这是 Qt 6 中处理视频帧的新方式
    m_videoSink = new QVideoSink(this);
    
    // Qt 6: 连接 videoFrameChanged 信号来接收视频帧
    // Qt 5 中需要继承 QAbstractVideoSurface 并实现 present() 方法
    connect(m_videoSink, &QVideoSink::videoFrameChanged,
            this, &VideoProcessor::processVideoFrame);
}

VideoProcessor::~VideoProcessor()
{
}

void VideoProcessor::setPlayer(QMediaPlayer *player)
{
    if (player) {
        // Qt 6: 将 QVideoSink 设置为播放器的视频输出
        // 注意：一个播放器可以有多个视频输出（例如同时输出到 QVideoWidget 和 QVideoSink）
        // 但在实际应用中，为了避免性能问题，通常只使用一个视频输出
        
        // 这里仅作演示，实际应用中可能需要权衡
        // player->setVideoSink(m_videoSink);
        
        qDebug() << "VideoProcessor: 视频处理器已准备就绪";
        qDebug() << "注意: 为避免性能开销，视频帧处理功能当前未激活";
        qDebug() << "如需启用，请取消注释 player->setVideoSink(m_videoSink)";
    }
}

void VideoProcessor::processVideoFrame(const QVideoFrame &frame)
{
    // Qt 6: QVideoFrame 的处理方式
    // 注意：访问帧数据前需要先 map()，使用完后要 unmap()
    
    if (!frame.isValid()) {
        return;
    }
    
    m_frameCount++;
    
    // 每100帧输出一次统计信息
    if (m_frameCount % 100 == 0) {
        qDebug() << "已处理视频帧:" << m_frameCount
                 << "分辨率:" << frame.size()
                 << "格式:" << frame.pixelFormat();
    }
    
    // 发送帧信息信号
    emit frameProcessed(m_frameCount, frame.size());
    
    // 演示如何访问帧数据（注意：这会影响性能）
    // 取消下面的注释以启用帧数据访问
    /*
    QVideoFrame cloneFrame(frame);
    if (cloneFrame.map(QVideoFrame::ReadOnly)) {
        // 访问帧数据
        const uchar *bits = cloneFrame.bits(0);
        int bytesPerLine = cloneFrame.bytesPerLine(0);
        QSize size = cloneFrame.size();
        
        // 在这里可以进行帧数据处理
        // 例如：图像识别、滤镜效果、帧保存等
        
        // 示例：转换为 QImage 进行处理
        QImage image(bits, size.width(), size.height(), 
                    bytesPerLine, QImage::Format_RGB32);
        
        // 处理图像...
        // image.save(QString("frame_%1.png").arg(m_frameCount));
        
        cloneFrame.unmap();
    }
    */
}

/*
 * Qt 5 vs Qt 6 视频帧处理对比：
 * 
 * Qt 5 方式:
 * -------------------------------------------
 * class VideoProcessor : public QAbstractVideoSurface {
 *     QList<QVideoFrame::PixelFormat> supportedPixelFormats(...) const override;
 *     bool present(const QVideoFrame &frame) override {
 *         // 处理视频帧
 *         return true;
 *     }
 * };
 * 
 * Qt 6 方式:
 * -------------------------------------------
 * class VideoProcessor : public QObject {
 *     VideoProcessor() {
 *         m_videoSink = new QVideoSink(this);
 *         connect(m_videoSink, &QVideoSink::videoFrameChanged,
 *                 this, &VideoProcessor::processVideoFrame);
 *     }
 *     
 *     void processVideoFrame(const QVideoFrame &frame) {
 *         // 处理视频帧
 *     }
 * };
 * 
 * Qt 6 的优势:
 * 1. 不需要继承特定基类，更灵活
 * 2. 使用信号槽机制，更符合 Qt 的设计理念
 * 3. 可以轻松地将视频帧分发给多个处理器
 * 4. 代码更简洁，更容易理解
 */