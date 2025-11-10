# Chapter 04 -  定位器和布局

## 核心技术点

### Anchor 锚点布局
- **相对定位**: 相对于父项或兄弟项定位
- **边距设置**: `anchors.margins`, `anchors.leftMargin`
- **居中对齐**: `anchors.centerIn`, `anchors.horizontalCenter`
**示例代码**:
```qml
Rectangle {
    anchors {
        left: parent.left
        right: parent.right
        margins: 10
    }
}
```

### Row 水平布局
- **子项排列**: 水平方向依次排列
- **间距控制**: `spacing` 属性
- **对齐方式**: `layoutDirection`

### Column 垂直布局
- **子项排列**: 垂直方向依次排列
- **间距控制**: `spacing` 属性
- **尺寸适配**: 自动计算高度

### Grid 网格布局
- **行列设置**: `rows`, `columns`
- **流向控制**: `flow` (LeftToRight/TopToBottom)
- **单元格设置**: `rowSpacing`, `columnSpacing`

**示例代码**:
Grid {
    rows: 2; columns: 3
    spacing: 10
    // 子项自动排列
}
```

### Flow 流式布局
- **自动换行**: 空间不足时自动换行
- **流向设置**: `flow` 属性
- **间距控制**: `spacing`

### Layout 布局系统
- **灵活布局**: `Layout.fillWidth`, `Layout.fillHeight`
- **权重分配**: `Layout.preferredWidth`
- **最小最大**: `Layout.minimumWidth`, `Layout.maximumWidth`

## 布局策略
- **选择原则**: 简单用Row/Column，复杂用Grid/Flow
- **性能考虑**: Anchor性能最好，Layout功能最强
- **响应式**: 结合anchors实现自适应布局

## 示例文件
- `AnchorExample.qml` - 锚点布局示例
![alt text](image.png)

- `RowExample.qml` - 水平布局
![alt text](image-1.png)

- `ColumnExample.qml` - 垂直布局
![alt text](image-2.png)

- `GridExample.qml` - 网格布局
![alt text](image-3.png) 

- `FlowExample.qml` - 流式布局
![alt text](image-4.png) 

- `LayoutExample.qml` - Layout布局系统
![alt text](image-5.png) 