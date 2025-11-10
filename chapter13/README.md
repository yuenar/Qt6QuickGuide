# Chapter 13 - Canvas画布

## 核心技术点

### Canvas基础
- **绘图上下文**: 使用 `getContext("2d")` 获取2D绘图上下文。
- **画布尺寸**: 通过 `width` 和 `height` 属性设置画布大小。
- **坐标系统**: 画布的左上角为原点 (0,0)。
- **绘图命令**: 使用JavaScript API执行绘图操作。
### 基本形状绘制
- **矩形绘制**: 使用 `fillRect()`, `strokeRect()`, `clearRect()` 方法。
- **圆形绘制**: 使用 `arc()` 方法绘制圆弧和圆形。
- **路径绘制**: 使用 `beginPath()`, `moveTo()`, `lineTo()` 方法。
- **路径闭合**: 使用 `closePath()` 闭合路径。

### 高级绘图技术
- **贝塞尔曲线**: 使用 `quadraticCurveTo()`, `bezierCurveTo()` 方法。
- **渐变填充**: 使用 `createLinearGradient()`, `createRadialGradient()` 方法。
- **图案填充**: 使用 `createPattern()` 方法创建图案填充。
- **阴影效果**: 使用 `shadowColor`, `shadowBlur`, `shadowOffsetX/Y` 属性。

### 变换操作
- **平移变换**: 使用 `translate()` 方法移动坐标系原点。
- **旋转变换**: 使用 `rotate()` 方法旋转坐标系。
- **缩放变换**: 使用 `scale()` 方法缩放坐标系。
- **变换矩阵**: 使用 `transform()`, `setTransform()` 方法自定义变换。

### 文本绘制
- **文本渲染**: 使用 `fillText()`, `strokeText()` 方法绘制文本。
- **字体设置**: 使用 `font` 属性设置字体样式。
- **文本对齐**: 使用 `textAlign`, `textBaseline` 属性设置对齐方式。
- **文本测量**: 使用 `measureText()` 方法测量文本尺寸。

### 图像处理
- **图像绘制**: 使用 `drawImage()` 方法绘制图像到画布。
- **像素操作**: 使用 `getImageData()`, `putImageData()` 方法进行像素级操作。
- **图像合成**: 使用 `globalCompositeOperation` 属性设置合成模式。
- **透明度**: 使用 `globalAlpha` 属性设置全局透明度。

### Canvas动画
- **动画循环**: 使用 `Timer` 触发重绘。
- **清除画布**: 每帧清除之前的绘制内容。
- **状态管理**: 维护动画对象的状态信息。
- **性能优化**: 只重绘变化的区域。

### 交互绘图
- **鼠标事件**: 使用 `MouseArea` 配合 `Canvas` 实现交互绘图。
- **触摸支持**: 使用 `MultiPointTouchArea` 支持多点触控。
- **绘图工具**: 实现画笔、橡皮擦等绘图工具。
- **路径记录**: 记录绘图路径支持撤销重做。

### 性能优化
- **局部重绘**: 只重绘变化的区域。
- **离屏渲染**: 复杂图形预渲染到离屏画布。
- **图层分离**: 将静态和动态内容分离。
- **渲染策略**: 使用 `renderStrategy` 属性优化渲染。

## 应用场景
- **图表绘制**: 自定义图表和数据可视化。
- **游戏开发**: 2D游戏场景和精灵绘制。
- **图形编辑**: 简单的绘图和图像编辑工具。
- **动态效果**: 复杂的动画和视觉效果.

## 示例文件
- `CanvasDrawingExample.qml` - 基础绘图示例。
![alt text](image-2.png)
- `BasicDrawingPage.qml` - 基本形状绘制。
- `ShapesDrawingPage.qml` - 复杂形状绘制。
- `EffectsDrawingPage.qml` - 特效绘制示例。
- `CanvasAdvancedExample.qml` - 高级绘图技术。
![alt text](image.png) 

- `CanvasAnimationExample.qml` - Canvas动画示例.
![alt text](image-1.png)