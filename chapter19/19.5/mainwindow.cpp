#include "mainwindow.h"
#include "videoprocessor.h"
#include <QMessageBox>
#include <QFileInfo>
#include <QMediaMetaData>

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , m_player(nullptr)
    , m_audioOutput(nullptr)
    , m_videoWidget(nullptr)
    , m_videoProcessor(nullptr)
    , m_currentPlaylistIndex(-1)
    , m_isUserSeeking(false)
{
    setupUI();
    
    // Qt 6: 创建 QMediaPlayer 对象
    m_player = new QMediaPlayer(this);
    
    // Qt 6: 必须创建 QAudioOutput 并设置给播放器
    // 这是与 Qt 5 的重要区别！Qt 5 中音频输出是自动的
    m_audioOutput = new QAudioOutput(this);
    m_player->setAudioOutput(m_audioOutput);
    
    // 设置视频输出
    m_player->setVideoOutput(m_videoWidget);
    
    // 创建视频处理器（用于演示 Qt 6 的 QVideoSink 用法）
    m_videoProcessor = new VideoProcessor(this);
    m_videoProcessor->setPlayer(m_player);
    
    // 设置初始音量
    m_audioOutput->setVolume(0.5);
    m_volumeSlider->setValue(50);
    
    setupConnections();
}

MainWindow::~MainWindow()
{
}

void MainWindow::setupUI()
{
    // 创建中心窗口部件
    QWidget *centralWidget = new QWidget(this);
    setCentralWidget(centralWidget);
    
    // 创建主布局
    QVBoxLayout *mainLayout = new QVBoxLayout(centralWidget);
    
    // 创建视频显示区域
    m_videoWidget = new QVideoWidget;
    m_videoWidget->setMinimumHeight(300);
    mainLayout->addWidget(m_videoWidget, 3);
    
    // 创建水平布局容器（视频控制 + 播放列表）
    QHBoxLayout *contentLayout = new QHBoxLayout;
    mainLayout->addLayout(contentLayout, 2);
    
    // 左侧：控制区域
    QVBoxLayout *controlLayout = new QVBoxLayout;
    contentLayout->addLayout(controlLayout, 2);
    
    // 元数据显示
    m_metadataLabel = new QLabel("无媒体信息");
    m_metadataLabel->setWordWrap(true);
    m_metadataLabel->setMaximumHeight(60);
    controlLayout->addWidget(m_metadataLabel);
    
    // 时间和进度条
    m_timeLabel = new QLabel("00:00 / 00:00");
    controlLayout->addWidget(m_timeLabel);
    
    m_positionSlider = new QSlider(Qt::Horizontal);
    m_positionSlider->setRange(0, 0);
    controlLayout->addWidget(m_positionSlider);
    
    // 播放控制按钮
    QHBoxLayout *buttonLayout = new QHBoxLayout;
    controlLayout->addLayout(buttonLayout);
    
    m_openFileButton = new QPushButton("打开文件");
    buttonLayout->addWidget(m_openFileButton);
    
    m_previousButton = new QPushButton("上一个");
    buttonLayout->addWidget(m_previousButton);
    
    m_playPauseButton = new QPushButton;
    m_playPauseButton->setIcon(style()->standardIcon(QStyle::SP_MediaPlay));
    buttonLayout->addWidget(m_playPauseButton);
    
    m_stopButton = new QPushButton;
    m_stopButton->setIcon(style()->standardIcon(QStyle::SP_MediaStop));
    buttonLayout->addWidget(m_stopButton);
    
    m_nextButton = new QPushButton("下一个");
    buttonLayout->addWidget(m_nextButton);
    
    // 音量控制
    QHBoxLayout *volumeLayout = new QHBoxLayout;
    controlLayout->addLayout(volumeLayout);
    
    QLabel *volumeLabel = new QLabel("音量:");
    volumeLayout->addWidget(volumeLabel);
    
    m_volumeSlider = new QSlider(Qt::Horizontal);
    m_volumeSlider->setRange(0, 100);
    m_volumeSlider->setValue(50);
    volumeLayout->addWidget(m_volumeSlider);
    
    // 状态标签
    m_statusLabel = new QLabel("就绪");
    controlLayout->addWidget(m_statusLabel);
    
    controlLayout->addStretch();
    
    // 右侧：播放列表区域
    // Qt 6 注意: QMediaPlaylist 已被移除，需要自行实现播放列表功能
    QVBoxLayout *playlistLayout = new QVBoxLayout;
    contentLayout->addLayout(playlistLayout, 1);
    
    QLabel *playlistLabel = new QLabel("播放列表 (Qt6自实现):");
    playlistLayout->addWidget(playlistLabel);
    
    m_playlistWidget = new QListWidget;
    playlistLayout->addWidget(m_playlistWidget);
    
    // 播放列表控制按钮
    QHBoxLayout *playlistButtonLayout = new QHBoxLayout;
    playlistLayout->addLayout(playlistButtonLayout);
    
    m_addToPlaylistButton = new QPushButton("添加");
    playlistButtonLayout->addWidget(m_addToPlaylistButton);
    
    m_removeFromPlaylistButton = new QPushButton("移除");
    playlistButtonLayout->addWidget(m_removeFromPlaylistButton);
    
    m_clearPlaylistButton = new QPushButton("清空");
    playlistButtonLayout->addWidget(m_clearPlaylistButton);
}

