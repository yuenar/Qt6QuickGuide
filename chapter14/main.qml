import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 450
    height: 900
    title: "音乐播放器"

    // 当前播放的歌曲信息
    property var currentSong: {
        title: "夜曲"
        artist: "周杰伦"
        album: "十一月的萧邦"
        duration: "4:15"
        cover: "qrc:/album1.jpg"
    }

    // 播放状态
    property bool isPlaying: false
    property real progress: 0.25 // 播放进度
    property bool isShuffled: false
    property bool isRepeating: false

    // 播放列表
    property var playlist: [{
            "title": "夜曲",
            "artist": "周杰伦",
            "duration": "4:15",
            "cover": "qrc:/album1.jpg"
        }, {
            "title": "青花瓷",
            "artist": "周杰伦",
            "duration": "3:58",
            "cover": "qrc:/album2.jpg"
        }, {
            "title": "稻香",
            "artist": "周杰伦",
            "duration": "3:40",
            "cover": "qrc:/album3.jpg"
        }, {
            "title": "七里香",
            "artist": "周杰伦",
            "duration": "4:02",
            "cover": "qrc:/album4.jpg"
        }, {
            "title": "告白气球",
            "artist": "周杰伦",
            "duration": "3:35",
            "cover": "qrc:/album5.jpg"
        }]

    // 自定义主题颜色
    property color primaryColor: "#1DB954"
    property color backgroundColor: "#121212"
    property color surfaceColor: "#181818"
    property color textColor: "#FFFFFF"
    property color secondaryTextColor: "#B3B3B3"

    // 播放控制函数
    function play() {
        isPlaying = true
        console.log("开始播放:", currentSong.title || "未知歌曲")
    }

    function pause() {
        isPlaying = false
        console.log("暂停播放")
    }

    function next() {
        var currentIndex = playlist.indexOf(currentSong)
        if (currentIndex < playlist.length - 1) {
            currentSong = playlist[currentIndex + 1]
            progress = 0
            play()
        }
        console.log("下一首")
    }

    function previous() {
        var currentIndex = playlist.indexOf(currentSong)
        if (currentIndex > 0) {
            currentSong = playlist[currentIndex - 1]
            progress = 0
            play()
        }
        console.log("上一首")
    }

    function toggleShuffle() {
        isShuffled = !isShuffled
        console.log("随机播放:", isShuffled)
    }

    function toggleRepeat() {
        isRepeating = !isRepeating
        console.log("循环播放:", isRepeating)
    }

    // 窗口背景
    Rectangle {
        anchors.fill: parent
        color: backgroundColor
    }

    // 顶部导航栏
    Rectangle {
        id: topBar
        width: parent.width
        height: 60
        color: "transparent"

        RowLayout {
            anchors.fill: parent
            anchors.margins: 16

            // 返回按钮
            IconButton {
                iconSource: "qrc:/back.png"
                color: textColor
                iconSize: 30
                onClicked: console.log("返回")
            }

            Item {
                Layout.fillWidth: true
            }

            // 标题
            Text {
                text: "播放中"
                color: textColor
                font.pixelSize: 18
                font.weight: Font.Medium
                verticalAlignment: Text.AlignVCenter
            }

            Item {
                Layout.fillWidth: true
            }

            // 更多按钮
            IconButton {
                iconSource: "qrc:/more.png"
                color: textColor
                iconSize: 24
                onClicked: console.log("更多选项")
            }
        }
    }

    // 专辑封面
    Rectangle {
        id: albumCoverContainer
        width: 300
        height: 300
        radius: 12
        color: "transparent"
        anchors.centerIn: parent
        anchors.top: topBar.bottom
        anchors.topMargin: 40

        Rectangle {
            id: albumCover
            anchors.fill: parent
            color: "#333"
            radius: 12

            Rectangle {
                anchors.fill: parent
                color: "black"
                opacity: 0.3
                visible: !isPlaying
                radius: parent.radius
            }

            // 播放图标
            IconButton {
                iconSource: isPlaying ? "qrc:/pause.png" : "qrc:/play.png"
                color: "white"
                iconSize: 60
                anchors.centerIn: parent
                visible: !mouseArea.pressed

                onClicked: {
                    if (isPlaying)
                        pause()
                    else
                        play()
                }
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                onPressed: {
                    albumCover.scale = 0.95
                    playIcon.opacity = 0.7
                }
                onReleased: {
                    albumCover.scale = 1.0
                    playIcon.opacity = 1.0
                    if (isPlaying)
                        pause()
                    else
                        play()
                }
            }

            IconButton {
                id: playIcon
                iconSource: isPlaying ? "qrc:/pause.png" : "qrc:/play.png"
                color: "white"
                iconSize: 60
                anchors.centerIn: parent
                opacity: 0
            }
        }

        // 唱针效果
        Rectangle {
            width: 40
            height: 200
            color: "#666"
            rotation: -30
            anchors.top: parent.top
            anchors.topMargin: -20
            anchors.left: parent.left
            anchors.leftMargin: -20
            radius: 4

            Rectangle {
                width: 8
                height: 8
                radius: 4
                color: "#999"
                anchors.top: parent.bottom
                anchors.topMargin: -4
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    // 歌曲信息
    Column {
        id: songInfo
        spacing: 8
        anchors.top: albumCoverContainer.bottom
        anchors.topMargin: 30
        anchors.horizontalCenter: parent.horizontalCenter

        Text {
            text: currentSong.title || ""
            color: textColor
            font.pixelSize: 24
            font.weight: Font.Bold
            horizontalAlignment: Text.AlignHCenter
        }

        Text {
            text: (currentSong.artist || "") + " • " + (currentSong.album || "")
            color: secondaryTextColor
            font.pixelSize: 14
            horizontalAlignment: Text.AlignHCenter
        }
    }

    // 进度条
    RowLayout {
        id: progressRow
        spacing: 16
        anchors.top: songInfo.bottom
        anchors.topMargin: 30
        anchors.horizontalCenter: parent.horizontalCenter

        Text {
            text: "1:12"
            color: secondaryTextColor
            font.pixelSize: 12
            verticalAlignment: Text.AlignVCenter
        }

        Rectangle {
            id: progressSlider
            width: 200
            height: 4
            color: "#333"
            radius: 2

            Rectangle {
                width: parent.width * progress
                height: parent.height
                color: primaryColor
                radius: parent.radius
            }

            Rectangle {
                width: 16
                height: 16
                radius: 8
                color: primaryColor
                border.color: "white"
                border.width: 2
                x: (parent.width - width) * progress
                y: (parent.height - height) / 2
            }

            MouseArea {
                anchors.fill: parent
                onClicked: function (mouse) {
                    progress = mouse.x / width
                    console.log("进度:", progress)
                }
            }
        }

        Text {
            text: currentSong.duration || ""
            color: secondaryTextColor
            font.pixelSize: 12
            verticalAlignment: Text.AlignVCenter
        }
    }

    // 播放控制按钮
    RowLayout {
        spacing: 40
        anchors.top: progressRow.bottom
        anchors.topMargin: 40
        anchors.horizontalCenter: parent.horizontalCenter

        // 随机播放
        IconButton {
            iconSource: "qrc:/shuffle.png"
            color: isShuffled ? primaryColor : secondaryTextColor
            iconSize: 24
            onClicked: toggleShuffle()
        }

        // 上一首
        IconButton {
            iconSource: "qrc:/previous.png"
            color: textColor
            iconSize: 28
            onClicked: previous()
        }

        // 播放/暂停
        IconButton {
            iconSource: isPlaying ? "qrc:/pause_large.png" : "qrc:/play_large.png"
            color: textColor
            iconSize: 48
            onClicked: {
                if (isPlaying)
                    pause()
                else
                    play()
            }
        }

        // 下一首
        IconButton {
            iconSource: "qrc:/next.png"
            color: textColor
            iconSize: 28
            onClicked: next()
        }

        // 循环播放
        IconButton {
            iconSource: "qrc:/repeat.png"
            color: isRepeating ? primaryColor : secondaryTextColor
            iconSize: 24
            onClicked: toggleRepeat()
        }
    }

    // 底部播放栏
    Rectangle {
        id: bottomBar
        width: parent.width
        height: 80
        color: surfaceColor
        anchors.bottom: parent.bottom

        RowLayout {
            anchors.fill: parent
            anchors.margins: 16

            // 当前歌曲封面
            Rectangle {
                width: 48
                height: 48
                color: "#333"
                radius: 4
            }

            Column {
                spacing: 4
                Layout.fillWidth: true

                Text {
                    text: currentSong.title || ""
                    color: textColor
                    font.pixelSize: 14
                    font.weight: Font.Medium
                }

                Text {
                    text: currentSong.artist || ""
                    color: secondaryTextColor
                    font.pixelSize: 12
                }
            }

            // 播放控制
            RowLayout {
                spacing: 16

                IconButton {
                    iconSource: "qrc:/favorite.png"
                    color: secondaryTextColor
                    iconSize: 20
                    onClicked: console.log("收藏")
                }

                IconButton {
                    iconSource: isPlaying ? "qrc:/pause_small.png" : "qrc:/play_small.png"
                    color: textColor
                    iconSize: 24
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
