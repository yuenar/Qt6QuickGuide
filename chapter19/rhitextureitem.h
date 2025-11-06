#pragma once

#include <QQuickRhiItem>
#include <QSGTexture>
#include <QImage>
#include <rhi/qrhi.h>
#include <QVector>

struct Triangle {
    float x1, y1, r1, g1, b1;  // 第一个顶点
    float x2, y2, r2, g2, b2;  // 第二个顶点
    float x3, y3, r3, g3, b3;  // 第三个顶点
};

class ExampleRhiItemRenderer : public QQuickRhiItemRenderer
{
public:
    void initialize(QRhiCommandBuffer *cb) override;
    void synchronize(QQuickRhiItem *item) override;
    void render(QRhiCommandBuffer *cb) override;

    void readbackRenderResult();
    QImage getLatestRenderedImage() const { return m_latestImage; }

    // 新增：三角形管理
    void addTriangle(const Triangle& triangle);
    void clearTriangles();
    // 新增：简化的功能
    void setAccumulationMode(bool enabled) { m_accumulationMode = enabled; }
    void swapBuffers() { m_currentBuffer = 1 - m_currentBuffer; }
    int getCurrentBuffer() const { return m_currentBuffer; }
    int getPreviousBuffer() const { return 1 - m_currentBuffer; }
    void clearAccumulation();  // 清除累积内容

private:
    void createAccumulationTexture();
    void updateVertexBuffer();

    QRhi *m_rhi = nullptr;
    int m_sampleCount = 1;
    QRhiTexture::Format m_textureFormat = QRhiTexture::RGBA8;

    std::unique_ptr<QRhiBuffer> m_vbuf;
    std::unique_ptr<QRhiBuffer> m_ubuf;
    std::unique_ptr<QRhiShaderResourceBindings> m_srb;
    std::unique_ptr<QRhiGraphicsPipeline> m_pipeline;

    // 累积纹理相关 - 暂时简化
    std::unique_ptr<QRhiTexture> m_accumulationTexture[2];  // 双缓冲纹理
    std::unique_ptr<QRhiTextureRenderTarget> m_accumulationRenderTarget[2];  // 双缓冲渲染目标
    std::unique_ptr<QRhiRenderPassDescriptor> m_accumulationRenderPass[2];
    int m_currentBuffer = 0;  // 当前渲染缓冲区索引

    // 混合管道（用于累积效果） - 暂时不用
    std::unique_ptr<QRhiGraphicsPipeline> m_blendPipeline;
    std::unique_ptr<QRhiShaderResourceBindings> m_blendSrb;
    std::unique_ptr<QRhiBuffer> m_quadVbuf;  // 全屏四边形顶点缓冲
    std::unique_ptr<QRhiSampler> m_sampler;  // 纹理采样器

    QMatrix4x4 m_viewProjection;
    float m_angle = 0.0f;
    float m_alpha = 1.0f;
    bool m_accumulationMode = true;

    // 三角形数据
    QVector<Triangle> m_triangles;
    bool m_trianglesChanged = false;
    QVector<float> m_vertexData; // 新增：存储处理后的顶点数据
    QRhiResourceUpdateBatch *m_pendingResourceUpdate = nullptr;  // 待提交的资源更新

    // 回读相关
    std::unique_ptr<QRhiReadbackResult> m_readbackResult;
    QImage m_latestImage;
    bool m_readbackPending = false;
    int m_time = 0;


};

class ExampleRhiItem : public QQuickRhiItem
{
    Q_OBJECT
    QML_NAMED_ELEMENT(ExampleRhiItem)
    Q_PROPERTY(float angle READ angle WRITE setAngle NOTIFY angleChanged)
    Q_PROPERTY(float backgroundAlpha READ backgroundAlpha WRITE setBackgroundAlpha NOTIFY backgroundAlphaChanged)
    Q_PROPERTY(bool accumulationMode READ accumulationMode WRITE setAccumulationMode NOTIFY accumulationModeChanged)

public:
    QQuickRhiItemRenderer *createRenderer() override;

    float angle() const { return m_angle; }
    void setAngle(float a);

    float backgroundAlpha() const { return m_alpha; }
    void setBackgroundAlpha(float a);

    bool accumulationMode() const { return m_accumulationMode; }
    void setAccumulationMode(bool enabled);

    Q_INVOKABLE QImage getRenderedImage();
    Q_INVOKABLE QSGTexture* getCopiedTexture();

    // 新增：三角形操作接口
    Q_INVOKABLE void addTriangle(float x1, float y1, float r1, float g1, float b1,
                                 float x2, float y2, float r2, float g2, float b2,
                                 float x3, float y3, float r3, float g3, float b3);
    Q_INVOKABLE void addRandomTriangle();
    Q_INVOKABLE void clearTriangles();
    Q_INVOKABLE void clearAccumulation();  // 新增：清除累积内容
    void addTestTriangle();
    ExampleRhiItemRenderer* getRenderer() const;

signals:
    void angleChanged();
    void backgroundAlphaChanged();
    void accumulationModeChanged();
    void imageReady();

private:
    float m_angle = 0.0f;
    float m_alpha = 1.0f;
    bool m_accumulationMode = true;
    ExampleRhiItemRenderer* m_render;
};