void MainWindow::setupConnections()
{
    // Qt 6: 播放器信号连接
    connect(m_player, &QMediaPlayer::positionChanged, 
            this, &MainWindow::onPositionChanged);
    connect(m_player, &QMediaPlayer::durationChanged, 
            this, &MainWindow::onDurationChanged);
    connect(m_player, &QMediaPlayer::playbackStateChanged, 
            this, &MainWindow::onPlaybackStateChanged);
    connect(m_player, &QMediaPlayer::mediaStatusChanged, 
            this, &MainWindow::onMediaStatusChanged);
    
    // Qt 6: 元数据信号（使用新的方式）
    connect(m_player, &QMediaPlayer::metaDataChanged, 
            this, &MainWindow::onMetaDataChanged);
    
    // Qt 6: 错误处理
    connect(m_player, &QMediaPlayer::errorOccurred, 
            this, &MainWindow::onErrorOccurred);
    
    // UI 控件信号
    connect(m_playPauseButton, &QPushButton::clicked, 
            this, &MainWindow::onPlayPauseClicked);
    connect(m_stopButton, &QPushButton::clicked, 
            this, &MainWindow::onStopClicked);
    connect(m_openFileButton, &QPushButton::clicked, 
            this, &MainWindow::onOpenFileClicked);
    connect(m_previousButton, &QPushButton::clicked, 
            this, &MainWindow::onPreviousClicked);
    connect(m_nextButton, &QPushButton::clicked, 
            this, &MainWindow::onNextClicked);
    
    // 音量和进度条
    connect(m_volumeSlider, &QSlider::valueChanged, 
            this, &MainWindow::onVolumeChanged);
    connect(m_positionSlider, &QSlider::sliderPressed, [this]() {
        m_isUserSeeking = true;
    });
    connect(m_positionSlider, &QSlider::sliderReleased, [this]() {
        m_isUserSeeking = false;
        onSeek(m_positionSlider->value());
    });
    
    // 播放列表信号
    connect(m_playlistWidget, &QListWidget::itemDoubleClicked, 
            this, &MainWindow::onPlaylistItemDoubleClicked);
    connect(m_addToPlaylistButton, &QPushButton::clicked, 
            this, &MainWindow::onAddToPlaylistClicked);
    connect(m_removeFromPlaylistButton, &QPushButton::clicked, 
            this, &MainWindow::onRemoveFromPlaylistClicked);
    connect(m_clearPlaylistButton, &QPushButton::clicked, 
            this, &MainWindow::onClearPlaylistClicked);
}

