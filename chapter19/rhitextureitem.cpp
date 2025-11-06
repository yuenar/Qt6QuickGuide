// rhitextureitem.cpp - 修改后的实现文件
#include "rhitextureitem.h"
#include <QFile>
#include <QQuickWindow>
#include <QDateTime>
#include <QRandomGenerator>
#include <QQuickRhiItem>
#include <QSGTexture>
#include <QImage>
#include <rhi/qrhi.h>
#include <QVector>

// rhitextureitem.cpp - 修改后的实现文件
#include "rhitextureitem.h"
#include <QFile>
#include <QQuickWindow>
#include <QDateTime>
#include <QRandomGenerator>

QQuickRhiItemRenderer *ExampleRhiItem::createRenderer()
{
    m_render = new ExampleRhiItemRenderer;
    return static_cast<QQuickRhiItemRenderer *>(m_render);
}

void ExampleRhiItem::setAngle(float a)
{
    if (m_angle == a) return;
    m_angle = a;
    emit angleChanged();
    update();
}

void ExampleRhiItem::setBackgroundAlpha(float a)
{
    if (m_alpha == a) return;
    m_alpha = a;
    emit backgroundAlphaChanged();
    update();
}

void ExampleRhiItem::setAccumulationMode(bool enabled)
{
    if (m_accumulationMode == enabled) return;
    m_accumulationMode = enabled;
    emit accumulationModeChanged();
    if (m_render) {
        m_render->setAccumulationMode(enabled);
    }
    update();
}

void ExampleRhiItem::addTriangle(float x1, float y1, float r1, float g1, float b1,
                                 float x2, float y2, float r2, float g2, float b2,
                                 float x3, float y3, float r3, float g3, float b3)
{
    if (m_render) {
        Triangle triangle = {x1, y1, r1, g1, b1, x2, y2, r2, g2, b2, x3, y3, r3, g3, b3};
        m_render->addTriangle(triangle);
        update();
    }
}

void ExampleRhiItem::addRandomTriangle()
{
    auto *gen = QRandomGenerator::global();

    // 使用较小的坐标范围，确保三角形在视野内
    float x1 = (gen->generateDouble() - 0.5f) * 1.0f; // -0.5 到 0.5
    float y1 = (gen->generateDouble() - 0.5f) * 1.0f; // -0.5 到 0.5

    // 生成相对较小的三角形
    float size = 0.1f + gen->generateDouble() * 0.2f; // 0.1 到 0.3 的大小
    float angle1 = gen->generateDouble() * 2.0f * M_PI;
    float angle2 = gen->generateDouble() * 2.0f * M_PI;

    float x2 = x1 + size * cos(angle1);
    float y2 = y1 + size * sin(angle1);
    float x3 = x1 + size * cos(angle2);
    float y3 = y1 + size * sin(angle2);

    // 生成随机颜色
    float r = gen->generateDouble();
    float g = gen->generateDouble();
    float b = gen->generateDouble();

    addTriangle(x1, y1, r, g, b, x2, y2, r, g, b, x3, y3, r, g, b);
}

// 添加一个测试方法，生成固定位置的三角形用于调试
void ExampleRhiItem::addTestTriangle()
{
    // 添加一个位于屏幕中心的简单三角形
    addTriangle(0.0f, 0.3f, 1.0f, 0.0f, 0.0f,   // 顶部顶点，红色
                -0.3f, -0.3f, 0.0f, 1.0f, 0.0f,  // 左下顶点，绿色
                0.3f, -0.3f, 0.0f, 0.0f, 1.0f); // 右下顶点，蓝色
}

void ExampleRhiItem::clearTriangles()
{
    if (m_render) {
        m_render->clearTriangles();
        update();
    }
}

void ExampleRhiItem::clearAccumulation()
{
    if (m_render) {
        m_render->clearAccumulation();
        update();
    }
}

QImage ExampleRhiItem::getRenderedImage()
{
    ExampleRhiItemRenderer* rhiRenderer = getRenderer();
    if (rhiRenderer) {
        return rhiRenderer->getLatestRenderedImage();
    }
    return QImage();
}

QSGTexture* ExampleRhiItem::getCopiedTexture()
{
    QImage renderedImage = getRenderedImage();
    if (renderedImage.isNull()) return nullptr;

    QQuickWindow *win = window();
    if (!win) return nullptr;

    QSGTexture* texture = win->createTextureFromImage(renderedImage, QQuickWindow::TextureHasAlphaChannel);
    texture->setFiltering(QSGTexture::Linear);
    texture->setHorizontalWrapMode(QSGTexture::ClampToEdge);
    texture->setVerticalWrapMode(QSGTexture::ClampToEdge);
    return texture;
}

