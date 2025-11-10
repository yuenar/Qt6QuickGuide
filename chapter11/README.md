# Chapter 11 - 数据绑定与属性

## 核心技术点

### 属性绑定基础
- **自动绑定**: 属性值自动跟随依赖项变化
- **表达式绑定**: 使用JavaScript表达式计算值
- **单向绑定**: 数据源变化自动更新目标
- **绑定语法**: 直接赋值表达式创建绑定

```qml
Rectangle {
    width: parent.width * 0.5  // 自动绑定到父项宽度
    height: width              // 绑定到自身宽度
    color: mouseArea.containsMouse ? "blue" : "gray"
}
```

### 双向绑定
- **Binding元素**: 显式创建双向绑定
- **绑定方向**: `when` 条件控制绑定激活
- **绑定切换**: 动态启用/禁用绑定
- **循环绑定**: 避免相互依赖造成的循环

```qml
Binding {
    target: slider
    property: "value"
    value: textField.text
    when: textField.activeFocus
}
```

### 自定义属性
- **属性声明**: `property` 关键字定义属性
- **类型系统**: 支持基本类型和对象类型
- **默认值**: 提供合理的初始值
- **属性别名**: `property alias` 简化访问路径

```qml
Item {
    property int customValue: 100
    property alias aliasValue: innerItem.value
    property color themeColor: "#2196F3"
}
```

### 属性组
- **分组语法**: 相关属性的逻辑分组
- **命名空间**: 避免属性名冲突
- **批量设置**: 一次性设置多个相关属性
- **结构化**: 提高代码可读性

```qml
Text {
    font.family: "Arial"
    font.pixelSize: 16
    font.bold: true
    
    // 等价于
    font {
        family: "Arial"
        pixelSize: 16
        bold: true
    }
}
```

### 附加属性
- **额外属性**: 为现有类型添加新属性
- **上下文相关**: 根据使用环境提供不同功能
- **布局属性**: Layout.* 系列附加属性
- **动画属性**: Animation.* 系列附加属性

```qml
Rectangle {
    Layout.fillWidth: true
    Layout.preferredHeight: 50
    Drag.active: mouseArea.drag.active
}
```

### 属性观察者
- **变化监听**: `on<Property>Changed` 监听属性变化
- **回调函数**: 属性变化时执行特定逻辑
- **参数传递**: 获取新旧值信息
- **异步处理**: 避免在回调中执行耗时操作

```qml
Rectangle {
    property int value: 0
    
    onValueChanged: {
        console.log("Value changed to:", value)
        // 处理值变化逻辑
    }
}
```

### 绑定性能
- **绑定开销**: 复杂表达式影响性能
- **绑定优化**: 简化绑定表达式
- **绑定缓存**: 避免重复计算相同结果
- **条件绑定**: 使用when条件优化绑定

### 绑定调试
- **绑定循环**: 检测和解决循环依赖
- **绑定失效**: 排查绑定不生效的原因
- **性能分析**: 识别性能瓶颈绑定
- **调试工具**: 使用Qt Creator调试绑定

## 最佳实践
- **简单表达式**: 保持绑定表达式简洁
- **避免副作用**: 绑定表达式不应有副作用
- **合理分组**: 相关属性使用属性组
- **文档注释**: 复杂绑定添加说明注释

## 示例文件
- `PropertyBindingExample.qml` - 基础属性绑定
![alt text](image-2.png)

- `CustomPropertiesExample.qml` - 自定义属性
![alt text](image-1.png)

- `PropertyGroupExample.qml` - 属性组使用
![alt text](image-3.png)

- `AttachedPropertiesExample.qml` - 附加属性
![alt text](image.png)

- `PropertySourceExample.qml` - 属性数据源
![alt text](image-4.png)

