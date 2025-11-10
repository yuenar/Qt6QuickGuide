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
- **表格结构**: 以行列形式展示数据，支持多列显示。
- **C++模型**: 使用继承自 `QAbstractTableModel` 的C++类作为数据源。
- **分页功能**: 实现数据分页显示，提高大数据集性能。
- **列宽控制**: 使用 `columnWidthProvider` 函数动态设置列宽。
- **行高控制**: 使用 `rowHeightProvider` 函数设置行高。
- **数据绑定**: 通过 `model` 属性绑定C++模型实例。
- **委托渲染**: 使用 `delegate` 自定义单元格显示样式。

### PathView 路径视图
- **路径动画**: 沿指定路径排列项。
- **3D效果**: 使用 `pathItemCount` 和 `offset` 实现3D效果。
- **路径元素**: 支持 `PathLine`, `PathQuad`, `PathCubic` 等路径元素。

### Repeater 重复器
- **简单重复**: 基于数据重复创建项。
- **轻量级**: 适合少量数据。
- **灵活布局**: 可以配合 Column 或 Row 使用。

### 数据模型
- **ListModel**: QML 内置的列表模型，适用于简单数据。
- **C++模型**: 通过继承 `QAbstractItemModel` 或 `QAbstractTableModel` 创建。
- **表格模型**: `ProjectTableModel` 示例展示了完整的表格数据模型实现。
- **角色系统**: 使用 `roleNames()` 定义数据角色，支持多种数据访问方式。
- **JSON数据**: 可直接绑定 JSON 数组。
- **动态更新**: 模型变化会自动更新视图，支持增删改操作。
- **分页支持**: 模型内部实现分页逻辑，提高大数据集处理性能。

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
![alt text](image.png)

- `GridViewExample.qml` - 网格视图示例。
![alt text](image-1.png)

- `TableViewExample.qml` - 表格视图示例，展示带分页功能的项目管理表格。
![alt text](image-2.png) 

- `ProjectTableModel.h/.cpp` - C++表格模型实现，继承自QAbstractTableModel。

- `PathViewExample.qml` - 路径视图示例。
![alt text](image-3.png)

- `RepeaterExample.qml` - 重复器示例。
![alt text](image-4.png)

- `ModelExample.qml` - 数据模型示例。
![alt text](image-5.png)


## TableView 实现详解

### C++模型类 (ProjectTableModel)
```cpp
class ProjectTableModel : public QAbstractTableModel
{
    Q_OBJECT
public:
    // 自定义数据角色
    enum ProjectRoles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        StatusRole,
        ProgressRole,
        ManagerRole,
        DeadlineRole
    };

    // 核心接口实现
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    // 业务方法
    Q_INVOKABLE void initializeData();
    Q_INVOKABLE void setPageData(int page, int itemsPerPage);
    Q_INVOKABLE void addProject(const QString &name);
    Q_INVOKABLE void removeProject(int row);
    Q_INVOKABLE int totalCount() const;
};
```

### QML中的使用
```qml
import ProjectModel 1.0

ProjectTableModel {
    id: projectModel
    Component.onCompleted: {
        initializeData()
        setPageData(1, 10) // 加载第一页，每页10条
    }
}

TableView {
    model: projectModel
    delegate: Rectangle {
        Text {
            text: model.display || ""
        }
    }
}
```

### 关键特性
- **分页机制**: 通过 `setPageData()` 实现数据分页，避免一次性加载大量数据。
- **数据操作**: 支持添加、删除项目，自动更新视图。
- **角色系统**: 定义多种数据角色，支持灵活的数据访问。
- **QML集成**: 使用 `qmlRegisterType` 注册到QML环境。
- **KISS原则**: 代码结构简洁，易于理解和维护。