ExampleRhiItemRenderer* ExampleRhiItem::getRenderer() const
{
    return m_render;
}

// 渲染器实现
void ExampleRhiItemRenderer::synchronize(QQuickRhiItem *rhiItem)
{
    ExampleRhiItem *item = static_cast<ExampleRhiItem *>(rhiItem);
    if (item->angle() != m_angle) m_angle = item->angle();
    if (item->backgroundAlpha() != m_alpha) m_alpha = item->backgroundAlpha();
}

static QShader getShader(const QString &name)
{
    QFile f(name);
    return f.open(QIODevice::ReadOnly) ? QShader::fromSerialized(f.readAll()) : QShader();
}

void ExampleRhiItemRenderer::initialize(QRhiCommandBuffer *cb)
{
    if (m_rhi != rhi()) {
        m_rhi = rhi();
        m_pipeline.reset();
        m_blendPipeline.reset();
    }

    if (m_sampleCount != renderTarget()->sampleCount()) {
        m_sampleCount = renderTarget()->sampleCount();
        m_pipeline.reset();
        m_blendPipeline.reset();
    }

    QRhiTexture *finalTex = m_sampleCount > 1 ? resolveTexture() : colorTexture();
    if (m_textureFormat != finalTex->format()) {
        m_textureFormat = finalTex->format();
        m_pipeline.reset();
        m_blendPipeline.reset();
    }

    // 先创建累积纹理
    createAccumulationTexture();

    // 确保累积纹理创建成功
    if (!m_accumulationTexture[0] || !m_accumulationRenderTarget[0]) {
        qWarning() << "Failed to create accumulation textures, cannot proceed";
        return;
    }

    if (!m_pipeline) {
        // 创建动态顶点缓冲区
        m_vbuf.reset(m_rhi->newBuffer(QRhiBuffer::Dynamic, QRhiBuffer::VertexBuffer,
                                      1000 * 3 * 5 * sizeof(float))); // 最多1000个三角形
        m_vbuf->create();

        m_ubuf.reset(m_rhi->newBuffer(QRhiBuffer::Dynamic, QRhiBuffer::UniformBuffer, 64));
        m_ubuf->create();

        // 三角形渲染资源绑定
        m_srb.reset(m_rhi->newShaderResourceBindings());
        m_srb->setBindings({
            QRhiShaderResourceBinding::uniformBuffer(0, QRhiShaderResourceBinding::VertexStage, m_ubuf.get()),
        });
        m_srb->create();

        // 三角形渲染管道
        m_pipeline.reset(m_rhi->newGraphicsPipeline());
        m_pipeline->setShaderStages({
            { QRhiShaderStage::Vertex, getShader(QLatin1String(":/shaders/color.vert.qsb")) },
            { QRhiShaderStage::Fragment, getShader(QLatin1String(":/shaders/color.frag.qsb")) }
        });

        QRhiVertexInputLayout inputLayout;
        inputLayout.setBindings({{ 5 * sizeof(float) }});
        inputLayout.setAttributes({
            { 0, 0, QRhiVertexInputAttribute::Float2, 0 },
            { 0, 1, QRhiVertexInputAttribute::Float3, 2 * sizeof(float) }
        });

        m_pipeline->setSampleCount(m_sampleCount);
        m_pipeline->setVertexInputLayout(inputLayout);
        m_pipeline->setShaderResourceBindings(m_srb.get());

        // 现在可以安全地设置渲染通道描述符了
        m_pipeline->setRenderPassDescriptor(m_accumulationRenderTarget[0]->renderPassDescriptor());

        // 启用混合模式实现累积效果
        QRhiGraphicsPipeline::TargetBlend blend;
        blend.enable = true;
        blend.srcColor = QRhiGraphicsPipeline::SrcAlpha;
        blend.dstColor = QRhiGraphicsPipeline::OneMinusSrcAlpha;
        blend.srcAlpha = QRhiGraphicsPipeline::One;
        blend.dstAlpha = QRhiGraphicsPipeline::OneMinusSrcAlpha;
        m_pipeline->setTargetBlends({blend});

        m_pipeline->create();

        // 创建混合管道用于累积效果
        m_blendSrb.reset(m_rhi->newShaderResourceBindings());
        m_blendSrb->setBindings({
            QRhiShaderResourceBinding::uniformBuffer(0, QRhiShaderResourceBinding::VertexStage, m_ubuf.get()),
            QRhiShaderResourceBinding::sampledTexture(1, QRhiShaderResourceBinding::FragmentStage,
                                                      m_accumulationTexture[0].get(), m_sampler.get())
        });
        m_blendSrb->create();

        m_blendPipeline.reset(m_rhi->newGraphicsPipeline());
        m_blendPipeline->setShaderStages({
            { QRhiShaderStage::Vertex, getShader(QLatin1String(":/shaders/blend.vert.qsb")) },
            { QRhiShaderStage::Fragment, getShader(QLatin1String(":/shaders/blend.frag.qsb")) }
        });

        QRhiVertexInputLayout quadInputLayout;
        quadInputLayout.setBindings({{ 4 * sizeof(float) }});  // position + texcoord
        quadInputLayout.setAttributes({
            { 0, 0, QRhiVertexInputAttribute::Float2, 0 },  // position
            { 0, 1, QRhiVertexInputAttribute::Float2, 2 * sizeof(float) }  // texcoord
        });

        m_blendPipeline->setSampleCount(m_sampleCount);
        m_blendPipeline->setVertexInputLayout(quadInputLayout);
        m_blendPipeline->setShaderResourceBindings(m_blendSrb.get());
        m_blendPipeline->setRenderPassDescriptor(renderTarget()->renderPassDescriptor());

        // 启用Alpha混合用于累积
        m_blendPipeline->setTargetBlends({blend});
        m_blendPipeline->create();

        // 创建全屏四边形用于最终合成
        static float quadData[] = {
            -1.0f, -1.0f,  0.0f, 0.0f,
            1.0f, -1.0f,  1.0f, 0.0f,
            -1.0f,  1.0f,  0.0f, 1.0f,
            -1.0f,  1.0f,  0.0f, 1.0f,
            1.0f, -1.0f,  1.0f, 0.0f,
            1.0f,  1.0f,  1.0f, 1.0f,
        };

        m_quadVbuf.reset(m_rhi->newBuffer(QRhiBuffer::Immutable, QRhiBuffer::VertexBuffer, sizeof(quadData)));
        m_quadVbuf->create();

        QRhiResourceUpdateBatch *resourceUpdates = m_rhi->nextResourceUpdateBatch();
        resourceUpdates->uploadStaticBuffer(m_quadVbuf.get(), quadData);

        // 如果有待处理的累积纹理初始化更新，一起提交
        if (m_pendingResourceUpdate) {
            resourceUpdates->merge(m_pendingResourceUpdate);
            m_pendingResourceUpdate = nullptr;
        }

        cb->resourceUpdate(resourceUpdates);
    }

    // const QSize outputSize = renderTarget()->pixelSize();
    // m_viewProjection = m_rhi->clipSpaceCorrMatrix();
    // m_viewProjection.perspective(45.0f, outputSize.width() / (float) outputSize.height(), 0.01f, 1000.0f);
    // m_viewProjection.translate(0, 0, -4);

    // 修复投影矩阵 - 使用正交投影可能更适合2D内容
    const QSize outputSize = renderTarget()->pixelSize();
    m_viewProjection = m_rhi->clipSpaceCorrMatrix();

    // 选择1: 使用正交投影（推荐用于2D内容）
    float aspect = outputSize.width() / (float)outputSize.height();
    m_viewProjection.ortho(-aspect, aspect, -1.0f, 1.0f, 0.1f, 100.0f);

    // 选择2: 如果使用透视投影，调整参数
    // m_viewProjection.perspective(45.0f, aspect, 0.01f, 1000.0f);
    // m_viewProjection.translate(0, 0, -2); // 更近的距离
}


