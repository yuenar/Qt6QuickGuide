#include "MusicApiManager.h"
#include <QUrlQuery>

MusicApiManager::MusicApiManager(QObject *parent)
    : QObject(parent),
    m_networkManager(new QNetworkAccessManager(this))
{
    connect(m_networkManager, &QNetworkAccessManager::finished,
            this, &MusicApiManager::onSongInfoReplyFinished);
}

// TODO: 这是您需要根据 QQMusicApi 文档修改的核心部分
void MusicApiManager::requestSongInfo(const QString& songMid)
{
    // 假设您的 API 接口地址是 http://your-api-server.com/song
    // 假设封面图可以通过 mid 直接获取：http://your-api-server.com/cover/ + songMid
    // --- 步骤 1: 构造请求 URL ---
    QUrl url("http://your-api-server.com/song/url"); // 请替换为真实的播放链接获取接口

    QUrlQuery query;
    query.addQueryItem("mid", songMid);
    // TODO: 根据 API 文档添加必要的参数，如 token, format 等
    // query.addQueryItem("token", "YOUR_TOKEN");

    url.setQuery(query);

    QNetworkRequest request(url);
    // TODO: 根据 API 文档添加必要的请求头
    // request.setRawHeader("Referer", "...");

    m_networkManager->get(request);

    // --- 步骤 2: 立即设置封面 URL (如果封面 URL 逻辑简单) ---
    // 假设封面 URL 是固定的 base + mid
    m_currentCoverUrl = QString("http://your-api-server.com/cover/%1").arg(songMid);
    // 封面 URL 已经设置好，通知 QML
    emit playUrlReady();
}

void MusicApiManager::onSongInfoReplyFinished(QNetworkReply *reply)
{
    if (reply->error() != QNetworkReply::NoError) {
        emit errorOccurred(reply->errorString());
        reply->deleteLater();
        return;
    }

    QByteArray responseData = reply->readAll();
    QJsonDocument doc = QJsonDocument::fromJson(responseData);

    // --- 步骤 3: 解析 JSON 数据 ---
    parseSongJson(doc);

    reply->deleteLater();
}

// TODO: 这是您需要根据 QQMusicApi 文档修改的核心解析部分
void MusicApiManager::parseSongJson(const QJsonDocument& doc)
{
    if (doc.isObject()) {
        QJsonObject rootObj = doc.object();

        // 假设 API 返回的 JSON 结构是 { "code": 0, "data": { "playurl": "..." } }
        if (rootObj.value("code").toInt() == 0) {
            QJsonObject dataObj = rootObj.value("data").toObject();
            m_currentPlayUrl = dataObj.value("playurl").toString(); // 请根据实际 JSON 路径修改

            // 播放 URL 准备好，通知 QML
            emit playUrlReady();
        } else {
            emit errorOccurred("API 返回错误码: " + QString::number(rootObj.value("code").toInt()));
        }
    }
}
