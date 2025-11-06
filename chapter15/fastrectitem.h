#ifndef FASTRECTITEM_H
#define FASTRECTITEM_H

#include <QQuickItem>
#include <QColor>
#include <QSGNode>
#include <QSGGeometryNode>
#include <QSGFlatColorMaterial>

class FastRectItem : public QQuickItem
{
    Q_OBJECT
    Q_PROPERTY(QColor color READ color WRITE setColor NOTIFY colorChanged)
    QML_NAMED_ELEMENT(FastRect)

public:
    FastRectItem(QQuickItem *parent = nullptr);
    
    QColor color() const { return m_color; }
    void setColor(const QColor &color);

signals:
    void colorChanged();

protected:
    QSGNode *updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data) override;

private:
    QColor m_color;
};

#endif // FASTRECTITEM_H