#include "fastrectitem.h"
#include <QSGGeometry>

FastRectItem::FastRectItem(QQuickItem *parent)
    : QQuickItem(parent)
    , m_color(Qt::red)
{
    setFlag(ItemHasContents, true);
}

void FastRectItem::setColor(const QColor &color)
{
    if (m_color != color) {
        m_color = color;
        emit colorChanged();
        update(); // 触发重绘
    }
}

QSGNode *FastRectItem::updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data)
{
    Q_UNUSED(data)
    
    QSGGeometryNode *node = nullptr;
    QSGGeometry *geometry = nullptr;
    
    if (!oldNode) {
        // 创建新节点
        node = new QSGGeometryNode;
        
        // 创建几何体 - 矩形需要4个顶点
        geometry = new QSGGeometry(QSGGeometry::defaultAttributes_Point2D(), 4);
        geometry->setDrawingMode(QSGGeometry::DrawTriangleStrip);
        node->setGeometry(geometry);
        node->setFlag(QSGNode::OwnsGeometry);
        
        // 创建材质
        QSGFlatColorMaterial *material = new QSGFlatColorMaterial;
        material->setColor(m_color);
        node->setMaterial(material);
        node->setFlag(QSGNode::OwnsMaterial);
    } else {
        // 重用现有节点
        node = static_cast<QSGGeometryNode *>(oldNode);
        geometry = node->geometry();
        
        // 更新材质颜色
        QSGFlatColorMaterial *material = static_cast<QSGFlatColorMaterial *>(node->material());
        material->setColor(m_color);
    }
    
    // 更新几何体顶点
    QRectF rect = boundingRect();
    QSGGeometry::Point2D *vertices = geometry->vertexDataAsPoint2D();
    
    vertices[0].set(rect.left(), rect.top());
    vertices[1].set(rect.right(), rect.top());
    vertices[2].set(rect.left(), rect.bottom());
    vertices[3].set(rect.right(), rect.bottom());
    
    node->markDirty(QSGNode::DirtyGeometry | QSGNode::DirtyMaterial);
    
    return node;
}