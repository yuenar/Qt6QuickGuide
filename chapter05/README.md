# Chapter 05 - 用户输入处理

## 核心技术点

### 鼠标事件
- **基本事件**: `onClicked`, `onPressed`, `onReleased`
- **位置获取**: `mouse.x`, `mouse.y`
- **按键判断**: `mouse.button` (Qt.LeftButton/RightButton)
- **修饰键**: `mouse.modifiers` (Ctrl/Shift/Alt)

```qml
MouseArea {
    onClicked: (mouse) => {
        if (mouse.button === Qt.LeftButton)
            console.log("Left clicked at:", mouse.x, mouse.y)
    }
}
```

### 键盘事件
- **按键处理**: `onKeyPressed`, `onKeyReleased`
- **按键码**: `event.key` (Qt.Key_Enter等)
- **文本输入**: `event.text`
- **焦点管理**: `focus`, `KeyNavigation`

```qml
Item {
    focus: true
    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Space)
            event.accepted = true
    }
}
```

### 文本输入
- **TextInput**: 单行文本输入
- **TextEdit**: 多行文本编辑
- **输入验证**: `validator`, `inputMask`
- **输入法**: `inputMethodHints`

### 拖拽处理
- **拖拽源**: `Drag.active`, `Drag.hotSpot`
- **拖拽目标**: `DropArea`
- **数据传递**: `Drag.mimeData`
- **拖拽反馈**: 视觉效果与状态

```qml
Rectangle {
    Drag.active: dragArea.drag.active
    Drag.hotSpot.x: 10
    Drag.hotSpot.y: 10
    
    MouseArea {
        id: dragArea
        drag.target: parent
    }
}
```

### 手势识别
- **点击手势**: `TapHandler`
- **拖拽手势**: `DragHandler`
- **捏合手势**: `PinchHandler`
- **多点触控**: 支持多指操作

## 事件传播
- **事件冒泡**: 从子项向父项传播
- **事件拦截**: `event.accepted = true`
- **优先级**: MouseArea > Item事件处理

## 示例文件
- `MouseEventExample.qml` - 鼠标事件处理
![alt text](image.png)

- `KeyboardExample.qml` - 键盘输入处理
![alt text](image-1.png)

- `TextInputExample.qml` - 文本输入控件
![alt text](image-2.png)

- `TextEditExample.qml` - 多行文本编辑
![alt text](image-3.png)

- `DragDropExample.qml` - 拖拽操作
![alt text](image-4.png)