void MainWindow::onPlayPauseClicked()
{
    if (m_player->playbackState() == QMediaPlayer::PlayingState) {
        m_player->pause();
    } else {
        m_player->play();
    }
}

void MainWindow::onStopClicked()
{
    m_player->stop();
}

void MainWindow::onOpenFileClicked()
{
    QString fileName = QFileDialog::getOpenFileName(
        this,
        "选择媒体文件",
        "",
        "媒体文件 (*.mp4 *.avi *.mkv *.mp3 *.wav *.flac);;所有文件 (*.*)"
    );
    
    if (!fileName.isEmpty()) {
        // Qt 6: 使用 setSource() 替代 Qt 5 的 setMedia()
        // 这是一个重要的 API 变化！
        m_player->setSource(QUrl::fromLocalFile(fileName));
        m_statusLabel->setText("已加载: " + QFileInfo(fileName).fileName());
        m_player->play();
    }
}

void MainWindow::onVolumeChanged(int volume)
{
    // Qt 6: 通过 QAudioOutput 设置音量
    // Qt 5 是直接在 QMediaPlayer 上设置
    m_audioOutput->setVolume(volume / 100.0);
}

void MainWindow::onPositionChanged(qint64 position)
{
    if (!m_isUserSeeking) {
        m_positionSlider->setValue(position);
    }
    updateTimeLabel();
}

void MainWindow::onDurationChanged(qint64 duration)
{
    m_positionSlider->setRange(0, duration);
    updateTimeLabel();
}

void MainWindow::onSeek(int position)
{
    m_player->setPosition(position);
}

void MainWindow::onPlaylistItemDoubleClicked(QListWidgetItem *item)
{
    m_currentPlaylistIndex = m_playlistWidget->row(item);
    playCurrentItem();
}

void MainWindow::onAddToPlaylistClicked()
{
    QStringList fileNames = QFileDialog::getOpenFileNames(
        this,
        "添加到播放列表",
        "",
        "媒体文件 (*.mp4 *.avi *.mkv *.mp3 *.wav *.flac);;所有文件 (*.*)"
    );
    
    for (const QString &fileName : fileNames) {
        m_playlist.append(fileName);
        QFileInfo fileInfo(fileName);
        m_playlistWidget->addItem(fileInfo.fileName());
    }
}

void MainWindow::onRemoveFromPlaylistClicked()
{
    int currentRow = m_playlistWidget->currentRow();
    if (currentRow >= 0) {
        m_playlist.removeAt(currentRow);
        delete m_playlistWidget->takeItem(currentRow);
        
        // 调整当前播放索引
        if (m_currentPlaylistIndex == currentRow) {
            m_currentPlaylistIndex = -1;
        } else if (m_currentPlaylistIndex > currentRow) {
            m_currentPlaylistIndex--;
        }
    }
}

void MainWindow::onClearPlaylistClicked()
{
    m_playlist.clear();
    m_playlistWidget->clear();
    m_currentPlaylistIndex = -1;
}

void MainWindow::onNextClicked()
{
    if (m_playlist.isEmpty()) {
        return;
    }
    
    m_currentPlaylistIndex = (m_currentPlaylistIndex + 1) % m_playlist.size();
    playCurrentItem();
}

void MainWindow::onPreviousClicked()
{
    if (m_playlist.isEmpty()) {
        return;
    }
    
    m_currentPlaylistIndex--;
    if (m_currentPlaylistIndex < 0) {
        m_currentPlaylistIndex = m_playlist.size() - 1;
    }
    playCurrentItem();
}

