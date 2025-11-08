#ifndef MAINWINDOW_H
#define MAINWINDOW_H

#include <QMainWindow>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QVideoWidget>
#include <QSlider>
#include <QPushButton>
#include <QLabel>
#include <QListWidget>
#include <QFileDialog>
#include <QHBoxLayout>
#include <QVBoxLayout>
#include <QStyle>
#include <QTimer>

class VideoProcessor;

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    explicit MainWindow(QWidget *parent = nullptr);
    ~MainWindow();

private slots:
    // 播放控制槽函数
    void onPlayPauseClicked();
    void onStopClicked();
    void onOpenFileClicked();
    void onVolumeChanged(int volume);
    void onPositionChanged(qint64 position);
    void onDurationChanged(qint64 duration);
    void onSeek(int position);
    
    // 播放列表槽函数（Qt 6中需自行实现）
    void onPlaylistItemDoubleClicked(QListWidgetItem *item);
    void onAddToPlaylistClicked();
    void onRemoveFromPlaylistClicked();
    void onClearPlaylistClicked();
    void onNextClicked();
    void onPreviousClicked();
    
    // 元数据槽函数
    void onMetaDataChanged();
    
    // 播放状态槽函数
    void onPlaybackStateChanged(QMediaPlayer::PlaybackState state);
    void onMediaStatusChanged(QMediaPlayer::MediaStatus status);
    
    // 错误处理
    void onErrorOccurred(QMediaPlayer::Error error, const QString &errorString);

private:
    void setupUI();
    void setupConnections();
    void updatePlayPauseButton();
    void updateTimeLabel();
    void playCurrentItem();
    QString formatTime(qint64 milliseconds);
    
    // Qt 6 媒体播放核心组件
    QMediaPlayer *m_player;           // Qt 6: 播放器对象
    QAudioOutput *m_audioOutput;      // Qt 6: 新增音频输出对象
    QVideoWidget *m_videoWidget;      // 视频显示控件
    VideoProcessor *m_videoProcessor; // 视频帧处理器
    
    // UI 控件
    QPushButton *m_playPauseButton;
    QPushButton *m_stopButton;
    QPushButton *m_previousButton;
    QPushButton *m_nextButton;
    QPushButton *m_openFileButton;
    QPushButton *m_addToPlaylistButton;
    QPushButton *m_removeFromPlaylistButton;
    QPushButton *m_clearPlaylistButton;
    
    QSlider *m_positionSlider;
    QSlider *m_volumeSlider;
    
    QLabel *m_timeLabel;
    QLabel *m_statusLabel;
    QLabel *m_metadataLabel;
    
    // Qt 6: 播放列表需自行实现（QMediaPlaylist已移除）
    QListWidget *m_playlistWidget;
    QStringList m_playlist;
    int m_currentPlaylistIndex;
    
    bool m_isUserSeeking;
};

#endif // MAINWINDOW_H