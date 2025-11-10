# Chapter 03 - 基础元素

## 核心技术点

### Rectangle 矩形
- **基本属性**: `width`, `height`, `color`
- **圆角**: `radius` 属性
- **边框**: `border.width`, `border.color`
- **渐变**: 使用 `Gradient` 对象，支持垂直/水平渐变

示例代码:
```qml
Rectangle {
    width: 100; height: 60
    color: "#2196F3"
    radius: 8
    border { width: 2; color: "#ddd" }
}
```

### Text 文本
- **字体设置**: `font.pixelSize`, `font.bold`
- **对齐方式**: `horizontalAlignment`, `verticalAlignment`
- **文本处理**: `wrapMode`, `elide`, `textFormat`
- **富文本**: 支持HTML标签

### Image 图像
- **源设置**: `source` 属性
- **填充模式**: `fillMode` (如 Stretch, PreserveAspectFit 等)
- **异步加载**: `asynchronous: true`

### Item 基础项
- **布局锚点**: `anchors` 系统
- **层级关系**: `z` 属性
- **可见性**: `visible`, `opacity`

### MouseArea 鼠标交互
- **事件处理**: `onClicked`, `onPressed`
- **悬停检测**: `hoverEnabled`, `containsMouse`
- **拖拽支持**: `drag.target`

### Loader 动态加载
- **组件加载**: `source` 或 `sourceComponent`
- **异步加载**: `asynchronous: true`
- **内存优化**: 按需加载/卸载组件

## 示例文件
- `RectangleExample.qml` - 矩形的各种用法
![alt text](image-2.png)
- `TextExample.qml` - 文本显示与格式化
![alt text](image-1.png)
- `ImageExample.qml` - 图像加载与显示
![alt text](image.png)
- `ItemExample.qml` - 基础项布局
![alt text](image-3.png)
- `MouseAreaExample.qml` - 鼠标交互
![alt text](image-4.png)
- `LoaderExample.qml` - 动态组件加载
![alt text](image-5.png)