void ExampleRhiItemRenderer::createAccumulationTexture()
{
    const QSize outputSize = renderTarget()->pixelSize();

    // 只有在大小变化或者纹理不存在时才重新创建
    if (m_accumulationTexture[0] && m_accumulationTexture[0]->pixelSize() == outputSize) {
        return; // 已经存在且大小匹配，无需重建
    }

    // 清理旧的资源
    m_accumulationTexture[0].reset();
    m_accumulationTexture[1].reset();
    m_accumulationRenderTarget[0].reset();
    m_accumulationRenderTarget[1].reset();
    m_accumulationRenderPass[0].reset();
    m_accumulationRenderPass[1].reset();

    // 创建累积纹理（双缓冲）
    for (int i = 0; i < 2; ++i) {
        m_accumulationTexture[i].reset(m_rhi->newTexture(m_textureFormat, outputSize,
                                                         1, QRhiTexture::RenderTarget | QRhiTexture::UsedAsTransferSource));
        if (!m_accumulationTexture[i]->create()) {
            qWarning() << "Failed to create accumulation texture" << i;
            return;
        }

        // 创建渲染目标
        m_accumulationRenderTarget[i].reset(m_rhi->newTextureRenderTarget({m_accumulationTexture[i].get()}));

        // 创建渲染通道描述符
        m_accumulationRenderPass[i].reset(m_accumulationRenderTarget[i]->newCompatibleRenderPassDescriptor());
        m_accumulationRenderTarget[i]->setRenderPassDescriptor(m_accumulationRenderPass[i].get());

        if (!m_accumulationRenderTarget[i]->create()) {
            qWarning() << "Failed to create accumulation render target" << i;
            return;
        }
    }

    // 创建纹理采样器（如果还没有）
    if (!m_sampler) {
        m_sampler.reset(m_rhi->newSampler(QRhiSampler::Linear, QRhiSampler::Linear, QRhiSampler::None,
                                          QRhiSampler::ClampToEdge, QRhiSampler::ClampToEdge));
        m_sampler->create();
    }

    // 初始化累积纹理为透明
    QRhiResourceUpdateBatch *resourceUpdates = m_rhi->nextResourceUpdateBatch();

    // 创建透明的初始化数据
    QImage clearImage(outputSize, QImage::Format_RGBA8888);
    clearImage.fill(QColor(0, 0, 0, 0)); // 完全透明

    for (int i = 0; i < 2; ++i) {
        resourceUpdates->uploadTexture(m_accumulationTexture[i].get(), clearImage);
    }

    // 注意：这个 resourceUpdates 需要在合适的时机提交
    // 通常在 initialize 方法的最后或者第一次 render 调用时
    if (m_pendingResourceUpdate) {
        m_rhi->finish(); // 确保之前的更新完成
    }
    m_pendingResourceUpdate = resourceUpdates;
}

