#include "MusicApiManager.h"
#include <QUrlQuery>

MusicApiManager::MusicApiManager(QObject *parent)
    : QObject(parent),
    m_networkManager(new QNetworkAccessManager(this))
{
    connect(m_networkManager, &QNetworkAccessManager::finished,
            this, &MusicApiManager::onSongInfoReplyFinished);
}

// 基于 QQ 音乐 API 实现
void MusicApiManager::requestSongInfo(const QString& songMid)
{
    // 使用 QQ 音乐 API 获取播放链接
    QUrl url("https://qq-api-soso.vercel.app/song/urls");

    QUrlQuery query;
    query.addQueryItem("id", songMid);

    url.setQuery(query);

    QNetworkRequest request(url);
    request.setRawHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36");

    m_networkManager->get(request);

    // 设置封面 URL - QQ 音乐封面图片格式
    m_currentCoverUrl = QString("https://y.gtimg.cn/music/photo_new/T002R300x300M000%1.jpg").arg(songMid);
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

// 解析 QQ 音乐 API 返回的 JSON 数据
void MusicApiManager::parseSongJson(const QJsonDocument& doc)
{
    if (doc.isObject()) {
        QJsonObject rootObj = doc.object();

        // QQ 音乐 API 返回格式: { "result": 100, "data": { "songmid": "url" } }
        if (rootObj.value("result").toInt() == 100) {
            QJsonObject dataObj = rootObj.value("data").toObject();
            
            // 获取第一个可用的播放链接
            if (!dataObj.isEmpty()) {
                auto keys = dataObj.keys();
                if (!keys.isEmpty()) {
                    m_currentPlayUrl = dataObj.value(keys.first()).toString();
                    
                    if (!m_currentPlayUrl.isEmpty()) {
                        emit playUrlReady();
                    } else {
                        emit errorOccurred("未获取到有效的播放链接");
                    }
                } else {
                    emit errorOccurred("返回数据为空");
                }
            } else {
                emit errorOccurred("数据对象为空");
            }
        } else {
            emit errorOccurred("API 返回错误码: " + QString::number(rootObj.value("result").toInt()));
        }
    } else {
        emit errorOccurred("返回数据格式错误");
    }
}
