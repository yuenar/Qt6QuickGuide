# Chapter 07 - 动画系统

## 核心技术点

### PropertyAnimation 属性动画
- **属性变化**: 平滑改变对象属性值
- **时间控制**: `duration`, `easing.type`
- **目标设置**: `target`, `property`
- **数值范围**: `from`, `to`

```qml
PropertyAnimation {
    target: rectangle
    property: "x"
    from: 0; to: 200
    duration: 1000
    easing.type: Easing.OutBounce
}
```

### NumberAnimation 数值动画
- **数值专用**: 专门处理数字属性
- **性能优化**: 比PropertyAnimation更高效
- **平滑插值**: 自动计算中间值

### ColorAnimation 颜色动画
- **颜色渐变**: 在两种颜色间平滑过渡
- **色彩空间**: RGB颜色插值
- **透明度**: 包含alpha通道变化

### RotationAnimation 旋转动画
- **角度控制**: `from`, `to` 角度值
- **方向设置**: `direction` (最短路径/顺时针/逆时针)
- **连续旋转**: 超过360度的旋转

### ParallelAnimation 并行动画
- **同时执行**: 多个动画并发运行
- **组合效果**: 位移+旋转+缩放同时进行
- **同步控制**: 统一start/stop

```qml
ParallelAnimation {
    NumberAnimation { target: item; property: "x"; to: 200 }
    NumberAnimation { target: item; property: "y"; to: 100 }
    RotationAnimation { target: item; property: "rotation"; to: 90 }
}
```

### SequentialAnimation 串行动画
- **依次执行**: 按顺序播放动画
- **动画链**: 复杂的动作序列
- **延迟控制**: PauseAnimation插入延迟

### Behavior 行为动画
- **自动触发**: 属性变化时自动播放
- **无需手动**: 声明式动画定义
- **平滑过渡**: 所有属性变化都有动画效果

```qml
Rectangle {
    x: 0
    Behavior on x {
        NumberAnimation { duration: 300 }
    }
}
```

### Transition 状态转换
- **状态动画**: 在State之间切换时播放
- **条件触发**: `from`, `to` 指定转换条件
- **复杂序列**: 结合各种动画类型

### Animation缓动函数
- **Easing类型**: Linear, InOutQuad, OutBounce等
- **自定义曲线**: 贝塞尔曲线控制
- **视觉效果**: 增强用户体验

## 动画控制
- **播放控制**: `start()`, `stop()`, `pause()`
- **循环播放**: `loops: Animation.Infinite`
- **反向播放**: `running: false; alwaysRunToEnd: true`

## 性能优化
- **硬件加速**: 使用transform属性
- **避免layout**: 动画scale/rotation而非width/height
- **批量更新**: 使用ParallelAnimation

## 示例文件
- `AllAnimationExample.qml` - 各种动画类型综合示例
![alt text](image.png)

![alt text](8b45b0e5-1034-4823-8497-07006e9299d3.png)

![alt text](image-1.png)