void MainWindow::onMetaDataChanged()
{
    // Qt 6: 使用枚举键访问元数据，而不是字符串键
    // 这是与 Qt 5 的重要区别！
    
    QString metaInfo;
    
    // Qt 6 方式: metaData(QMediaMetaData::Title)
    // Qt 5 方式: metaData("Title")
    QVariant title = m_player->metaData().value(QMediaMetaData::Title);
    if (title.isValid()) {
        metaInfo += "标题: " + title.toString() + "\n";
    }
    
    QVariant artist = m_player->metaData().value(QMediaMetaData::ContributingArtist);
    if (artist.isValid()) {
        metaInfo += "艺术家: " + artist.toString() + "\n";
    }
    
    QVariant album = m_player->metaData().value(QMediaMetaData::AlbumTitle);
    if (album.isValid()) {
        metaInfo += "专辑: " + album.toString();
    }
    
    if (metaInfo.isEmpty()) {
        m_metadataLabel->setText("无元数据信息");
    } else {
        m_metadataLabel->setText(metaInfo);
    }
}

void MainWindow::onPlaybackStateChanged(QMediaPlayer::PlaybackState state)
{
    updatePlayPauseButton();
    
    switch (state) {
    case QMediaPlayer::PlayingState:
        m_statusLabel->setText("播放中");
        break;
    case QMediaPlayer::PausedState:
        m_statusLabel->setText("已暂停");
        break;
    case QMediaPlayer::StoppedState:
        m_statusLabel->setText("已停止");
        break;
    }
}

void MainWindow::onMediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    switch (status) {
    case QMediaPlayer::EndOfMedia:
        // 自动播放下一个
        if (!m_playlist.isEmpty() && m_currentPlaylistIndex >= 0) {
            onNextClicked();
        }
        break;
    case QMediaPlayer::LoadingMedia:
        m_statusLabel->setText("加载中...");
        break;
    case QMediaPlayer::LoadedMedia:
        m_statusLabel->setText("加载完成");
        break;
    case QMediaPlayer::BufferingMedia:
        m_statusLabel->setText("缓冲中...");
        break;
    default:
        break;
    }
}

void MainWindow::onErrorOccurred(QMediaPlayer::Error error, const QString &errorString)
{
    QString errorMessage;
    switch (error) {
    case QMediaPlayer::NoError:
        return;
    case QMediaPlayer::ResourceError:
        errorMessage = "资源错误: " + errorString;
        break;
    case QMediaPlayer::FormatError:
        errorMessage = "格式错误: " + errorString;
        break;
    case QMediaPlayer::NetworkError:
        errorMessage = "网络错误: " + errorString;
        break;
    case QMediaPlayer::AccessDeniedError:
        errorMessage = "访问被拒绝: " + errorString;
        break;
    }
    
    QMessageBox::critical(this, "播放器错误", errorMessage);
    m_statusLabel->setText("错误: " + errorString);
}

void MainWindow::updatePlayPauseButton()
{
    if (m_player->playbackState() == QMediaPlayer::PlayingState) {
        m_playPauseButton->setIcon(style()->standardIcon(QStyle::SP_MediaPause));
    } else {
        m_playPauseButton->setIcon(style()->standardIcon(QStyle::SP_MediaPlay));
    }
}

void MainWindow::updateTimeLabel()
{
    qint64 position = m_player->position();
    qint64 duration = m_player->duration();
    
    m_timeLabel->setText(formatTime(position) + " / " + formatTime(duration));
}

void MainWindow::playCurrentItem()
{
    if (m_currentPlaylistIndex >= 0 && m_currentPlaylistIndex < m_playlist.size()) {
        QString filePath = m_playlist[m_currentPlaylistIndex];
        
        // Qt 6: setSource() 替代 setMedia()
        m_player->setSource(QUrl::fromLocalFile(filePath));
        m_player->play();
        
        // 高亮当前播放项
        m_playlistWidget->setCurrentRow(m_currentPlaylistIndex);
        
        m_statusLabel->setText("正在播放: " + QFileInfo(filePath).fileName());
    }
}

QString MainWindow::formatTime(qint64 milliseconds)
{
    qint64 seconds = milliseconds / 1000;
    qint64 minutes = seconds / 60;
    seconds = seconds % 60;
    
    return QString("%1:%2")
        .arg(minutes, 2, 10, QChar('0'))
        .arg(seconds, 2, 10, QChar('0'));
}