void ExampleRhiItemRenderer::updateVertexBuffer()
{
    if (m_triangles.isEmpty()) return;
    if (!m_trianglesChanged) return;

    QVector<float> vertexData;
    vertexData.reserve(m_triangles.size() * 15); // 每个三角形15个float

    for (const Triangle& tri : m_triangles) {
        // 顶点1
        vertexData << tri.x1 << tri.y1 << tri.r1 << tri.g1 << tri.b1;
        // 顶点2
        vertexData << tri.x2 << tri.y2 << tri.r2 << tri.g2 << tri.b2;
        // 顶点3
        vertexData << tri.x3 << tri.y3 << tri.r3 << tri.g3 << tri.b3;
    }

    // 确保缓冲区足够大
    if (vertexData.size() * sizeof(float) > 1000 * 3 * 5 * sizeof(float)) {
        qWarning() << "Too many triangles! Truncating...";
        vertexData.resize(1000 * 3 * 5);
    }

    // 不要在这里创建资源更新批次，而是存储数据供render()使用
    m_vertexData = vertexData;
    m_trianglesChanged = false;
}

// 修复后的 render 方法
void ExampleRhiItemRenderer::render(QRhiCommandBuffer *cb)
{
    QRhiResourceUpdateBatch *resourceUpdates = m_rhi->nextResourceUpdateBatch();

    // 更新顶点数据（如果有变化）
    updateVertexBuffer();
    if (!m_vertexData.isEmpty()) {
        resourceUpdates->updateDynamicBuffer(m_vbuf.get(), 0,
                                             m_vertexData.size() * sizeof(float),
                                             m_vertexData.data());
    }

    // 更新MVP矩阵
    QMatrix4x4 modelViewProjection = m_viewProjection;
    modelViewProjection.rotate(m_angle, 0, 1, 0);
    resourceUpdates->updateDynamicBuffer(m_ubuf.get(), 0, 64, modelViewProjection.constData());

    // 修复累积模式的渲染部分
    if (m_accumulationMode) {
        // === 累积模式：两步渲染 ===

        if (!m_accumulationRenderTarget[0]) {
            qWarning() << "Accumulation render target not ready";
            cb->resourceUpdate(resourceUpdates);
            return;
        }

        const QSize accSize = m_accumulationRenderTarget[0]->pixelSize();

        // 第一步：渲染新三角形到累积纹理
        // 注意：不使用clearColor，而是保持现有内容（累积效果）
        cb->beginPass(m_accumulationRenderTarget[0].get(),QColor(),
                      QRhiDepthStencilClearValue{1.0f, 0},
                      resourceUpdates);

        if (!m_triangles.isEmpty()) {
            cb->setGraphicsPipeline(m_pipeline.get());
            cb->setViewport(QRhiViewport(0, 0, accSize.width(), accSize.height()));
            cb->setShaderResources();
            const QRhiCommandBuffer::VertexInput vbufBinding(m_vbuf.get(), 0);
            cb->setVertexInput(0, 1, &vbufBinding);
            cb->draw(m_triangles.size() * 3);
        }

        cb->endPass();

        // 第二步：将累积纹理复制到最终目标
        QRhiResourceUpdateBatch *copyUpdates = m_rhi->nextResourceUpdateBatch();
        copyUpdates->copyTexture(colorTexture(), m_accumulationTexture[0].get());
        cb->resourceUpdate(copyUpdates);

    } else {
        // === 普通模式：直接渲染到Qt Quick目标 ===
        const QSize outputSize = renderTarget()->pixelSize();
        QColor clearColor = QColor::fromRgbF(0.5f * m_alpha, 0.5f * m_alpha, 0.7f * m_alpha, m_alpha);

        cb->beginPass(renderTarget(), clearColor, { 1.0f, 0 }, resourceUpdates);

        if (!m_triangles.isEmpty()) {
            cb->setGraphicsPipeline(m_pipeline.get());
            cb->setViewport(QRhiViewport(0, 0, outputSize.width(), outputSize.height()));
            cb->setShaderResources();
            const QRhiCommandBuffer::VertexInput vbufBinding(m_vbuf.get(), 0);
            cb->setVertexInput(0, 1, &vbufBinding);
            cb->draw(m_triangles.size() * 3);
        }

        cb->endPass();
    }

    // 回读逻辑（保持原有逻辑）
    if (!m_readbackPending && m_time > 300) {
        QRhiTexture *sourceTexture = m_sampleCount > 1 ? resolveTexture() : colorTexture();
        if (sourceTexture) {
            QRhiResourceUpdateBatch *readbackUpdates = m_rhi->nextResourceUpdateBatch();

            if (!m_readbackResult) {
                m_readbackResult = std::make_unique<QRhiReadbackResult>();
                m_readbackResult->completed = [this]() {
                    if (!m_readbackResult->data.isEmpty()) {
                        const QSize size = renderTarget()->pixelSize();
                        QImage::Format imageFormat = QImage::Format_RGBA8888;

                        m_latestImage = QImage(reinterpret_cast<const uchar*>(m_readbackResult->data.constData()),
                                               size.width(), size.height(), imageFormat);

                        if (m_textureFormat == QRhiTexture::BGRA8) {
                            m_latestImage = m_latestImage.rgbSwapped();
                        }

                        m_latestImage = m_latestImage.copy();
                    }
                    m_readbackPending = false;
                };
            }

            readbackUpdates->readBackTexture(QRhiReadbackDescription(sourceTexture), m_readbackResult.get());
            cb->resourceUpdate(readbackUpdates);
            m_readbackPending = true;
        }

        if (!m_latestImage.isNull()) {
            qDebug() << "回读完整！！！" << m_latestImage.save(QString("test%1.png").arg(QDateTime::currentMSecsSinceEpoch()));
        }
        m_time = 0;
    }

    m_time += 1;
}

