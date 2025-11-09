/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   网络音乐播放器主界面
 * 文件名:     main.qml
 * 模块功能:  
 * 			- 提供完整的音乐播放器界面
 * 			- 集成网络音乐API和媒体播放功能
 * 			- 支持播放控制、进度显示、播放列表管理
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-07
 * 版本号:     V1.0.0
 * 说明:      展示QML与C++集成的网络音乐播放器应用
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-07
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia
import Chapter14.MusicApi 1.0

ApplicationWindow {
    id: window
    visible: true
    width: 540
    height: 960
    title: "网络音乐播放器"

    // C++ API管理器实例 - 处理网络音乐API调用
    MusicApiManager {
        id: apiManager

        // API错误处理 - 当C++端发生错误时的回调
        onErrorOccurred: function (errorMessage) {
            console.error("API Error:", errorMessage)
        }
    }

    // QML媒体播放器组件 - 负责音频播放功能
    MediaPlayer {
        id: mediaPlayer
        source: apiManager.currentPlayUrl  // 绑定C++提供的播放URL

        // 音频输出配置
        audioOutput: AudioOutput {
            volume: window.volume
        }

        // 播放源变化处理 - 当C++成功获取播放URL后自动播放
        onSourceChanged: {
            if (source && source.url && source.url.toString().length > 0) {
                mediaPlayer.play()
            }
        }

        // 播放状态变化处理
        onPlaybackStateChanged: {
            window.isPlaying = (playbackState === MediaPlayer.PlayingState)
            
            // 处理播放结束逻辑
            if (playbackState === MediaPlayer.StoppedState) {
                if (mediaPlayer.duration > 0
                        && mediaPlayer.position >= mediaPlayer.duration - 100) {
                    if (window.isRepeating) {
                        // 重复播放模式
                        mediaPlayer.seek(0)
                        mediaPlayer.play()
                    } else if (!window.isShuffled) {
                        // 顺序播放下一首
                        window.next()
                    }
                }
            }
        }

        // 播放错误处理
        onErrorOccurred: {
            console.error("MediaPlayer 错误:", errorString)
            apiManager.errorOccurred("MediaPlayer Error: " + errorString)
        }
    }

    // 当前播放歌曲信息
    property var currentSong: {
        title: "夜曲"
        artist: "周杰伦"
        album: "十一月的萧邦"
        songMid: "002F44S90K5x7V"
        duration: "4:15"
    }

    // 播放器状态属性
    property bool isPlaying: false                    // 播放状态
    property real progress: (mediaPlayer.duration > 0 && mediaPlayer.position >= 0) 
                           ? mediaPlayer.position / mediaPlayer.duration : 0.0  // 播放进度
    property bool isShuffled: false                   // 随机播放状态
    property bool isRepeating: false                  // 重复播放状态
    property real volume: 1.0                         // 音量大小

    // 播放列表数据 - 包含多首歌曲信息
    property var playlist: [{
            "title": "夜曲",
            "artist": "周杰伦",
            "songMid": "002F44S90K5x7V",
            "duration": "4:15"
        }, {
            "title": "青花瓷",
            "artist": "周杰伦",
            "songMid": "001K8sR11Y8l8C",
            "duration": "3:58"
        }, {
            "title": "稻香",
            "artist": "周杰伦",
            "songMid": "0015LzU52H5T6M",
            "duration": "3:40"
        }, {
            "title": "七里香",
            "artist": "周杰伦",
            "songMid": "000J4N1r2y5F9L",
            "duration": "4:02"
        }, {
            "title": "告白气球",
            "artist": "周杰伦",
            "songMid": "003wFq973n67rF",
            "duration": "3:35"
        }]

    // 应用主题颜色定义 - 深色主题配色方案
    readonly property color backgroundColor: "#121212"      // 主背景色
    readonly property color primaryColor: "#1DB954"        // 主要强调色（绿色）
    readonly property color secondaryColor: "#282828"      // 次要背景色
    readonly property color textColor: "#FFFFFF"           // 主要文本色
    readonly property color secondaryTextColor: "#B3B3B3"  // 次要文本色

    // 播放控制函数集合
    
    // 播放函数 - 开始播放当前歌曲
    function play() {
        if (mediaPlayer.source.url.toString().length === 0) {
            // 如果没有播放源，请求获取歌曲信息
            apiManager.requestSongInfo(currentSong.songMid)
        } else {
            mediaPlayer.play()
        }
    }

    // 暂停函数
    function pause() {
        mediaPlayer.pause()
    }

    // 下一首函数 - 切换到播放列表中的下一首歌曲
    function next() {
        var currentIndex = -1
        // 查找当前歌曲在播放列表中的索引
        for (var i = 0; i < playlist.length; i++) {
            if (playlist[i].songMid === currentSong.songMid) {
                currentIndex = i
                break
            }
        }
        // 计算下一首歌曲索引（循环到开头）
        var nextIndex = (currentIndex + 1) % playlist.length
        currentSong = playlist[nextIndex]
        apiManager.requestSongInfo(currentSong.songMid)
        console.log("下一首:", currentSong.title)
    }

    // 上一首函数 - 切换到播放列表中的上一首歌曲
    function previous() {
        var currentIndex = -1
        // 查找当前歌曲在播放列表中的索引
        for (var i = 0; i < playlist.length; i++) {
            if (playlist[i].songMid === currentSong.songMid) {
                currentIndex = i
                break
            }
        }
        // 计算上一首歌曲索引（循环到末尾）
        var previousIndex = currentIndex > 0 ? currentIndex - 1 : playlist.length - 1
        currentSong = playlist[previousIndex]
        apiManager.requestSongInfo(currentSong.songMid)
        console.log("上一首:", currentSong.title)
    }

    // 切换随机播放模式
    function toggleShuffle() {
        isShuffled = !isShuffled
    }

    // 切换重复播放模式
    function toggleRepeat() {
        isRepeating = !isRepeating
        if (isRepeating) {
            mediaPlayer.loops = MediaPlayer.Infinite
        } else {
            mediaPlayer.loops = 1
        }
    }

    // 主界面背景容器
    Rectangle {
        anchors.fill: parent
        color: backgroundColor

        // 顶部导航栏 - 显示专辑信息和菜单按钮
        RowLayout {
            id: topBar
            width: parent.width
            height: 56
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            spacing: 0

            // 专辑标题区域
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "transparent"

                Text {
                    anchors.centerIn: parent
                    text: currentSong ? currentSong.album || "专辑" : "专辑"
                    color: textColor
                    font.pixelSize: 16
                    font.weight: Font.Medium
                }
            }

            // 菜单按钮
            IconButton {
                iconSource: "menu"
                color: textColor
                width: 24
                height: 24
                onClicked: console.log("打开菜单")
            }
        }

        // 专辑封面展示区域 - 主要视觉焦点
        Item {
            id: coverArea
            width: parent.width
            height: parent.height - topBar.height - progressColumn.height - controlBar.height
            anchors.top: topBar.bottom

            // 专辑封面图片 - 绑定C++提供的封面URL
            Image {
                id: albumCover
                source: apiManager.currentCoverUrl
                width: parent.width * 0.8
                height: width
                anchors.centerIn: parent
                fillMode: Image.PreserveAspectCrop
                smooth: true

                // 播放时的旋转动画效果
                RotationAnimator on rotation {
                    running: isPlaying
                    from: 0
                    to: 360
                    duration: 30000                // 30秒转一圈
                    loops: Animation.Infinite
                }

                // 封面点击区域 - 点击播放/暂停
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (isPlaying)
                            pause()
                        else
                            play()
                    }
                }

                // 中央播放/暂停按钮
                IconButton {
                    iconSource: isPlaying ? "pause_big" : "play_big"
                    color: textColor
                    iconSize: 48
                    anchors.centerIn: parent
                    visible: albumCover.status === Image.Ready
                    onClicked: {
                        if (isPlaying)
                            pause()
                        else
                            play()
                    }
                }
            }

            // 唱针效果模拟 - 简单的视觉装饰
            Rectangle {
                width: 4
                height: 120
                color: "#888888"
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 20
                z: 10

                transformOrigin: Item.Top

                // 唱针摆动动画
                RotationAnimator on rotation {
                    running: true
                    from: isPlaying ? -15 : 0
                    to: isPlaying ? 0 : -15
                    duration: 200
                }
                
                // 唱针头部装饰
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: "#666666"
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }

            // 歌曲信息显示区域
            Column {
                anchors.top: albumCover.bottom
                anchors.topMargin: 30
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 8

                // 歌曲标题
                Text {
                    text: currentSong ? currentSong.title || "歌曲标题" : "歌曲标题"
                    color: textColor
                    font.pixelSize: 24
                    font.weight: Font.Bold
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                // 艺术家名称
                Text {
                    text: currentSong ? currentSong.artist || "艺术家" : "艺术家"
                    color: secondaryTextColor
                    font.pixelSize: 16
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }

        // 播放进度和时间显示区域
        ColumnLayout {
            id: progressColumn
            width: parent.width * 0.9
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: controlBar.top
            anchors.bottomMargin: 16
            spacing: 8

            // 播放进度滑块
            Slider {
                id: progressSlider
                Layout.fillWidth: true
                from: 0
                to: mediaPlayer.duration
                value: mediaPlayer.position
                stepSize: 1000                    // 1秒步进

                // 进度条背景样式
                background: Rectangle {
                    implicitHeight: 4
                    color: secondaryColor

                    // 已播放部分的进度条
                    Rectangle {
                        width: progressSlider.visualPosition * parent.width
                        height: parent.height
                        color: primaryColor
                    }
                }

                // 进度滑块样式
                handle: Rectangle {
                    width: 14
                    height: 14
                    color: primaryColor
                }

                // 拖拽进度条时跳转播放位置
                onMoved: {
                    mediaPlayer.seek(value)
                }
            }

            // 时间信息显示行
            RowLayout {
                Layout.fillWidth: true

                // 当前播放时间
                Text {
                    text: mediaPlayer.position > 0 ? Qt.formatTime(new Date(mediaPlayer.position), "m:ss") : "0:00"
                    color: secondaryTextColor
                    font.pixelSize: 12
                    Layout.alignment: Qt.AlignLeft
                }

                // 歌曲总时长
                Text {
                    text: mediaPlayer.duration > 0 ? Qt.formatTime(new Date(mediaPlayer.duration), "m:ss") : (currentSong ? currentSong.duration || "0:00" : "0:00")
                    color: secondaryTextColor
                    font.pixelSize: 12
                    Layout.alignment: Qt.AlignRight
                }
            }
        }

        // 主播放控制按钮区域
        RowLayout {
            id: mainControls
            width: parent.width * 0.9
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: controlBar.top
            anchors.bottomMargin: 80
            spacing: 24

            // 随机播放切换按钮
            IconButton {
                iconSource: "shuffle"
                color: isShuffled ? primaryColor : secondaryTextColor  // 激活时显示主色调
                iconSize: 24
                onClicked: toggleShuffle()
            }

            // 上一首按钮
            IconButton {
                iconSource: "previous"
                color: textColor
                iconSize: 32
                onClicked: previous()
            }

            // 主播放/暂停按钮 - 最大最显眼
            IconButton {
                iconSource: isPlaying ? "pause_circle" : "play_circle"
                color: primaryColor
                iconSize: 64
                onClicked: {
                    if (isPlaying)
                        pause()
                    else
                        play()
                }
            }

            // 下一首按钮
            IconButton {
                iconSource: "next"
                color: textColor
                iconSize: 32
                onClicked: next()
            }

            // 循环播放切换按钮
            IconButton {
                iconSource: "repeat"
                color: isRepeating ? primaryColor : secondaryTextColor  // 激活时显示主色调
                iconSize: 24
                onClicked: toggleRepeat()
            }
        }

        // 底部播放信息栏 - 显示当前播放歌曲的简要信息
        Rectangle {
            id: controlBar
            width: parent.width
            height: 60
            anchors.bottom: parent.bottom
            color: secondaryColor

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                spacing: 12

                // 小尺寸专辑封面 - 绑定C++提供的封面URL
                Image {
                    source: apiManager.currentCoverUrl
                    width: 48
                    height: 48
                    fillMode: Image.PreserveAspectCrop
                }

                // 歌曲基本信息显示
                Column {
                    spacing: 4
                    Layout.fillWidth: true

                    // 歌曲标题
                    Text {
                        text: currentSong ? currentSong.title || "歌曲标题" : "歌曲标题"
                        color: textColor
                        font.pixelSize: 14
                        font.weight: Font.Medium
                        elide: Text.ElideRight          // 文本过长时省略
                    }

                    // 艺术家名称
                    Text {
                        text: currentSong ? currentSong.artist || "艺术家" : "艺术家"
                        color: secondaryTextColor
                        font.pixelSize: 12
                        elide: Text.ElideRight
                    }
                }

                // 右侧快捷控制按钮
                RowLayout {
                    spacing: 16

                    // 收藏按钮
                    IconButton {
                        iconSource: "favorite"
                        color: secondaryTextColor
                        width: 20
                        height: 20
                        onClicked: console.log("收藏")
                    }

                    // 小尺寸播放/暂停按钮
                    IconButton {
                        iconSource: isPlaying ? "pause_small" : "play_small"
                        color: textColor
                        width: 24
                        height: 24
                        onClicked: {
                            if (isPlaying)
                                pause()
                            else
                                play()
                        }
                    }
                }
            }
        }
    }

    // 组件初始化完成后的处理 - 自动加载第一首歌曲
    Component.onCompleted: {
        apiManager.requestSongInfo(currentSong.songMid)
    }
}
