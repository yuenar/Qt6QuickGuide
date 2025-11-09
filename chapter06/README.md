# Chapter 06 - 模型、视图与委托

## 核心技术点

### ListView 列表视图
- **数据绑定**: 使用 `model` 属性连接数据源。
- **委托模板**: 使用 `delegate` 定义项外观。
- **滚动控制**: 使用 `contentY` 和 `currentIndex` 控制滚动。
- **选择模式**: 支持 `highlight` 和 `currentItem` 选择模式。

### GridView 网格视图
- **网格布局**: 使用 `cellWidth` 和 `cellHeight` 设置网格大小。
- **流向控制**: 使用 `flow` 属性控制项的排列方向（LeftToRight/TopToBottom）。
- **动态调整**: 视图会根据容器大小自适应调整。
### TableView 表格视图
- **表格结构**: 以行列形式展示数据。
- **列定义**: 使用 `TableViewColumn` 定义列。
- **排序过滤**: 内置支持排序和过滤功能。
- **选择模式**: 支持行选择和单元格选择。

### PathView 路径视图
- **路径动画**: 沿指定路径排列项。
- **3D效果**: 使用 `pathItemCount` 和 `offset` 实现3D效果。
- **路径元素**: 支持 `PathLine`, `PathQuad`, `PathCubic` 等路径元素。

### Repeater 重复器
- **简单重复**: 基于数据重复创建项。
- **轻量级**: 适合少量数据。
- **灵活布局**: 可以配合 Column 或 Row 使用。

### 数据模型
- **ListModel**: QML 内置的列表模型。
- **C++模型**: 通过继承 QAbstractItemModel 创建。
- **JSON数据**: 可直接绑定 JSON 数组。
- **动态更新**: 模型变化会自动更新视图。

### 模型-视图-委托
- **分离关注**: 数据、显示和交互分离。
- **可重用性**: 委托可以在多个视图之间共享。
- **性能优化**: 按需创建委托实例。

## 性能优化
- **虚拟化**: 对大数据集使用 ListView 和 GridView。
- **缓存策略**: 使用 `cacheBuffer` 属性优化性能。
- **异步加载**: 避免阻塞 UI 线程。

## 示例文件
- `ListViewExample.qml` - 列表视图示例。
- `GridViewExample.qml` - 网格视图示例。
- `TableViewExample.qml` - 表格视图示例。
- `PathViewExample.qml` - 路径视图示例。
- `RepeaterExample.qml` - 重复器示例。
- `ModelExample.qml` - 数据模型示例。