void ExampleRhiItemRenderer::addTriangle(const Triangle& triangle)
{
    m_triangles.append(triangle);
    m_trianglesChanged = true;
}

void ExampleRhiItemRenderer::clearTriangles()
{
    m_triangles.clear();
    m_trianglesChanged = true;
}

void ExampleRhiItemRenderer::clearAccumulation()
{
    if (!m_accumulationTexture[0] || !m_accumulationTexture[1]) {
        qDebug() << "Accumulation textures not created yet";
        return;
    }

    // 创建透明的清除图像
    const QSize size = m_accumulationTexture[0]->pixelSize();
    QImage clearImage(size, QImage::Format_RGBA8888);
    clearImage.fill(QColor(0, 0, 0, 0)); // 完全透明

    // 清除两个累积纹理
    QRhiResourceUpdateBatch *resourceUpdates = m_rhi->nextResourceUpdateBatch();
    for (int i = 0; i < 2; ++i) {
        resourceUpdates->uploadTexture(m_accumulationTexture[i].get(), clearImage);
    }

    // 保存待处理的更新，在下次render时提交
    if (m_pendingResourceUpdate) {
        resourceUpdates->merge(m_pendingResourceUpdate);
    }
    m_pendingResourceUpdate = resourceUpdates;

    qDebug() << "Accumulation cleared";
}

void ExampleRhiItemRenderer::readbackRenderResult()
{
    m_readbackPending = false;
}
