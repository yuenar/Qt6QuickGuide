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

    // 实例化 C++ API 管理器
    MusicApiManager {
        id: apiManager

        // C++ API 发生错误时，可以显示给用户
        onErrorOccurred: function (errorMessage) {
            // <-- 修复 1: 使用 function(param)
            console.error("API Error:", errorMessage)
        }
    }

    // ----------------------------------------------------
    // QML 媒体播放器组件
    // ----------------------------------------------------
    MediaPlayer {
        id: mediaPlayer
        source: apiManager.currentPlayUrl

        audioOutput: AudioOutput {
            volume: window.volume
        }

        // 播放逻辑：当 C++ 成功更新 URL 后，自动播放
        onSourceChanged: {
            // <-- 修复 2: 检查 source.url 是否有效
            if (source && source.url && source.url.toString().length > 0) {
                mediaPlayer.play()
            }
        }

        onPlaybackStateChanged: {
            window.isPlaying = (playbackState === MediaPlayer.PlayingState)
            if (playbackState === MediaPlayer.StoppedState) {
                if (mediaPlayer.duration > 0
                        && mediaPlayer.position >= mediaPlayer.duration - 100) {
                    if (window.isRepeating) {
                        mediaPlayer.seek(0)
                        mediaPlayer.play()
                    } else if (!window.isShuffled) {
                        window.next()
                    }
                }
            }
        }

        onErrorOccurred: {
            console.error("MediaPlayer 错误:", errorString)
            apiManager.errorOccurred("MediaPlayer Error: " + errorString)
        }
    }

    // 当前播放的歌曲信息
    property var currentSong: {
        title: "夜曲"
        artist: "周杰伦"
        album: "十一月的萧邦"
        songMid: "002F44S90K5x7V"
        duration: "4:15"
    }

    // 播放状态
    property bool isPlaying: false
    property real progress: (mediaPlayer.duration > 0 && mediaPlayer.position
                             >= 0) ? mediaPlayer.position / mediaPlayer.duration : 0.0
    property bool isShuffled: false
    property bool isRepeating: false
    property real volume: 1.0

    // 播放列表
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

    // 自定义主题颜色
    readonly property color backgroundColor: "#121212"
    readonly property color primaryColor: "#1DB954"
    readonly property color secondaryColor: "#282828"
    readonly property color textColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B3B3B3"

    // 播放控制函数
    function play() {
        if (mediaPlayer.source.url.toString().length === 0) {
            apiManager.requestSongInfo(currentSong.songMid)
        } else {
            mediaPlayer.play()
        }
    }

    function pause() {
        mediaPlayer.pause()
    }

    function next() {
        var currentIndex = -1
        for (var i = 0; i < playlist.length; i++) {
            if (playlist[i].songMid === currentSong.songMid) {
                currentIndex = i
                break
            }
        }
        var nextIndex = (currentIndex + 1) % playlist.length
        currentSong = playlist[nextIndex]
        apiManager.requestSongInfo(currentSong.songMid)
        console.log("下一首:", currentSong.title)
    }

    function previous() {
        var currentIndex = -1
        for (var i = 0; i < playlist.length; i++) {
            if (playlist[i].songMid === currentSong.songMid) {
                currentIndex = i
                break
            }
        }
        var previousIndex = currentIndex > 0 ? currentIndex - 1 : playlist.length - 1
        currentSong = playlist[previousIndex]
        apiManager.requestSongInfo(currentSong.songMid)
        console.log("上一首:", currentSong.title)
    }

    function toggleShuffle() {
        isShuffled = !isShuffled
    }

    function toggleRepeat() {
        isRepeating = !isRepeating
        if (isRepeating) {
            mediaPlayer.loops = MediaPlayer.Infinite
        } else {
            mediaPlayer.loops = 1
        }
    }

    // 窗口背景
    Rectangle {
        anchors.fill: parent
        color: backgroundColor

        // 顶部导航栏
        RowLayout {
            id: topBar
            width: parent.width
            height: 56
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            spacing: 0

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

            IconButton {
                iconSource: "menu"
                color: textColor
                width: 24
                height: 24
                onClicked: console.log("打开菜单")
            }
        }

        // 专辑封面区域
        Item {
            id: coverArea
            width: parent.width
            height: parent.height - topBar.height - progressColumn.height - controlBar.height
            anchors.top: topBar.bottom

            // 专辑封面大图 (绑定 C++ 提供的封面 URL)
            Image {
                id: albumCover
                source: apiManager.currentCoverUrl
                width: parent.width * 0.8
                height: width
                anchors.centerIn: parent
                //radius: 12
                fillMode: Image.PreserveAspectCrop
                smooth: true

                // 封面旋转动画
                RotationAnimator on rotation {
                    running: isPlaying
                    from: 0
                    to: 360
                    duration: 30000
                    loops: Animation.Infinite
                }

                // 播放/暂停按钮的点击区域
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (isPlaying)
                            pause()
                        else
                            play()
                    }
                }

                // 播放/暂停图标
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

            // 唱针效果 - 使用简单的矩形替代图片
            Rectangle {
                width: 4
                height: 120
                color: "#888888"
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 20
                z: 10

                transformOrigin: Item.Top

                RotationAnimator on rotation {
                    running: true
                    from: isPlaying ? -15 : 0
                    to: isPlaying ? 0 : -15
                    duration: 200
                }
                
                // 唱针头部
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: "#666666"
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }

            // 歌曲标题和艺术家
            Column {
                anchors.top: albumCover.bottom
                anchors.topMargin: 30
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 8

                Text {
                    text: currentSong ? currentSong.title || "歌曲标题" : "歌曲标题"
                    color: textColor
                    font.pixelSize: 24
                    font.weight: Font.Bold
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: currentSong ? currentSong.artist || "艺术家" : "艺术家"
                    color: secondaryTextColor
                    font.pixelSize: 16
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }

        // 播放进度条和时间
        ColumnLayout {
            id: progressColumn
            width: parent.width * 0.9
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: controlBar.top
            anchors.bottomMargin: 16
            spacing: 8

            // 进度条
            Slider {
                id: progressSlider
                Layout.fillWidth: true
                from: 0
                to: mediaPlayer.duration
                value: mediaPlayer.position
                stepSize: 1000

                // 轨道颜色
                background: Rectangle {
                    implicitHeight: 4
                    //radius: 2
                    color: secondaryColor

                    Rectangle {
                        width: progressSlider.visualPosition * parent.width
                        height: parent.height
                        //radius: 2
                        color: primaryColor
                    }
                }

                // 滑块
                handle: Rectangle {
                    width: 14
                    height: 14
                    //radius: 7
                    color: primaryColor
                }

                onMoved: {
                    mediaPlayer.seek(value)
                }
            }

            // 时间显示
            RowLayout {
                Layout.fillWidth: true

                // 当前时间
                Text {
                    text: mediaPlayer.position > 0 ? Qt.formatTime(new Date(mediaPlayer.position), "m:ss") : "0:00"
                    color: secondaryTextColor
                    font.pixelSize: 12
                    Layout.alignment: Qt.AlignLeft
                }

                // 总时长
                Text {
                    text: mediaPlayer.duration > 0 ? Qt.formatTime(new Date(mediaPlayer.duration), "m:ss") : (currentSong ? currentSong.duration || "0:00" : "0:00")
                    color: secondaryTextColor
                    font.pixelSize: 12
                    Layout.alignment: Qt.AlignRight
                }
            }
        }

        // 主播放控制栏
        RowLayout {
            id: mainControls
            width: parent.width * 0.9
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: controlBar.top
            anchors.bottomMargin: 80
            spacing: 24

            // 随机播放按钮
            IconButton {
                iconSource: "shuffle"
                color: isShuffled ? primaryColor : secondaryTextColor
                iconSize: 24
                onClicked: toggleShuffle()
            }

            // 上一首
            IconButton {
                iconSource: "previous"
                color: textColor
                iconSize: 32
                onClicked: previous()
            }

            // 播放/暂停大按钮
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

            // 下一首
            IconButton {
                iconSource: "next"
                color: textColor
                iconSize: 32
                onClicked: next()
            }

            // 循环播放按钮
            IconButton {
                iconSource: "repeat"
                color: isRepeating ? primaryColor : secondaryTextColor
                iconSize: 24
                onClicked: toggleRepeat()
            }
        }

        // 底部播放信息条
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

                // 专辑封面小图 (绑定 C++ 提供的封面 URL)
                Image {
                    source: apiManager.currentCoverUrl
                    width: 48
                    height: 48
                    //radius: 4
                    fillMode: Image.PreserveAspectCrop
                }

                // 歌曲信息
                Column {
                    spacing: 4
                    Layout.fillWidth: true

                    Text {
                        text: currentSong ? currentSong.title || "歌曲标题" : "歌曲标题"
                        color: textColor
                        font.pixelSize: 14
                        font.weight: Font.Medium
                        elide: Text.ElideRight
                    }

                    Text {
                        text: currentSong ? currentSong.artist || "艺术家" : "艺术家"
                        color: secondaryTextColor
                        font.pixelSize: 12
                        elide: Text.ElideRight
                    }
                }

                // 右侧控制
                RowLayout {
                    spacing: 16

                    IconButton {
                        iconSource: "favorite"
                        color: secondaryTextColor
                        width: 20
                        height: 20
                        onClicked: console.log("收藏")
                    }

                    // 播放/暂停按钮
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

    // 在组件加载完成后，调用 C++ API 获取第一首歌的链接
    Component.onCompleted: {
        apiManager.requestSongInfo(currentSong.songMid)
    }
}
