# Qt6 多媒体播放器 - Qt5 到 Qt6 迁移示例

这是一个完整的 Qt6 多媒体播放器项目，展示了从 Qt5 到 Qt6 的关键迁移要点。

## 项目结构

```
Qt6MediaPlayer/
├── CMakeLists.txt          # CMake 构建配置
├── main.cpp                # 程序入口
├── mainwindow.h            # 主窗口头文件
├── mainwindow.cpp          # 主窗口实现
├── videoprocessor.h        # 视频处理器头文件
├── videoprocessor.cpp      # 视频处理器实现
└── README.md               # 本文件
```

## Qt5 到 Qt6 的关键变化（已在代码中体现）

### 1. 构建系统变化

**Qt5:**
```cmake
find_package(Qt5 COMPONENTS Multimedia REQUIRED)
```

**Qt6:**
```cmake
find_package(Qt6 COMPONENTS Multimedia MultimediaWidgets REQUIRED)
```

### 2. 音频输出 (mainwindow.cpp)

**Qt5:**
```cpp
QMediaPlayer *player = new QMediaPlayer;
// 音频输出是自动的
```

**Qt6:**
```cpp
QMediaPlayer *player = new QMediaPlayer;
QAudioOutput *audioOutput = new QAudioOutput;  // 必须显式创建
player->setAudioOutput(audioOutput);           // 并设置给播放器
```

### 3. 设置媒体源 (mainwindow.cpp)

**Qt5:**
```cpp
player->setMedia(QUrl("file.mp3"));
```

**Qt6:**
```cpp
player->setSource(QUrl("file.mp3"));  // setMedia() 改为 setSource()
```

### 4. 播放列表功能 (mainwindow.h/cpp)

**Qt5:**
```cpp
QMediaPlaylist *playlist = new QMediaPlaylist;
playlist->addMedia(QUrl("file1.mp3"));
playlist->addMedia(QUrl("file2.mp3"));
player->setPlaylist(playlist);
```

**Qt6:**
```cpp
// QMediaPlaylist 已被移除，需要自行实现
QStringList m_playlist;  // 使用 QStringList 存储
int m_currentPlaylistIndex;
// 实现上一个/下一个逻辑
```

### 5. 元数据访问 (mainwindow.cpp)

**Qt5:**
```cpp
QVariant title = player->metaData("Title");      // 字符串键
QVariant album = player->metaData("Album");
```

**Qt6:**
```cpp
// 使用枚举键
QVariant title = player->metaData().value(QMediaMetaData::Title);
QVariant album = player->metaData().value(QMediaMetaData::AlbumTitle);
```

### 6. 视频帧处理 (videoprocessor.h/cpp)

**Qt5:**
```cpp
class VideoProcessor : public QAbstractVideoSurface {
    bool present(const QVideoFrame &frame) override {
        // 处理视频帧
        return true;
    }
};
```

**Qt6:**
```cpp
class VideoProcessor : public QObject {
    VideoProcessor() {
        m_videoSink = new QVideoSink(this);
        connect(m_videoSink, &QVideoSink::videoFrameChanged,
                this, &VideoProcessor::processVideoFrame);
    }
    
    void processVideoFrame(const QVideoFrame &frame) {
        // 处理视频帧
    }
};
```

## 编译步骤

### 前置要求
- Qt 6.2 或更高版本
- CMake 3.16 或更高版本
- C++17 编译器

### Linux/macOS

```bash
mkdir build
cd build
cmake ..
cmake --build .
./Qt6MediaPlayer
```

### Windows

```bash
mkdir build
cd build
cmake -G "Visual Studio 17 2022" ..
cmake --build . --config Release
.\Release\Qt6MediaPlayer.exe
```

或使用 Qt Creator:
1. 打开 CMakeLists.txt
2. 配置项目
3. 构建并运行

## 功能特性

### 已实现功能
- ✅ 播放本地音频/视频文件
- ✅ 播放控制（播放、暂停、停止）
- ✅ 进度条和拖拽定位
- ✅ 音量控制
- ✅ 自定义播放列表（Qt6方式）
- ✅ 元数据显示（标题、艺术家、专辑）
- ✅ 自动播放下一曲
- ✅ 视频帧处理器示例（QVideoSink）
- ✅ 错误处理和状态显示

### 支持的格式
- 视频: MP4, AVI, MKV
- 音频: MP3, WAV, FLAC

（具体支持取决于系统的多媒体后端）

## 平台依赖

Qt6 的多媒体后端在编译时确定：
- **Linux**: GStreamer
- **Windows**: Windows Media Foundation (WMF)
- **macOS/iOS**: AVFoundation
- **Android**: Android 多媒体 API

## 注意事项

1. **视频帧处理**: 为了性能考虑，VideoProcessor 中的帧处理默认未启用。如需启用，请在 `videoprocessor.cpp` 中取消相关注释。

2. **播放列表**: Qt6 移除了 QMediaPlaylist，本项目使用 QStringList 和自定义逻辑实现播放列表功能。

3. **元数据**: 只显示跨平台支持的元数据字段（标题、艺术家、专辑）。

4. **权限**: 在 macOS 和移动平台上，可能需要额外配置权限才能访问媒体文件。

## 学习要点

本项目展示了以下 Qt6 迁移要点：

1. ✅ 音频输出必须显式创建 (QAudioOutput)
2. ✅ setMedia() 改为 setSource()
3. ✅ 播放列表功能需自行实现
4. ✅ 元数据使用枚举键而非字符串键
5. ✅ QVideoSink 替代 QAbstractVideoSurface
6. ✅ 构建配置需包含 MultimediaWidgets

## 参考文档

- Qt6 多媒体模块官方文档: https://doc.qt.io/qt-6/qtmultimedia-index.html
- Qt5 到 Qt6 迁移指南: https://doc.qt.io/qt-6/portingguide.html

## 许可证

本项目仅供学习和演示使用。

## 常见问题

**Q: 为什么没有声音？**  
A: 确保创建了 QAudioOutput 并设置给了播放器。这是 Qt6 的新要求。

**Q: 播放列表功能在哪里？**  
A: Qt6 移除了 QMediaPlaylist，本项目在右侧实现了自定义播放列表。

**Q: 如何处理视频帧？**  
A: 查看 VideoProcessor 类，它展示了使用 QVideoSink 的方法。

**Q: 元数据为什么显示"无元数据信息"？**  
A: 并非所有媒体文件都包含元数据。尝试使用包含 ID3 标签的 MP3 文件。