#ifndef MUSICAPIMANAGER_H
#define MUSICAPIMANAGER_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QJsonObject>
#include <QJsonDocument>

class MusicApiManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString currentPlayUrl READ currentPlayUrl NOTIFY playUrlReady)
    Q_PROPERTY(QString currentCoverUrl READ currentCoverUrl NOTIFY playUrlReady)

public:
    explicit MusicApiManager(QObject *parent = nullptr);

    // 供 QML 调用的方法，输入歌曲 ID，开始请求数据
    Q_INVOKABLE void requestSongInfo(const QString& songMid);

    QString currentPlayUrl() const { return m_currentPlayUrl; }
    QString currentCoverUrl() const { return m_currentCoverUrl; }

signals:
    // 数据准备好时通知 QML
    void playUrlReady();
    void errorOccurred(const QString& errorMessage);

private slots:
    // 处理 API 响应
    void onSongInfoReplyFinished(QNetworkReply *reply);

private:
    QNetworkAccessManager *m_networkManager;
    QString m_currentPlayUrl;
    QString m_currentCoverUrl;

    // --- TODO: 根据 API 文档，定义您的 API 基础 URL 和请求参数解析逻辑 ---

    // 辅助函数：解析 API 返回的 JSON 数据，提取 URL
    void parseSongJson(const QJsonDocument& doc);
};

#endif // MUSICAPIMANAGER_H
