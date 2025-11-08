# Qt Quick6 完整编程指南

> 整理者：张宇
> 版本：1.0  
> 适用版本：Qt 6.8.3  
> 更新日期：2025-11-05

## 目录

- [第一章：Qt Quick 入门](#第一章qt-quick-入门)
- [第二章：QML 基础语法](#第二章qml-基础语法)
- [第三章：基本可视元素](#第三章基本可视元素)
- [第四章：定位器和布局](#第四章定位器和布局)
- [第五章：用户输入处理](#第五章用户输入处理)
- [第六章：模型、视图与委托](#第六章模型视图与委托)
- [第七章：动画系统](#第七章动画系统)
- [第八章：状态和转换](#第八章状态和转换)
- [第九章：自定义组件开发](#第九章自定义组件开发)
- [第十章：Qt Quick Controls](#第十章qt-quick-controls)
- [第十一章：数据绑定与属性](#第十一章数据绑定与属性)
- [第十二章：JavaScript 集成](#第十二章javascript-集成)
- [第十三章：Canvas 画布](#第十三章canvas-画布)
- [第十四章：实战项目案例](#第十四章实战项目案例)
- [第十五章：QSG场景图机制](#第十五章Qt Quick 场景图 (Scene Graph) 机制)
- [第十六章：性能优化与最佳实践](#第十六章性能优化与最佳实践)
- [第十七章：高级渲染技术](#第十七章高级渲染技术)
- [第十八章：架构设计与工程实践](#第十八章架构设计与工程实践)
- [第十九章：Qt5到Qt6迁移指南](#第十九章Qt5到Qt6迁移指南)
---

## 第一章：Qt Quick 入门

### 1.1 什么是 Qt Quick

​	Qt Quick 是 Qt 框架中用于创建流畅、动态用户界面的现代化声明式框架。它使用 QML（Qt Modeling Language）作为描述语言，让开发者能够快速构建美观的跨平台应用程序。

**Qt Quick 的核心优势：**
- **声明式语法**：使用 QML 描述界面，代码简洁直观
- **高性能渲染**：基于 OpenGL/Vulkan 的场景图（Scene Graph）架构
- **丰富的动画支持**：内置强大的动画和状态管理系统
- **跨平台**：一次编写，多平台运行（Windows、macOS、Linux、iOS、Android、嵌入式）
- **与 C++ 无缝集成**：可以轻松调用 C++ 代码

### 1.2 开发环境搭建

#### 1.2.1 安装 Qt 6.8.3

1. 访问 Qt 官网下载 Qt Online Installer
2. 选择安装组件：
   - Qt 6.8.3
   - Qt Creator（推荐最新版本）
   - Desktop gcc/MSVC/MinGW（根据平台选择）
   - Qt Quick Controls
   - Qt Quick 3D（可选）

#### 1.2.2 配置 Qt Creator

​	Qt Creator 是官方推荐的集成开发环境，提供了：
- QML 语法高亮和自动完成
- 可视化设计器（Qt Quick Designer）
- 实时预览功能
- 调试工具

### 1.3 第一个 Qt Quick 应用

#### 1.3.1 创建项目

​	使用 Qt Creator 创建新项目：
1. File → New Project → Application (Qt) → Qt Quick Application
2. 选择 Qt 6.8.3 版本
3. 构建系统选择 CMake

#### 1.3.2 Hello World 程序

​	创建项目后，默认会生成 `main.qml` 文件：

```qml
// main.qml
import QtQuick
import QtQuick.Window

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello Qt Quick")

    Text {
        id: helloText
        text: qsTr("Hello World!")
        anchors.centerIn: parent
        font.pixelSize: 32
        color: "#2196F3"
    }
}
```

**代码解析：**
- `import QtQuick`：导入 Qt Quick 模块
- `Window`：应用程序窗口，是顶层容器
- `Text`：文本显示元素
- `anchors.centerIn`：锚点定位，将文本居中
- `font.pixelSize`：设置字体大小
- `qsTr()`：翻译函数，支持国际化

#### 1.3.3 C++ 主程序

​	`main.cpp` 文件内容：

```cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    const QUrl url(u"qrc:/main.qml"_qs);
    
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed,
        &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    
    engine.load(url);

    return app.exec();
}
```

### 1.4 QML 文件结构

​	一个标准的 QML 文件包含以下部分：

```qml
// 1. 导入语句
import QtQuick    // Qt6之后默认不需要版本号
import QtQuick.Controls 

// 2. 根对象
Rectangle {
    // 3. 属性定义
    id: root
    width: 400
    height: 300
    
    // 4. 属性值
    color: "#f0f0f0"
    
    // 5. 信号处理器
    Component.onCompleted: {
        console.log("组件加载完成")
    }
    
    // 6. 子元素
    Text {
        text: "内容文本"
        anchors.centerIn: parent
    }
    
    // 7. 自定义属性
    property int customValue: 100
    
    // 8. 自定义函数
    function doSomething() {
        console.log("执行函数")
    }
}
```

### 1.5 Qt Quick 应用程序架构

```
┌─────────────────────────────────┐
│      QML User Interface         │
│  (main.qml, components...)      │
└─────────────────────────────────┘
              ↕
┌─────────────────────────────────┐
│     QML Engine / Runtime        │
│  (属性绑定、信号槽、动画)        │
└─────────────────────────────────┘
              ↕
┌─────────────────────────────────┐
│      Scene Graph Renderer       │
│  (OpenGL/Vulkan 渲染)           │
└─────────────────────────────────┘
              ↕
┌─────────────────────────────────┐
│      C++ Backend Logic          │
│  (业务逻辑、数据处理)            │
└─────────────────────────────────┘
```

---

## 第二章：QML 基础语法

### 2.1 QML 对象与属性

#### 2.1.1 对象声明

​	QML 使用对象类型名称来创建对象实例：

```qml
import QtQuick

Rectangle {
    // 这是一个 Rectangle 对象
    width: 200
    height: 100
}
```

#### 2.1.2 属性赋值

​	属性赋值使用 `property: value` 语法：

```qml
Rectangle {
    // 基本属性赋值
    width: 300
    height: 200
    color: "lightblue"
    border.width: 2
    border.color: "blue"
    radius: 10
    
    // 复杂属性赋值
    opacity: 0.8
    rotation: 45
    scale: 1.2
}
```

#### 2.1.3 ID 标识符

​	使用 `id` 属性给对象命名，以便在其他地方引用：

```qml
Rectangle {
    id: myRectangle
    width: 100
    height: 100
    color: "red"
    
    Text {
        id: myText
        text: "Hello"
        // 引用父对象的属性
        anchors.centerIn: parent
        // 引用其他对象的属性
        color: myRectangle.color
    }
}
```

**ID 命名规则：**
- 必须以小写字母开头
- 只能包含字母、数字和下划线
- 在整个 QML 文档中必须唯一
- 不能与 QML 关键字冲突

### 2.2 属性绑定

#### 2.2.1 自动绑定

​	属性绑定是 QML 的核心特性，当依赖的属性变化时，绑定会自动更新：

```qml
Rectangle {
    id: container
    width: 400
    height: 300
    
    Rectangle {
        id: box
        width: 100
        height: 100
        color: "blue"
        x: 50
        y: 50
    }
    
    Text {
        // 文本会自动跟随 box 的位置更新
        text: "Box position: (" + box.x + ", " + box.y + ")"
        x: box.x
        y: box.y + box.height + 10
    }
}
```

#### 2.2.2 绑定表达式

​	绑定可以包含复杂的 JavaScript 表达式：

```qml
Rectangle {
    width: 400
    height: 300
    
    property real progress: 0.5
    
    Rectangle {
        // 宽度根据 progress 自动计算
        width: parent.width * progress
        height: 30
        color: progress > 0.75 ? "green" : "orange"
        
        Text {
            text: Math.round(progress * 100) + "%"
            anchors.centerIn: parent
        }
    }
}
```

#### 2.2.3 打破绑定

​	当给已绑定的属性直接赋值时，绑定会被打破：

```qml
Rectangle {
    id: rect
    width: 100
    height: width  // 建立绑定
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            // 这会打破 height 与 width 的绑定
            rect.height = 200
            
            // 重新建立绑定
            rect.height = Qt.binding(function() { 
                return rect.width 
            })
        }
    }
}
```

### 2.3 信号与信号处理器

#### 2.3.1 内置信号

​	QML 对象自带许多信号，可以使用 `on<SignalName>` 语法处理：

```qml
Rectangle {
    width: 200
    height: 200
    color: "lightgray"
    
    // 组件完成信号
    Component.onCompleted: {
        console.log("矩形已创建")
    }
    
    // 宽度变化信号
    onWidthChanged: {
        console.log("宽度变为: " + width)
    }
    
    MouseArea {
        anchors.fill: parent
        
        // 鼠标点击信号
        onClicked: {
            console.log("矩形被点击")
            parent.color = "blue"
        }
        
        // 鼠标按下信号
        onPressed: {
            parent.color = "darkgray"
        }
        
        // 鼠标释放信号
        onReleased: {
            parent.color = "lightgray"
        }
    }
}
```

#### 2.3.2 自定义信号

​	可以声明自定义信号并发射：

```qml
Rectangle {
    id: button
    width: 120
    height: 40
    color: "lightblue"
    
    // 声明自定义信号
    signal buttonClicked(string message)
    signal buttonPressed()
    
    Text {
        text: "Click Me"
        anchors.centerIn: parent
    }
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            // 发射信号
            button.buttonClicked("按钮被点击了")
            button.buttonPressed()
        }
    }
    
    // 处理自定义信号
    onButtonClicked: function(message) {
        console.log(message)
    }
    
    onButtonPressed: {
        console.log("按钮按下")
    }
}
```

#### 2.3.3 连接信号

​	使用 `Connections` 对象连接信号：

```qml
Rectangle {
    id: sender
    signal mySignal(int value)
    
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: sender.mySignal(Math.random() * 100)
    }
}

Rectangle {
    id: receiver
    
    Connections {
        target: sender
        function onMySignal(value) {
            console.log("接收到值: " + value)
        }
    }
}
```

### 2.4 JavaScript 集成基础

#### 2.4.1 内联 JavaScript

​	QML 支持在属性绑定和信号处理器中使用 JavaScript：

```qml
Rectangle {
    width: 200
    height: 200
    
    property int counter: 0
    
    // JavaScript 表达式
    color: counter % 2 === 0 ? "red" : "blue"
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            // JavaScript 代码块
            parent.counter++
            console.log("计数器: " + parent.counter)
            
            if (parent.counter > 10) {
                parent.counter = 0
            }
        }
    }
}
```

#### 2.4.2 自定义函数

​	可以在 QML 对象中定义 JavaScript 函数：

```qml
Rectangle {
    id: root
    width: 300
    height: 200
    
    // 定义函数
    function calculateArea() {
        return width * height
    }
    
    function changeSize(w, h) {
        width = w
        height = h
        console.log("新面积: " + calculateArea())
    }
    
    // 返回值函数
    function isLarge() {
        return calculateArea() > 50000
    }
    
    Text {
        text: "面积: " + parent.calculateArea() + " px²"
        anchors.centerIn: parent
    }
    
    Component.onCompleted: {
        console.log("初始面积: " + calculateArea())
        changeSize(400, 300)
    }
}
```

#### 2.4.3 JavaScript 文件

​	可以将 JavaScript 代码放在单独的 `.js` 文件中：

```javascript
// utils.js
function formatNumber(num) {
    return num.toFixed(2)
}

function randomColor() {
    var letters = '0123456789ABCDEF'
    var color = '#'
    for (var i = 0; i < 6; i++) {
        color += letters[Math.floor(Math.random() * 16)]
    }
    return color
}

var APP_NAME = "My Application"
```

​	在 QML 中导入使用：

```qml
import QtQuick
import "utils.js" as Utils

Rectangle {
    width: 200
    height: 200
    color: Utils.randomColor()
    
    Text {
        text: Utils.APP_NAME
        anchors.centerIn: parent
    }
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            parent.color = Utils.randomColor()
            var num = Math.random() * 100
            console.log(Utils.formatNumber(num))
        }
    }
}
```

### 2.5 注释

​	QML 支持 C++ 风格的注释：

```qml
// 单行注释
Rectangle {
    width: 100  // 行尾注释
    
    /*
     * 多行注释
     * 可以跨越多行
     */
    height: 100
    
    /* 单行的多行注释 */
    color: "red"
}
```

---

## 第三章：基本可视元素

### 3.1 Item - 所有可视元素的基类

​	`Item` 是所有可视元素的基类，它本身不可见，但提供了基础的几何和变换属性。

```qml
import QtQuick

Item {
    // 基本几何属性
    width: 300
    height: 200
    x: 50
    y: 50
    
    // 变换属性
    rotation: 30        // 旋转角度
    scale: 1.5          // 缩放比例
    opacity: 0.8        // 不透明度
    
    // 裁剪属性
    clip: true          // 裁剪超出边界的子项
    
    // 可见性
    visible: true
    enabled: true       // 是否响应用户输入
    
    // z 轴顺序
    z: 1                // 绘制顺序，值越大越靠前
    
    Rectangle {
        width: 100
        height: 100
        color: "blue"
        
        // 使用 parent 引用父项
        anchors.centerIn: parent
    }
}
```

### 3.2 Rectangle - 矩形

​	`Rectangle` 是最常用的可视元素，可以绘制矩形、圆角矩形等。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    // 示例1：基本矩形
    Rectangle {
        x: 50
        y: 50
        width: 150
        height: 100
        color: "#2196F3"
    }
    
    // 示例2：圆角矩形
    Rectangle {
        x: 220
        y: 50
        width: 150
        height: 100
        color: "#4CAF50"
        radius: 15  // 圆角半径
    }
    
    // 示例3：带边框的矩形
    Rectangle {
        x: 390
        y: 50
        width: 150
        height: 100
        color: "transparent"
        border.width: 3
        border.color: "#FF5722"
        radius: 10
    }
    
    // 示例4：渐变填充
    Rectangle {
        x: 560
        y: 50
        width: 150
        height: 100
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#e91e63" }
            GradientStop { position: 1.0; color: "#9c27b0" }
        }
        radius: 8
    }
    
    // 示例5：组合效果
    Rectangle {
        x: 50
        y: 180
        width: 200
        height: 150
        color: "#ffffff"
        border.width: 2
        border.color: "#e0e0e0"
        radius: 12
        
        // 阴影效果（使用半透明矩形模拟）
        Rectangle {
            anchors.fill: parent
            anchors.margins: -5
            color: "transparent"
            border.width: 10
            border.color: "#10000000"
            radius: parent.radius
            z: -1
        }
        
        Text {
            text: "卡片样式"
            font.pixelSize: 18
            anchors.centerIn: parent
        }
    }
}
```

### 3.3 Text - 文本显示

​	`Text` 元素用于显示文本内容，支持丰富的格式化选项。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
    
    Column {
        spacing: 20
        padding: 30
        
        // 基本文本
        Text {
            text: "这是一段基本文本"
            font.pixelSize: 16
        }
        
        // 字体属性
        Text {
            text: "自定义字体样式"
            font.family: "Arial"
            font.pixelSize: 20
            font.bold: true
            font.italic: true
            color: "#2196F3"
        }
        
        // 文本对齐
        Text {
            text: "居中对齐的文本"
            width: 300
            horizontalAlignment: Text.AlignHCenter
            font.pixelSize: 16
            color: "#4CAF50"
        }
        
        // 文本换行
        Text {
            text: "这是一段很长的文本，需要自动换行。当文本超过指定宽度时，会自动在合适的位置换行显示。"
            width: 400
            wrapMode: Text.WordWrap
            font.pixelSize: 14
        }
        
        // 文本省略
        Text {
            text: "这是一段会被省略的很长文本内容"
            width: 200
            elide: Text.ElideRight  // 右侧省略
            font.pixelSize: 14
        }
        
        // 富文本（HTML）
        Text {
            text: "<b>粗体</b> <i>斜体</i> <u>下划线</u> " +
                  "<font color='red'>红色文本</font>"
            textFormat: Text.RichText
            font.pixelSize: 16
        }
        
        // 文本阴影
        Text {
            text: "带阴影的文本"
            font.pixelSize: 24
            font.bold: true
            color: "#673AB7"
            style: Text.Raised
            styleColor: "#E1BEE7"
        }
        
        // 文本链接
        Text {
            text: "访问 <a href='https://www.qt.io'>Qt 官网</a>"
            textFormat: Text.RichText
            font.pixelSize: 14
            onLinkActivated: function(link) {
                console.log("点击了链接: " + link)
                Qt.openUrlExternally(link)
            }
            
            // 悬停时改变鼠标样式
            MouseArea {
                anchors.fill: parent
                cursorShape: parent.hoveredLink ? Qt.PointingHandCursor : Qt.ArrowCursor
                acceptedButtons: Qt.NoButton
            }
        }
    }
}
```

### 3.4 Image - 图像显示

​	`Image` 元素用于显示图片，支持多种图片格式。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f0f0f0"
    
    Grid {
        columns: 3
        spacing: 20
        padding: 30
        
        // 基本图像加载
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "image.png"  // 本地文件
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "本地图片"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        // 网络图像
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "https://via.placeholder.com/300x200"
                fillMode: Image.PreserveAspectFit
                
                // 加载状态指示
                onStatusChanged: {
                    if (status == Image.Loading) {
                        console.log("正在加载...")
                    } else if (status == Image.Ready) {
                        console.log("加载完成")
                    } else if (status == Image.Error) {
                        console.log("加载失败")
                    }
                }
            }
            Text {
                text: "网络图片"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        // 不同的填充模式
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "wide_image.png"
                fillMode: Image.PreserveAspectCrop
                clip: true
            }
            Text {
                text: "裁剪填充"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        // 平铺图像
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "pattern.png"
                fillMode: Image.Tile
            }
            Text {
                text: "平铺模式"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        // 异步加载
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "large_image.png"
                asynchronous: true  // 异步加载，不阻塞UI
                fillMode: Image.PreserveAspectFit
                
                // 加载进度
                Rectangle {
                    anchors.fill: parent
                    color: "#40000000"
                    visible: parent.status == Image.Loading
                    
                    Text {
                        text: Math.round(parent.parent.progress * 100) + "%"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 20
                    }
                }
            }
            Text {
                text: "异步加载"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        
        // 缓存控制
        Column {
            spacing: 10
            Image {
                width: 200
                height: 150
                source: "cached_image.png"
                cache: false  // 禁用缓存
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "禁用缓存"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
```

**Image 填充模式说明：**
- `Image.Stretch`：拉伸填充（默认）
- `Image.PreserveAspectFit`：保持纵横比，完整显示
- `Image.PreserveAspectCrop`：保持纵横比，裁剪超出部分
- `Image.Tile`：平铺
- `Image.TileVertically`：垂直平铺
- `Image.TileHorizontally`：水平平铺
- `Image.Pad`：不缩放，居中显示

### 3.5 BorderImage - 九宫格图像

​	`BorderImage` 用于显示可拉伸的边框图像，常用于按钮、对话框等。

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "#f5f5f5"
    
    Column {
        spacing: 30
        padding: 30
        
        // 基本 BorderImage
        BorderImage {
            width: 200
            height: 100
            source: "button_background.png"
            border.left: 20
            border.right: 20
            border.top: 20
            border.bottom: 20
        }
        
        // 不同大小使用相同的边框图像
        Row {
            spacing: 20
            
            BorderImage {
                width: 120
                height: 40
                source: "border.png"
                border { left: 10; right: 10; top: 10; bottom: 10 }
                
                Text {
                    text: "小按钮"
                    anchors.centerIn: parent
                }
            }
            
            BorderImage {
                width: 200
                height: 60
                source: "border.png"
                border { left: 10; right: 10; top: 10; bottom: 10 }
                
                Text {
                    text: "大按钮"
                    anchors.centerIn: parent
                    font.pixelSize: 18
                }
            }
        }
        
        // 水平拉伸模式
        BorderImage {
            width: 400
            height: 50
            source: "horizontal_border.png"
            border.left: 20
            border.right: 20
            horizontalTileMode: BorderImage.Stretch
            verticalTileMode: BorderImage.Stretch
        }
    }
}
```

### 3.6 MouseArea - 鼠标交互区域

​	`MouseArea` 是一个不可见的矩形区域，用于捕获鼠标事件。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
    
    Column {
        spacing: 30
        padding: 30
        
        // 基本点击
        Rectangle {
            width: 200
            height: 80
            color: mouseArea1.pressed ? "#1976D2" : "#2196F3"
            radius: 8
            
            Text {
                text: "点击我"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                id: mouseArea1
                anchors.fill: parent
                onClicked: {
                    console.log("按钮被点击")
                }
            }
        }
        
        // 悬停效果
        Rectangle {
            width: 200
            height: 80
            color: mouseArea2.containsMouse ? "#4CAF50" : "#66BB6A"
            radius: 8
            
            Text {
                text: "悬停看看"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                id: mouseArea2
                anchors.fill: parent
                hoverEnabled: true  // 启用悬停检测
                
                onEntered: {
                    console.log("鼠标进入")
                }
                
                onExited: {
                    console.log("鼠标离开")
                }
            }
        }
        
        // 拖拽功能
        Rectangle {
            id: draggableBox
            width: 100
            height: 100
            color: "#FF9800"
            radius: 8
            x: 50
            y: 0
            
            Text {
                text: "拖动我"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                drag.target: parent
                drag.axis: Drag.XAndYAxis
                drag.minimumX: 0
                drag.maximumX: 600
                drag.minimumY: 0
                drag.maximumY: 400
                
                onPressed: {
                    parent.opacity = 0.7
                }
                
                onReleased: {
                    parent.opacity = 1.0
                }
            }
        }
        
        // 双击检测
        Rectangle {
            width: 200
            height: 80
            color: "#9C27B0"
            radius: 8
            
            property int clickCount: 0
            
            Text {
                text: "双击计数: " + parent.clickCount
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                anchors.fill: parent
                onDoubleClicked: {
                    parent.clickCount++
                }
            }
        }
        
        // 按钮状态
        Rectangle {
            width: 200
            height: 80
            color: mouseArea3.pressed ? "#C62828" : 
                   mouseArea3.containsMouse ? "#E53935" : "#F44336"
            radius: 8
            
            Text {
                text: mouseArea3.pressed ? "按下" : 
                      mouseArea3.containsMouse ? "悬停" : "正常"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                id: mouseArea3
                anchors.fill: parent
                hoverEnabled: true
            }
        }
        
        // 鼠标位置追踪
        Rectangle {
            width: 300
            height: 120
            color: "#607D8B"
            radius: 8
            
            Text {
                id: posText
                text: "在这里移动鼠标"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }
            
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                
                onPositionChanged: function(mouse) {
                    posText.text = "X: " + Math.round(mouse.x) + 
                                   ", Y: " + Math.round(mouse.y)
                }
                
                onExited: {
                    posText.text = "在这里移动鼠标"
                }
            }
        }
    }
}
```

### 3.7 Loader - 动态加载器

​	`Loader` 用于动态加载和卸载 QML 组件，可以优化内存使用。

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "#f5f5f5"
    
    Column {
        spacing: 20
        padding: 30
        
        // 控制按钮
        Row {
            spacing: 10
            
            Rectangle {
                width: 100
                height: 40
                color: "#2196F3"
                radius: 5
                
                Text {
                    text: "加载"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = "Component1.qml"
                    }
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: "#4CAF50"
                radius: 5
                
                Text {
                    text: "切换"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = loader.source === "Component1.qml" ? 
                                       "Component2.qml" : "Component1.qml"
                    }
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: "#F44336"
                radius: 5
                
                Text {
                    text: "卸载"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        loader.source = ""
                    }
                }
            }
        }
        
        // Loader 容器
        Rectangle {
            width: 540
            height: 300
            color: "white"
            border.color: "#e0e0e0"
            border.width: 1
            radius: 8
            
            Loader {
                id: loader
                anchors.fill: parent
                anchors.margins: 20
                
                onLoaded: {
                    console.log("组件已加载")
                }
                
                // 显示加载状态
                Rectangle {
                    anchors.centerIn: parent
                    width: 200
                    height: 60
                    color: "#f0f0f0"
                    radius: 5
                    visible: loader.status === Loader.Loading
                    
                    Text {
                        text: "正在加载..."
                        anchors.centerIn: parent
                    }
                }
                
                // 显示错误状态
                Rectangle {
                    anchors.centerIn: parent
                    width: 200
                    height: 60
                    color: "#ffebee"
                    radius: 5
                    visible: loader.status === Loader.Error
                    
                    Text {
                        text: "加载失败"
                        anchors.centerIn: parent
                        color: "#c62828"
                    }
                }
            }
        }
        
        // 状态文本
        Text {
            text: "状态: " + (loader.status === Loader.Null ? "空" :
                           loader.status === Loader.Ready ? "就绪" :
                           loader.status === Loader.Loading ? "加载中" : "错误")
            font.pixelSize: 14
        }
    }
}
```

​	使用内联组件的 Loader：

```qml
import QtQuick

Rectangle {
    width: 400
    height: 300
    
    Loader {
        id: inlineLoader
        anchors.centerIn: parent
        
        sourceComponent: Rectangle {
            width: 200
            height: 100
            color: "#2196F3"
            radius: 10
            
            Text {
                text: "内联组件"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
        }
    }
    
    // 也可以动态切换组件
    Component {
        id: component1
        Rectangle {
            width: 150
            height: 150
            color: "red"
            radius: 75
        }
    }
    
    Component {
        id: component2
        Rectangle {
            width: 200
            height: 100
            color: "blue"
        }
    }
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            inlineLoader.sourceComponent = 
                inlineLoader.sourceComponent === component1 ? 
                component2 : component1
        }
    }
}
```

---

## 第四章：定位器和布局

### 4.1 Row - 行布局

​	`Row` 将子元素水平排列成一行。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Column {
        spacing: 40
        padding: 30
        
        // 基本行布局
        Row {
            spacing: 10
            
            Rectangle { width: 80; height: 60; color: "#2196F3"; radius: 5 }
            Rectangle { width: 80; height: 60; color: "#4CAF50"; radius: 5 }
            Rectangle { width: 80; height: 60; color: "#FF9800"; radius: 5 }
            Rectangle { width: 80; height: 60; color: "#F44336"; radius: 5 }
        }
        
        // 自定义间距
        Row {
            spacing: 30
            
            Rectangle { width: 60; height: 60; color: "#9C27B0"; radius: 30 }
            Rectangle { width: 60; height: 60; color: "#9C27B0"; radius: 30 }
            Rectangle { width: 60; height: 60; color: "#9C27B0"; radius: 30 }
        }
        
        // 右对齐
        Row {
            width: 400
            spacing: 10
            layoutDirection: Qt.RightToLeft
            
            Rectangle { width: 70; height: 50; color: "#00BCD4"
                Text { text: "1"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { width: 70; height: 50; color: "#00BCD4"
                Text { text: "2"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { width: 70; height: 50; color: "#00BCD4"
                Text { text: "3"; anchors.centerIn: parent; color: "white" }
            }
        }
        
        // 垂直对齐
        Row {
            spacing: 15
            
            Rectangle { 
                width: 60; height: 40; color: "#E91E63"
                Text { text: "Top"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { 
                width: 60; height: 80; color: "#E91E63"
                Text { text: "Center"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { 
                width: 60; height: 60; color: "#E91E63"
                Text { text: "Bottom"; anchors.centerIn: parent; color: "white" }
            }
        }
        
        // 包含不同类型的元素
        Row {
            spacing: 15
            
            Image {
                width: 50
                height: 50
                source: "icon.png"
                fillMode: Image.PreserveAspectFit
            }
            
            Text {
                text: "带图标的文本"
                font.pixelSize: 18
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 80
                height: 35
                color: "#2196F3"
                radius: 5
                
                Text {
                    text: "按钮"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
        }
    }
}
```

### 4.2 Column - 列布局

​	`Column` 将子元素垂直排列成一列。

```qml
import QtQuick

Rectangle {
    width: 600
    height: 800
    color: "white"
    
    Row {
        spacing: 40
        padding: 30
        
        // 基本列布局
        Column {
            spacing: 10
            
            Rectangle { width: 150; height: 50; color: "#2196F3"; radius: 5
                Text { text: "项目 1"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { width: 150; height: 50; color: "#4CAF50"; radius: 5
                Text { text: "项目 2"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { width: 150; height: 50; color: "#FF9800"; radius: 5
                Text { text: "项目 3"; anchors.centerIn: parent; color: "white" }
            }
            Rectangle { width: 150; height: 50; color: "#F44336"; radius: 5
                Text { text: "项目 4"; anchors.centerIn: parent; color: "white" }
            }
        }
        
        // 不同高度的元素
        Column {
            spacing: 15
            
            Rectangle { width: 120; height: 40; color: "#9C27B0"; radius: 5 }
            Rectangle { width: 120; height: 60; color: "#9C27B0"; radius: 5 }
            Rectangle { width: 120; height: 50; color: "#9C27B0"; radius: 5 }
            Rectangle { width: 120; height: 70; color: "#9C27B0"; radius: 5 }
        }
        
        // 卡片列表
        Column {
            spacing: 20
            
            Repeater {
                model: 5
                
                Rectangle {
                    width: 200
                    height: 80
                    color: "white"
                    border.color: "#e0e0e0"
                    border.width: 1
                    radius: 8
                    
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        Rectangle {
                            width: 50
                            height: 50
                            color: "#" + Math.floor(Math.random()*16777215).toString(16)
                            radius: 25
                            
                            Text {
                                text: index + 1
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                            }
                        }
                        
                        Column {
                            width: 100
                            spacing: 5
                            
                            Text {
                                text: "标题 " + (index + 1)
                                font.pixelSize: 16
                                font.bold: true
                            }
                            
                            Text {
                                text: "描述文本"
                                font.pixelSize: 12
                                color: "#666"
                            }
                        }
                    }
                }
            }
        }
    }
}
```

### 4.3 Grid - 网格布局

​	`Grid` 将子元素排列成网格。

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Column {
        spacing: 40
        padding: 30
        
        // 基本网格（自动列数）
        Grid {
            columns: 4
            spacing: 10
            
            Repeater {
                model: 12
                Rectangle {
                    width: 70
                    height: 70
                    color: "#2196F3"
                    radius: 5
                    
                    Text {
                        text: index + 1
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 20
                    }
                }
            }
        }
        
        // 自定义行列间距
        Grid {
            columns: 3
            rows: 3
            rowSpacing: 20
            columnSpacing: 30
            
            Repeater {
                model: 9
                Rectangle {
                    width: 80
                    height: 60
                    color: "#4CAF50"
                    radius: 8
                    
                    Text {
                        text: "格子\n" + (index + 1)
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }
        }
        
        // 流式布局（Flow 方向）
        Grid {
            columns: 5
            spacing: 10
            flow: Grid.TopToBottom  // 从上到下填充
            
            Repeater {
                model: 10
                Rectangle {
                    width: 50
                    height: 50
                    color: "#FF9800"
                    radius: 25
                    
                    Text {
                        text: index + 1
                        anchors.centerIn: parent
                        color: "white"
                        font.bold: true
                    }
                }
            }
        }
    }
}
```

### 4.4 Flow - 流式布局

​	`Flow` 会自动将子元素排列成多行或多列，类似文本换行。

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "white"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Text {
            text: "流式布局示例（会自动换行）"
            font.pixelSize: 20
            font.bold: true
        }
        
        // 基本流式布局
        Flow {
            width: parent.width
            spacing: 10
            
            Repeater {
                model: 20
                Rectangle {
                    width: Math.random() * 80 + 60
                    height: 40
                    color: "#" + Math.floor(Math.random()*16777215).toString(16)
                    radius: 5
                    
                    Text {
                        text: "标签 " + (index + 1)
                        anchors.centerIn: parent
                        color: "white"
                    }
                }
            }
        }
        
        // 标签云效果
        Rectangle {
            width: parent.width
            height: 200
            color: "#f5f5f5"
            radius: 8
            
            Flow {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 8
                
                Repeater {
                    model: ["Qt", "QML", "C++", "JavaScript", "Python", 
                            "HTML", "CSS", "React", "Vue", "Angular",
                            "Node.js", "Django", "Flask", "Spring"]
                    
                    Rectangle {
                        height: 32
                        width: tagText.width + 20
                        color: "#2196F3"
                        radius: 16
                        
                        Text {
                            id: tagText
                            text: modelData
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 14
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                console.log("点击了: " + modelData)
                            }
                        }
                    }
                }
            }
        }
    }
}
```

### 4.5 Anchor 锚点布局

​	锚点是 Qt Quick 中最强大的布局机制，可以精确控制元素的位置和大小。

```qml
import QtQuick

Rectangle {
    id: root
    width: 800
    height: 600
    color: "#f5f5f5"
    
    // 填充整个父元素
    Rectangle {
        id: header
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 60
        color: "#2196F3"
        
        Text {
            text: "标题栏"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 20
        }
    }
    
    // 左侧边栏
    Rectangle {
        id: sidebar
        anchors.left: parent.left
        anchors.top: header.bottom
        anchors.bottom: parent.bottom
        width: 200
        color: "#424242"
        
        Column {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 5
            
            Repeater {
                model: ["首页", "设置", "关于"]
                Rectangle {
                    width: parent.width - 20
                    height: 40
                    color: "#616161"
                    radius: 5
                    
                    Text {
                        text: modelData
                        anchors.centerIn: parent
                        color: "white"
                    }
                }
            }
        }
    }
    
    // 主内容区
    Rectangle {
        id: content
        anchors.left: sidebar.right
        anchors.right: parent.right
        anchors.top: header.bottom
        anchors.bottom: footer.top
        anchors.margins: 20
        color: "white"
        radius: 8
        
        Text {
            text: "主内容区域"
            anchors.centerIn: parent
            font.pixelSize: 24
            color: "#666"
        }
    }
    
    // 底部栏
    Rectangle {
        id: footer
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 40
        color: "#757575"
        
        Text {
            text: "© 2024 My Application"
            anchors.centerIn: parent
            color: "white"
        }
    }
}
```

​	更多锚点用法：

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "white"
    
    // 居中
    Rectangle {
        id: centerBox
        width: 100
        height: 100
        color: "#2196F3"
        anchors.centerIn: parent
        
        Text {
            text: "居中"
            anchors.centerIn: parent
            color: "white"
        }
    }
    
    // 相对定位
    Rectangle {
        width: 80
        height: 80
        color: "#4CAF50"
        anchors.left: centerBox.right
        anchors.leftMargin: 20
        anchors.verticalCenter: centerBox.verticalCenter
        
        Text {
            text: "右侧"
            anchors.centerIn: parent
            color: "white"
        }
    }
    
    Rectangle {
        width: 80
        height: 80
        color: "#FF9800"
        anchors.right: centerBox.left
        anchors.rightMargin: 20
        anchors.verticalCenter: centerBox.verticalCenter
        
        Text {
            text: "左侧"
            anchors.centerIn: parent
            color: "white"
        }
    }
    
    Rectangle {
        width: 80
        height: 80
        color: "#F44336"
        anchors.top: centerBox.bottom
        anchors.topMargin: 20
        anchors.horizontalCenter: centerBox.horizontalCenter
        
        Text {
            text: "下方"
            anchors.centerIn: parent
            color: "white"
        }
    }
    
    Rectangle {
        width: 80
        height: 80
        color: "#9C27B0"
        anchors.bottom: centerBox.top
        anchors.bottomMargin: 20
        anchors.horizontalCenter: centerBox.horizontalCenter
        
        Text {
            text: "上方"
            anchors.centerIn: parent
            color: "white"
        }
    }
}
```

### 4.6 Layout 布局管理器

​	Qt Quick Layouts 提供了更高级的布局系统。

```qml
import QtQuick
import QtQuick.Layouts

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        // RowLayout 示例
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            color: "white"
            radius: 8
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10
                
                Rectangle {
                    Layout.preferredWidth: 100
                    Layout.fillHeight: true
                    color: "#2196F3"
                    radius: 5
                }
                
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: "#4CAF50"
                    radius: 5
                }
                
                Rectangle {
                    Layout.preferredWidth: 150
                    Layout.fillHeight: true
                    color: "#FF9800"
                    radius: 5
                }
            }
        }
        
        // GridLayout 示例
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 8
            
            GridLayout {
                anchors.fill: parent
                anchors.margins: 15
                columns: 3
                rowSpacing: 10
                columnSpacing: 10
                
                Repeater {
                    model: 9
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: "#" + Math.floor(Math.random()*16777215).toString(16)
                        radius: 5
                        
                        Text {
                            text: index + 1
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 24
                            font.bold: true
                        }
                    }
                }
            }
        }
        
        // 响应式布局
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            color: "white"
            radius: 8
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 15
                
                Rectangle {
                    Layout.minimumWidth: 100
                    Layout.maximumWidth: 200
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: "#9C27B0"
                    radius: 5
                    
                    Text {
                        text: "弹性宽度"
                        anchors.centerIn: parent
                        color: "white"
                    }
                }
                
                Rectangle {
                    Layout.preferredWidth: 150
                    Layout.fillHeight: true
                    color: "#E91E63"
                    radius: 5
                    
                    Text {
                        text: "固定宽度"
                        anchors.centerIn: parent
                        color: "white"
                    }
                }
            }
        }
    }
}
```

---

## 第五章：用户输入处理

### 5.1 鼠标事件处理

#### 5.1.1 基本鼠标事件

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "#f5f5f5"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 单击事件
        Rectangle {
            width: 200
            height: 80
            color: singleClickArea.pressed ? "#1976D2" : "#2196F3"
            radius: 8
            
            Text {
                text: "单击计数: " + parent.parent.singleClickCount
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }
            
            property int singleClickCount: 0
            
            MouseArea {
                id: singleClickArea
                anchors.fill: parent
                onClicked: {
                    parent.singleClickCount++
                }
            }
        }
        
        // 双击事件
        Rectangle {
            width: 200
            height: 80
            color: "#4CAF50"
            radius: 8
            
            property bool liked: false
            
            Text {
                text: parent.liked ? "❤️ 已点赞" : "🤍 点赞"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                anchors.fill: parent
                onDoubleClicked: {
                    parent.liked = !parent.liked
                }
            }
        }
        
        // 长按事件
        Rectangle {
            width: 200
            height: 80
            color: longPressArea.pressed ? "#E64A19" : "#FF5722"
            radius: 8
            
            property bool longPressed: false
            
            Text {
                text: parent.longPressed ? "长按触发!" : "长按我"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }
            
            MouseArea {
                id: longPressArea
                anchors.fill: parent
                
                onPressAndHold: {
                    parent.longPressed = true
                    longPressTimer.start()
                }
                
                onReleased: {
                    if (!longPressTimer.running) {
                        parent.longPressed = false
                    }
                }
            }
            
            Timer {
                id: longPressTimer
                interval: 1000
                onTriggered: {
                    parent.longPressed = false
                }
            }
        }
        
        // 鼠标按钮检测
        Rectangle {
            width: 200
            height: 80
            color: "#9C27B0"
            radius: 8
            
            property string lastButton: "无"
            
            Text {
                text: "最后按钮: " + parent.lastButton
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 14
            }
            
            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                
                onClicked: function(mouse) {
                    if (mouse.button === Qt.LeftButton) {
                        parent.lastButton = "左键"
                    } else if (mouse.button === Qt.RightButton) {
                        parent.lastButton = "右键"
                    } else if (mouse.button === Qt.MiddleButton) {
                        parent.lastButton = "中键"
                    }
                }
            }
        }
    }
}
```

#### 5.1.2 拖拽功能实现

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f0f0f0"
    
    // 自由拖拽
    Rectangle {
        id: freeDragBox
        width: 100
        height: 100
        color: "#2196F3"
        radius: 10
        x: 50
        y: 50
        
        Text {
            text: "自由拖拽"
            anchors.centerIn: parent
            color: "white"
        }
        
        MouseArea {
            anchors.fill: parent
            drag.target: parent
            drag.axis: Drag.XAndYAxis
            
            onPressed: {
                parent.opacity = 0.7
            }
            
            onReleased: {
                parent.opacity = 1.0
            }
        }
    }
    
    // 水平拖拽
    Rectangle {
        id: horizontalDragBox
        width: 120
        height: 60
        color: "#4CAF50"
        radius: 8
        x: 200
        y: 200
        
        Text {
            text: "水平拖拽"
            anchors.centerIn: parent
            color: "white"
        }
        
        MouseArea {
            anchors.fill: parent
            drag.target: parent
            drag.axis: Drag.XAxis
            drag.minimumX: 0
            drag.maximumX: 680
        }
    }
    
    // 垂直拖拽
    Rectangle {
        id: verticalDragBox
        width: 60
        height: 120
        color: "#FF9800"
        radius: 8
        x: 400
        y: 50
        
        Text {
            text: "垂直\n拖拽"
            anchors.centerIn: parent
            color: "white"
            horizontalAlignment: Text.AlignHCenter
        }
        
        MouseArea {
            anchors.fill: parent
            drag.target: parent
            drag.axis: Drag.YAxis
            drag.minimumY: 0
            drag.maximumY: 480
        }
    }
    
    // 带回弹效果的拖拽
    Rectangle {
        id: snapBackBox
        width: 100
        height: 100
        color: "#F44336"
        radius: 50
        x: 550
        y: 250
        
        property real originalX: 550
        property real originalY: 250
        
        Text {
            text: "回弹"
            anchors.centerIn: parent
            color: "white"
        }
        
        Behavior on x {
            NumberAnimation { duration: 500; easing.type: Easing.OutBack }
        }
        
        Behavior on y {
            NumberAnimation { duration: 500; easing.type: Easing.OutBack }
        }
        
        MouseArea {
            anchors.fill: parent
            drag.target: parent
            
            onReleased: {
                parent.x = parent.originalX
                parent.y = parent.originalY
            }
        }
    }
    
    // 拖拽到目标区域
    Rectangle {
        id: dropZone
        width: 200
        height: 200
        color: dragTarget.Drag.active ? "#E8F5E9" : "#F5F5F5"
        border.color: "#4CAF50"
        border.width: 3
        radius: 10
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 50
        
        Text {
            text: "拖拽目标区域"
            anchors.centerIn: parent
            color: "#666"
            font.pixelSize: 16
        }
        
        DropArea {
            anchors.fill: parent
            
            onEntered: {
                parent.color = "#C8E6C9"
            }
            
            onExited: {
                parent.color = "#F5F5F5"
            }
            
            onDropped: {
                console.log("对象已放入区域")
                parent.color = "#A5D6A7"
            }
        }
    }
    
    Rectangle {
        id: dragTarget
        width: 80
        height: 80
        color: "#9C27B0"
        radius: 10
        x: 100
        y: 400
        
        Text {
            text: "拖我"
            anchors.centerIn: parent
            color: "white"
        }
        
        Drag.active: dragArea.drag.active
        Drag.hotSpot.x: width / 2
        Drag.hotSpot.y: height / 2
        
        MouseArea {
            id: dragArea
            anchors.fill: parent
            drag.target: parent
            
            onReleased: {
                parent.Drag.drop()
            }
        }
    }
}
```

### 5.2 键盘事件处理

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "white"
    focus: true  // 获取焦点以接收键盘事件
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        Text {
            text: "在窗口中按下键盘"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        Rectangle {
            width: 400
            height: 60
            color: "#E3F2FD"
            border.color: "#2196F3"
            border.width: 2
            radius: 8
            
            Text {
                id: keyDisplay
                text: "等待按键..."
                anchors.centerIn: parent
                font.pixelSize: 18
            }
        }
        
        Rectangle {
            width: 400
            height: 150
            color: "#F5F5F5"
            border.color: "#E0E0E0"
            border.width: 1
            radius: 8
            
            Text {
                id: infoText
                anchors.fill: parent
                anchors.margins: 15
                wrapMode: Text.WordWrap
                font.pixelSize: 14
            }
        }
        
        // 控制的方块
        Rectangle {
            id: controlledBox
            width: 60
            height: 60
            color: "#4CAF50"
            radius: 5
            x: 170
            y: 0
            
            Text {
                text: "WASD"
                anchors.centerIn: parent
                color: "white"
                font.bold: true
            }
            
            Behavior on x { NumberAnimation { duration: 100 } }
            Behavior on y { NumberAnimation { duration: 100 } }
        }
    }
    
    // 键盘事件处理
    Keys.onPressed: function(event) {
        keyDisplay.text = "按下: " + event.text + " (键码: " + event.key + ")"
        
        var info = "修饰键: "
        if (event.modifiers & Qt.ShiftModifier) info += "Shift "
        if (event.modifiers & Qt.ControlModifier) info += "Ctrl "
        if (event.modifiers & Qt.AltModifier) info += "Alt "
        
        info += "\n自动重复: " + event.isAutoRepeat
        info += "\n原生扫描码: " + event.nativeScanCode
        
        infoText.text = info
        
        // 使用 WASD 控制方块移动
        var step = 10
        switch(event.key) {
            case Qt.Key_W:
                controlledBox.y = Math.max(0, controlledBox.y - step)
                break
            case Qt.Key_S:
                controlledBox.y = Math.min(90, controlledBox.y + step)
                break
            case Qt.Key_A:
                controlledBox.x = Math.max(0, controlledBox.x - step)
                break
            case Qt.Key_D:
                controlledBox.x = Math.min(340, controlledBox.x + step)
                break
            case Qt.Key_Space:
                controlledBox.color = Qt.rgba(Math.random(), Math.random(), Math.random(), 1)
                break
        }
        
        event.accepted = true
    }
    
    Keys.onReleased: function(event) {
        keyDisplay.text = "释放: " + event.text
    }
    
    // 特定按键处理
    Keys.onReturnPressed: {
        console.log("Enter 键被按下")
    }
    
    Keys.onEscapePressed: {
        console.log("ESC 键被按下")
    }
    
    Keys.onDeletePressed: {
        console.log("Delete 键被按下")
    }
}
```

### 5.3 TextInput - 单行文本输入

```qml
import QtQuick

Rectangle {
    width: 600
    height: 800
    color: "#f5f5f5"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        width: 500
        
        // 基本文本输入
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.color: textInput1.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 5
            
            TextInput {
                id: textInput1
                anchors.fill: parent
                anchors.margins: 10
                font.pixelSize: 16
                verticalAlignment: TextInput.AlignVCenter
                
                // 占位符文本
                Text {
                    text: "请输入用户名..."
                    color: "#999"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                    visible: parent.text.length === 0
                }
            }
        }
        
        // 密码输入
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.color: passwordInput.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 5
            
            Row {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10
                
                TextInput {
                    id: passwordInput
                    width: parent.width - 40
                    height: parent.height
                    font.pixelSize: 16
                    echoMode: showPassword ? TextInput.Normal : TextInput.Password
                    verticalAlignment: TextInput.AlignVCenter
                    
                    property bool showPassword: false
                }
                
                Rectangle {
                    width: 30
                    height: 30
                    color: "transparent"
                    anchors.verticalCenter: parent.verticalCenter
                    
                    Text {
                        text: passwordInput.showPassword ? "🙈" : "👁"
                        anchors.centerIn: parent
                        font.pixelSize: 20
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            passwordInput.showPassword = !passwordInput.showPassword
                        }
                    }
                }
            }
        }
        
        // 数字输入
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.color: numberInput.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 5
            
            TextInput {
                id: numberInput
                anchors.fill: parent
                anchors.margins: 10
                font.pixelSize: 16
                validator: IntValidator { bottom: 0; top: 999 }
                verticalAlignment: TextInput.AlignVCenter
                
                Text {
                    text: "仅数字 (0-999)"
                    color: "#999"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                    visible: parent.text.length === 0
                }
            }
        }
        
        // Email 验证
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.color: emailInput.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 5
            
            TextInput {
                id: emailInput
                anchors.fill: parent
                anchors.margins: 10
                font.pixelSize: 16
                validator: RegularExpressionValidator {
                    regularExpression: /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/
                }
                verticalAlignment: TextInput.AlignVCenter
                
                Text {
                    text: "邮箱地址"
                    color: "#999"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                    visible: parent.text.length === 0
                }
            }
            
            Text {
                text: emailInput.acceptableInput ? "✓" : "✗"
                color: emailInput.acceptableInput ? "#4CAF50" : "#F44336"
                font.pixelSize: 24
                anchors.right: parent.right
                anchors.rightMargin: 15
                anchors.verticalCenter: parent.verticalCenter
                visible: emailInput.text.length > 0
            }
        }
        
        // 字符计数
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.color: limitedInput.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 5
            
            TextInput {
                id: limitedInput
                anchors.fill: parent
                anchors.margins: 10
                anchors.rightMargin: 60
                font.pixelSize: 16
                maximumLength: 20
                verticalAlignment: TextInput.AlignVCenter
                
                Text {
                    text: "最多20个字符"
                    color: "#999"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                    visible: parent.text.length === 0
                }
            }
            
            Text {
                text: limitedInput.text.length + "/20"
                color: limitedInput.text.length >= 20 ? "#F44336" : "#666"
                font.pixelSize: 14
                anchors.right: parent.right
                anchors.rightMargin: 10
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        
        // 显示所有输入内容
        Rectangle {
            width: parent.width
            height: 200
            color: "white"
            border.color: "#E0E0E0"
            border.width: 1
            radius: 5
            
            Column {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                Text {
                    text: "输入汇总："
                    font.pixelSize: 18
                    font.bold: true
                }
                
                Text {
                    text: "用户名: " + textInput1.text
                    font.pixelSize: 14
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
                
                Text {
                    text: "密码: " + (passwordInput.text.length > 0 ? "•".repeat(passwordInput.text.length) : "")
                    font.pixelSize: 14
                }
                
                Text {
                    text: "数字: " + numberInput.text
                    font.pixelSize: 14
                }
                
                Text {
                    text: "邮箱: " + emailInput.text + 
                          (emailInput.acceptableInput ? " ✓" : " ✗")
                    font.pixelSize: 14
                    color: emailInput.acceptableInput ? "#4CAF50" : "#F44336"
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
                
                Text {
                    text: "限制文本: " + limitedInput.text
                    font.pixelSize: 14
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }
        }
    }
}
```

### 5.4 TextEdit - 多行文本编辑

```qml
import QtQuick

Rectangle {
    width: 700
    height: 600
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        Text {
            text: "多行文本编辑器"
            font.pixelSize: 24
            font.bold: true
        }
        
        // 多行文本编辑器
        Rectangle {
            width: parent.width
            height: 300
            color: "white"
            border.color: textEdit.activeFocus ? "#2196F3" : "#E0E0E0"
            border.width: 2
            radius: 8
            
            Flickable {
                id: flickable
                anchors.fill: parent
                anchors.margins: 15
                contentWidth: textEdit.paintedWidth
                contentHeight: textEdit.paintedHeight
                clip: true
                
                TextEdit {
                    id: textEdit
                    width: flickable.width
                    height: flickable.height
                    font.pixelSize: 16
                    wrapMode: TextEdit.Wrap
                    selectByMouse: true
                    
                    text: "这是一个多行文本编辑器。\n\n" +
                          "你可以：\n" +
                          "• 输入多行文本\n" +
                          "• 使用 Ctrl+A 全选\n" +
                          "• 使用 Ctrl+C/V 复制粘贴\n" +
                          "• 鼠标选择文本\n\n" +
                          "试着输入更多内容吧！"
                    
                    onTextChanged: {
                        wordCount.updateCount()
                    }
                }
            }
            
            // 滚动条指示器
            Rectangle {
                width: 8
                height: parent.height * (flickable.height / flickable.contentHeight)
                color: "#BDBDBD"
                radius: 4
                anchors.right: parent.right
                anchors.rightMargin: 2
                y: flickable.contentY * (parent.height / flickable.contentHeight)
                visible: flickable.contentHeight > flickable.height
            }
        }
        
        // 工具栏
        Row {
            spacing: 10
            
            Rectangle {
                width: 80
                height: 35
                color: "#2196F3"
                radius: 5
                
                Text {
                    text: "加粗"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        textEdit.font.bold = !textEdit.font.bold
                    }
                }
            }
            
            Rectangle {
                width: 80
                height: 35
                color: "#4CAF50"
                radius: 5
                
                Text {
                    text: "斜体"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        textEdit.font.italic = !textEdit.font.italic
                    }
                }
            }
            
            Rectangle {
                width: 80
                height: 35
                color: "#FF9800"
                radius: 5
                
                Text {
                    text: "清除"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        textEdit.text = ""
                    }
                }
            }
        }
        
        // 统计信息
        Rectangle {
            width: parent.width
            height: 80
            color: "white"
            border.color: "#E0E0E0"
            border.width: 1
            radius: 8
            
            Row {
                anchors.centerIn: parent
                spacing: 40
                
                Column {
                    Text {
                        text: "字符数"
                        font.pixelSize: 12
                        color: "#666"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Text {
                        id: charCount
                        text: textEdit.text.length
                        font.pixelSize: 24
                        font.bold: true
                        color: "#2196F3"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                
                Column {
                    Text {
                        text: "单词数"
                        font.pixelSize: 12
                        color: "#666"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Text {
                        id: wordCount
                        text: "0"
                        font.pixelSize: 24
                        font.bold: true
                        color: "#4CAF50"
                        anchors.horizontalCenter: parent.horizontalCenter
                        
                        function updateCount() {
                            var words = textEdit.text.trim().split(/\s+/)
                            text = textEdit.text.trim().length === 0 ? 0 : words.length
                        }
                    }
                }
                
                Column {
                    Text {
                        text: "行数"
                        font.pixelSize: 12
                        color: "#666"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Text {
                        text: textEdit.lineCount
                        font.pixelSize: 24
                        font.bold: true
                        color: "#FF9800"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }
    }
}
```

### 5.5 触摸手势处理

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f0f0f0"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        Text {
            text: "多点触摸手势示例"
            font.pixelSize: 24
            font.bold: true
        }
        
        // 捏合缩放
        Rectangle {
            width: 700
            height: 220
            color: "white"
            radius: 10
            
            Rectangle {
                id: pinchTarget
                width: 100
                height: 100
                color: "#2196F3"
                radius: 10
                anchors.centerIn: parent
                
                transform: [
                    Scale {
                        id: pinchScale
                        origin.x: pinchTarget.width / 2
                        origin.y: pinchTarget.height / 2
                        xScale: 1
                        yScale: 1
                    },
                    Rotation {
                        id: pinchRotation
                        origin.x: pinchTarget.width / 2
                        origin.y: pinchTarget.height / 2
                        angle: 0
                    }
                ]
                
                Text {
                    text: "捏合缩放\n旋转"
                    anchors.centerIn: parent
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                }
            }
            
            PinchArea {
                anchors.fill: parent
                pinch.target: pinchTarget
                pinch.minimumScale: 0.5
                pinch.maximumScale: 3.0
                pinch.minimumRotation: -180
                pinch.maximumRotation: 180
                
                onPinchStarted: {
                    pinchTarget.color = "#1976D2"
                }
                
                onPinchFinished: {
                    pinchTarget.color = "#2196F3"
                }
                
                onPinchUpdated: function(pinch) {
                    pinchScale.xScale = pinch.scale
                    pinchScale.yScale = pinch.scale
                    pinchRotation.angle = pinch.rotation
                }
            }
            
            Text {
                text: "缩放: " + pinchScale.xScale.toFixed(2) + "x, 旋转: " + pinchRotation.angle.toFixed(0) + "°"
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 15
                font.pixelSize: 14
            }
        }
        
        // 多点触摸
        Rectangle {
            width: 700
            height: 220
            color: "white"
            radius: 10
            
            MultiPointTouchArea {
                anchors.fill: parent
                minimumTouchPoints: 1
                maximumTouchPoints: 5
                
                touchPoints: [
                    TouchPoint { id: point1 },
                    TouchPoint { id: point2 },
                    TouchPoint { id: point3 },
                    TouchPoint { id: point4 },
                    TouchPoint { id: point5 }
                ]
                
                onPressed: function(touchPoints) {
                    console.log("触摸点数: " + touchPoints.length)
                }
            }
            
            // 显示触摸点
            Repeater {
                model: [point1, point2, point3, point4, point5]
                
                Rectangle {
                    width: 60
                    height: 60
                    radius: 30
                    color: "#4CAF50"
                    opacity: 0.7
                    x: modelData.x - 30
                    y: modelData.y - 30
                    visible: modelData.pressed
                    
                    Text {
                        text: index + 1
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 20
                        font.bold: true
                    }
                }
            }
            
            Text {
                text: "尝试多指触摸屏幕"
                anchors.centerIn: parent
                font.pixelSize: 18
                color: "#999"
            }
        }
    }
}
```

---

## 第六章：模型、视图与委托

### 6.1 ListView - 列表视图

```qml
import QtQuick

Rectangle {
    width: 400
    height: 600
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        Text {
            text: "联系人列表"
            font.pixelSize: 24
            font.bold: true
        }
        
        // 简单列表
        Rectangle {
            width: parent.width
            height: 500
            color: "white"
            radius: 10
            
            ListView {
                id: listView
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8
                clip: true
                
                model: ListModel {
                    ListElement {
                        name: "张三"
                        phone: "138-0000-0001"
                        avatar: "👨"
                    }
                    ListElement {
                        name: "李四"
                        phone: "138-0000-0002"
                        avatar: "👩"
                    }
                    ListElement {
                        name: "王五"
                        phone: "138-0000-0003"
                        avatar: "👨‍💼"
                    }
                    ListElement {
                        name: "赵六"
                        phone: "138-0000-0004"
                        avatar: "👩‍💼"
                    }
                    ListElement {
                        name: "钱七"
                        phone: "138-0000-0005"
                        avatar: "👨‍🎓"
                    }
                }
                
                delegate: Rectangle {
                    width: listView.width - 20
                    height: 80
                    color: "#fafafa"
                    radius: 8
                    
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        // 头像
                        Rectangle {
                            width: 50
                            height: 50
                            color: "#2196F3"
                            radius: 25
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: model.avatar
                                anchors.centerIn: parent
                                font.pixelSize: 28
                            }
                        }
                        
                        // 信息
                        Column {
                            width: parent.width - 80
                            spacing: 5
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: model.name
                                font.pixelSize: 18
                                font.bold: true
                            }
                            
                            Text {
                                text: model.phone
                                font.pixelSize: 14
                                color: "#666"
                            }
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            listView.currentIndex = index
                            console.log("选中: " + model.name)
                        }
                    }
                    
                    // 选中指示器
                    Rectangle {
                        width: 4
                        height: parent.height - 10
                        color: "#2196F3"
                        anchors.left: parent.left
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                        radius: 2
                        visible: ListView.isCurrentItem
                    }
                }
                
                // 滚动条
                ScrollBar {
                    anchors.right: parent.right
                    anchors.rightMargin: 2
                    height: parent.height
                    size: listView.height / listView.contentHeight
                    position: listView.contentY / listView.contentHeight
                    active: true
                }
            }
        }
    }
    
    // 简单滚动条组件
    Component {
        id: scrollBarComponent
        Rectangle {
            property real size: 0.3
            property real position: 0
            property bool active: false
            
            width: 8
            color: active ? "#BDBDBD" : "#E0E0E0"
            radius: 4
            y: parent.height * position
            height: parent.height * size
            
            Behavior on color {
                ColorAnimation { duration: 150 }
            }
        }
    }
}
```

更复杂的 ListView 示例：

```qml
import QtQuick

Rectangle {
    width: 450
    height: 700
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        // 标题栏
        Row {
            width: parent.width
            spacing: 10
            
            Text {
                text: "新闻列表"
                font.pixelSize: 24
                font.bold: true
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 80
                height: 35
                color: "#2196F3"
                radius: 5
                anchors.verticalCenter: parent.verticalCenter
                
                Text {
                    text: "刷新"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        console.log("刷新列表")
                    }
                }
            }
        }
        
        // 新闻列表
        Rectangle {
            width: parent.width
            height: 600
            color: "white"
            radius: 10
            
            ListView {
                id: newsListView
                anchors.fill: parent
                anchors.margins: 10
                spacing: 15
                clip: true
                
                // 下拉刷新指示器
                header: Rectangle {
                    width: newsListView.width
                    height: 60
                    color: "transparent"
                    visible: newsListView.contentY < -80
                    
                    Text {
                        text: "释放以刷新..."
                        anchors.centerIn: parent
                        font.pixelSize: 14
                        color: "#2196F3"
                    }
                }
                
                model: ListModel {
                    ListElement {
                        title: "Qt 6.8 正式发布"
                        summary: "Qt 公司发布了最新版本的 Qt 框架，带来多项新特性和性能改进。"
                        time: "2小时前"
                        image: "🎉"
                        category: "技术"
                    }
                    ListElement {
                        title: "QML 性能优化技巧"
                        summary: "本文介绍了几种有效的 QML 性能优化方法，帮助开发者提升应用性能。"
                        time: "5小时前"
                        image: "⚡"
                        category: "教程"
                    }
                    ListElement {
                        title: "跨平台开发最佳实践"
                        summary: "探讨如何使用 Qt Quick 开发真正的跨平台应用程序。"
                        time: "1天前"
                        image: "🌐"
                        category: "开发"
                    }
                    ListElement {
                        title: "Qt Quick Controls 指南"
                        summary: "深入了解 Qt Quick Controls 的使用方法和自定义技巧。"
                        time: "2天前"
                        image: "🎨"
                        category: "教程"
                    }
                    ListElement {
                        title: "嵌入式 Qt 应用开发"
                        summary: "在嵌入式设备上开发 Qt 应用的经验分享。"
                        time: "3天前"
                        image: "🔧"
                        category: "嵌入式"
                    }
                }
                
                delegate: Rectangle {
                    width: newsListView.width - 20
                    height: 120
                    color: "#fafafa"
                    radius: 8
                    
                    // 添加阴影效果
                    layer.enabled: true
                    layer.effect: ShaderEffect {
                        property real shadowOpacity: 0.1
                    }
                    
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        // 图标
                        Rectangle {
                            width: 90
                            height: 90
                            color: "#E3F2FD"
                            radius: 8
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: model.image
                                anchors.centerIn: parent
                                font.pixelSize: 48
                            }
                        }
                        
                        // 内容
                        Column {
                            width: parent.width - 120
                            spacing: 8
                            anchors.verticalCenter: parent.verticalCenter
                            
                            // 分类标签
                            Rectangle {
                                width: categoryText.width + 16
                                height: 22
                                color: "#2196F3"
                                radius: 11
                                
                                Text {
                                    id: categoryText
                                    text: model.category
                                    anchors.centerIn: parent
                                    color: "white"
                                    font.pixelSize: 11
                                }
                            }
                            
                            // 标题
                            Text {
                                text: model.title
                                font.pixelSize: 16
                                font.bold: true
                                width: parent.width
                                elide: Text.ElideRight
                            }
                            
                            // 摘要
                            Text {
                                text: model.summary
                                font.pixelSize: 12
                                color: "#666"
                                width: parent.width
                                maximumLineCount: 2
                                wrapMode: Text.WordWrap
                                elide: Text.ElideRight
                            }
                            
                            // 时间
                            Text {
                                text: model.time
                                font.pixelSize: 11
                                color: "#999"
                            }
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("查看新闻: " + model.title)
                        }
                        onPressed: {
                            parent.color = "#eeeeee"
                        }
                        onReleased: {
                            parent.color = "#fafafa"
                        }
                    }
                }
                
                // 页脚
                footer: Rectangle {
                    width: newsListView.width
                    height: 50
                    color: "transparent"
                    
                    Text {
                        text: "已加载全部内容"
                        anchors.centerIn: parent
                        font.pixelSize: 12
                        color: "#999"
                    }
                }
            }
        }
    }
}
```

### 6.2 GridView - 网格视图

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        Text {
            text: "图片画廊"
            font.pixelSize: 24
            font.bold: true
        }
        
        Rectangle {
            width: parent.width
            height: 530
            color: "white"
            radius: 10
            
            GridView {
                id: gridView
                anchors.fill: parent
                anchors.margins: 15
                cellWidth: 180
                cellHeight: 180
                clip: true
                
                model: ListModel {
                    ListElement { title: "风景1"; emoji: "🏔️"; color: "#E3F2FD" }
                    ListElement { title: "风景2"; emoji: "🏖️"; color: "#E8F5E9" }
                    ListElement { title: "风景3"; emoji: "🌅"; color: "#FFF3E0" }
                    ListElement { title: "风景4"; emoji: "🌃"; color: "#F3E5F5" }
                    ListElement { title: "风景5"; emoji: "🏞️"; color: "#E0F2F1" }
                    ListElement { title: "风景6"; emoji: "🌄"; color: "#FCE4EC" }
                    ListElement { title: "风景7"; emoji: "🏕️"; color: "#FFF9C4" }
                    ListElement { title: "风景8"; emoji: "🗻"; color: "#E1F5FE" }
                    ListElement { title: "风景9"; emoji: "🌋"; color: "#FFEBEE" }
                    ListElement { title: "风景10"; emoji: "⛰️"; color: "#F1F8E9" }
                    ListElement { title: "风景11"; emoji: "🏝️"; color: "#E0F7FA" }
                    ListElement { title: "风景12"; emoji: "🏜️"; color: "#FFF8E1" }
                }
                
                delegate: Rectangle {
                    width: 170
                    height: 170
                    color: model.color
                    radius: 12
                    
                    Column {
                        anchors.centerIn: parent
                        spacing: 10
                        
                        Text {
                            text: model.emoji
                            font.pixelSize: 64
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        
                        Text {
                            text: model.title
                            font.pixelSize: 16
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                    
                    // 选中效果
                    Rectangle {
                        anchors.fill: parent
                        color: "transparent"
                        border.color: "#2196F3"
                        border.width: 3
                        radius: parent.radius
                        visible: GridView.isCurrentItem
                    }
                    
                    // 鼠标悬停效果
                    Rectangle {
                        anchors.fill: parent
                        color: "#40000000"
                        radius: parent.radius
                        opacity: mouseArea.containsMouse ? 1 : 0
                        
                        Behavior on opacity {
                            NumberAnimation { duration: 200 }
                        }
                        
                        Text {
                            text: "查看"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 18
                            font.bold: true
                        }
                    }
                    
                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            gridView.currentIndex = index
                            console.log("选中: " + model.title)
                        }
                    }
                    
                    // 添加动画
                    scale: mouseArea.pressed ? 0.95 : 1.0
                    
                    Behavior on scale {
                        NumberAnimation { duration: 100 }
                    }
                }
                
                // 高亮项
                highlight: Rectangle {
                    color: "transparent"
                    border.color: "#FF9800"
                    border.width: 4
                    radius: 12
                }
                
                highlightFollowsCurrentItem: true
            }
        }
    }
}
```

### 6.3 PathView - 路径视图

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#212121"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        Text {
            text: "3D 轮播效果"
            font.pixelSize: 32
            font.bold: true
            color: "white"
            anchors.horizontalCenter: parent.horizontalCenter
        }
        
        PathView {
            id: pathView
            width: 700
            height: 400
            
            model: ListModel {
                ListElement { title: "卡片 1"; color: "#F44336" }
                ListElement { title: "卡片 2"; color: "#E91E63" }
                ListElement { title: "卡片 3"; color: "#9C27B0" }
                ListElement { title: "卡片 4"; color: "#673AB7" }
                ListElement { title: "卡片 5"; color: "#3F51B5" }
                ListElement { title: "卡片 6"; color: "#2196F3" }
                ListElement { title: "卡片 7"; color: "#03A9F4" }
                ListElement { title: "卡片 8"; color: "#00BCD4" }
            }
            
            delegate: Rectangle {
                id: delegateItem
                width: 250
                height: 350
                color: model.color
                radius: 15
                
                scale: PathView.iconScale
                opacity: PathView.iconOpacity
                z: PathView.iconZ
                
                Column {
                    anchors.centerIn: parent
                    spacing: 20
                    
                    Text {
                        text: "📱"
                        font.pixelSize: 100
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: model.title
                        font.pixelSize: 28
                        font.bold: true
                        color: "white"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: "点击查看详情"
                        font.pixelSize: 14
                        color: "white"
                        opacity: 0.7
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pathView.currentIndex = index
                    }
                }
                
                transform: Rotation {
                    origin.x: delegateItem.width / 2
                    origin.y: delegateItem.height / 2
                    axis { x: 0; y: 1; z: 0 }
                    angle: delegateItem.PathView.iconAngle
                }
            }
            
            path: Path {
                startX: -100
                startY: 200
                
                PathAttribute { name: "iconScale"; value: 0.6 }
                PathAttribute { name: "iconOpacity"; value: 0.4 }
                PathAttribute { name: "iconZ"; value: 0 }
                PathAttribute { name: "iconAngle"; value: 70 }
                
                PathLine { x: 200; y: 150 }
                
                PathAttribute { name: "iconScale"; value: 0.8 }
                PathAttribute { name: "iconOpacity"; value: 0.7 }
                PathAttribute { name: "iconZ"; value: 10 }
                PathAttribute { name: "iconAngle"; value: 40 }
                
                PathLine { x: 350; y: 200 }
                
                PathAttribute { name: "iconScale"; value: 1.0 }
                PathAttribute { name: "iconOpacity"; value: 1.0 }
                PathAttribute { name: "iconZ"; value: 100 }
                PathAttribute { name: "iconAngle"; value: 0 }
                
                PathLine { x: 500; y: 150 }
                
                PathAttribute { name: "iconScale"; value: 0.8 }
                PathAttribute { name: "iconOpacity"; value: 0.7 }
                PathAttribute { name: "iconZ"; value: 10 }
                PathAttribute { name: "iconAngle"; value: -40 }
                
                PathLine { x: 800; y: 200 }
                
                PathAttribute { name: "iconScale"; value: 0.6 }
                PathAttribute { name: "iconOpacity"; value: 0.4 }
                PathAttribute { name: "iconZ"; value: 0 }
                PathAttribute { name: "iconAngle"; value: -70 }
            }
            
            pathItemCount: 7
            preferredHighlightBegin: 0.5
            preferredHighlightEnd: 0.5
        }
        
        // 指示器
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10
            
            Repeater {
                model: pathView.count
                
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: pathView.currentIndex === index ? "white" : "#666"
                    
                    Behavior on color {
                        ColorAnimation { duration: 200 }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            pathView.currentIndex = index
                        }
                    }
                }
            }
        }
    }
}
```

### 6.4 Repeater - 重复器

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        // 使用数字模型
        Column {
            spacing: 10
            
            Text {
                text: "数字模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }
            
            Row {
                spacing: 10
                
                Repeater {
                    model: 10
                    
                    Rectangle {
                        width: 50
                        height: 50
                        color: "#2196F3"
                        radius: 5
                        
                        Text {
                            text: index
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 20
                            font.bold: true
                        }
                    }
                }
            }
        }
        
        // 使用列表模型
        Column {
            spacing: 10
            
            Text {
                text: "列表模型 Repeater"
                font.pixelSize: 18
                font.bold: true
            }
            
            Column {
                spacing: 8
                
                Repeater {
                    model: ListModel {
                        ListElement { itemName: "首页"; icon: "🏠" }
                        ListElement { itemName: "搜索"; icon: "🔍" }
                        ListElement { itemName: "收藏"; icon: "⭐" }
                        ListElement { itemName: "设置"; icon: "⚙️" }
                    }
                    
                    Rectangle {
                        width: 540
                        height: 50
                        color: "#ffffff"
                        radius: 8
                        border.color: "#e0e0e0"
                        border.width: 1
                        
                        Row {
                            anchors.fill: parent
                            anchors.margins: 15
                            spacing: 15
                            
                            Text {
                                text: model.icon
                                font.pixelSize: 24
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            
                            Text {
                                text: model.itemName
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: parent.color = "#f5f5f5"
                            onExited: parent.color = "#ffffff"
                            onClicked: console.log("点击: " + model.itemName)
                        }
                    }
                }
            }
        }
        
        // 使用 JavaScript 数组
        Column {
            spacing: 10
            
            Text {
                text: "JavaScript 数组"
                font.pixelSize: 18
                font.bold: true
            }
            
            Grid {
                columns: 4
                spacing: 10
                
                Repeater {
                    model: ["红", "橙", "黄", "绿", "青", "蓝", "紫", "粉"]
                    
                    Rectangle {
                        width: 60
                        height: 60
                        color: getColor(modelData)
                        radius: 30
                        
                        Text {
                            text: modelData
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 16
                            font.bold: true
                        }
                        
                        function getColor(name) {
                            var colors = {
                                "红": "#F44336", "橙": "#FF9800",
                                "黄": "#FFEB3B", "绿": "#4CAF50",
                                "青": "#00BCD4", "蓝": "#2196F3",
                                "紫": "#9C27B0", "粉": "#E91E63"
                            }
                            return colors[name] || "#999"
                        }
                    }
                }
            }
        }
    }
}
```

### 6.5 动态模型操作

```qml
import QtQuick

Rectangle {
    width: 500
    height: 700
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20
        
        Text {
            text: "待办事项列表"
            font.pixelSize: 24
            font.bold: true
        }
        
        // 输入区域
        Row {
            width: parent.width
            spacing: 10
            
            Rectangle {
                width: parent.width - 90
                height: 45
                color: "white"
                border.color: "#e0e0e0"
                border.width: 1
                radius: 8
                
                TextInput {
                    id: taskInput
                    anchors.fill: parent
                    anchors.margins: 15
                    font.pixelSize: 14
                    verticalAlignment: TextInput.AlignVCenter
                    
                    Text {
                        text: "添加新任务..."
                        color: "#999"
                        font.pixelSize: 14
                        anchors.verticalCenter: parent.verticalCenter
                        visible: parent.text.length === 0
                    }
                    
                    Keys.onReturnPressed: {
                        addTask()
                    }
                }
            }
            
            Rectangle {
                width: 80
                height: 45
                color: "#2196F3"
                radius: 8
                
                Text {
                    text: "添加"
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 14
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: addTask()
                }
            }
        }
        
        // 任务列表
        Rectangle {
            width: parent.width
            height: 550
            color: "white"
            radius: 10
            
            ListView {
                id: taskListView
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8
                clip: true
                
                model: ListModel {
                    id: taskModel
                    ListElement { task: "学习 QML 基础"; completed: false }
                    ListElement { task: "完成项目文档"; completed: false }
                    ListElement { task: "代码审查"; completed: true }
                }
                
                delegate: Rectangle {
                    width: taskListView.width - 20
                    height: 60
                    color: "#fafafa"
                    radius: 8
                    
                    Row {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 15
                        
                        // 完成状态复选框
                        Rectangle {
                            width: 30
                            height: 30
                            color: model.completed ? "#4CAF50" : "transparent"
                            border.color: model.completed ? "#4CAF50" : "#999"
                            border.width: 2
                            radius: 15
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: "✓"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 18
                                font.bold: true
                                visible: model.completed
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    taskModel.setProperty(index, "completed", !model.completed)
                                }
                            }
                        }
                        
                        // 任务文本
                        Text {
                            text: model.task
                            font.pixelSize: 16
                            font.strikeout: model.completed
                            color: model.completed ? "#999" : "#333"
                            width: parent.width - 100
                            elide: Text.ElideRight
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        // 删除按钮
                        Rectangle {
                            width: 35
                            height: 35
                            color: "#F44336"
                            radius: 18
                            anchors.verticalCenter: parent.verticalCenter
                            
                            Text {
                                text: "×"
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 24
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    taskModel.remove(index)
                                }
                            }
                        }
                    }
                }
            }
        }
        
        // 统计信息
        Row {
            width: parent.width
            spacing: 20
            
            Text {
                text: "总计: " + taskModel.count
                font.pixelSize: 14
                color: "#666"
            }
            
            Text {
                text: "已完成: " + getCompletedCount()
                font.pixelSize: 14
                color: "#4CAF50"
            }
            
            function getCompletedCount() {
                var count = 0
                for (var i = 0; i < taskModel.count; i++) {
                    if (taskModel.get(i).completed) {
                        count++
                    }
                }
                return count
            }
        }
    }
    
    function addTask() {
        if (taskInput.text.trim().length > 0) {
            taskModel.append({
                task: taskInput.text,
                completed: false
            })
            taskInput.text = ""
        }
    }
}
```


### 6.6 TableView - 表格视图 (带翻页)

  `TableView` 是 Qt Quick Controls 模块中用于显示表格数据的组件。它非常适合展示结构化的、多列的数据。与 `ListView` 不同，`TableView` 允许你定义多个 `TableViewColumn`，每个列都可以有自己的标题 (header) 和委托 (delegate)。

    当数据量很大时，一次性加载所有数据到视图中会导致性能问题。实现“翻页”是解决这个问题的常用策略。

```qml
import QtQuick
import QtQuick.Controls

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"

    // 1. 完整的数据源模型 (例如，包含 100+ 条数据)
    ListModel {
        id: fullDataModel
        
        // 在组件加载完成后，动态填充100条模拟数据
        Component.onCompleted: {
            for (var i = 1; i <= 100; i++) {
                append({
                    col_id: "ID-" + i,
                    col_name: "项目 " + i,
                    col_status: (i % 3 === 0) ? "已完成" : "进行中",
                    col_progress: Math.floor(Math.random() * 100)
                });
            }
            // 初始加载第一页数据
            paginationLogic.updatePagedView();
        }
    }

    // 2. 用于显示在 TableView 上的“分页后”的模型
    ListModel {
        id: pagedDataModel
    }

    // 3. 翻页逻辑和状态管理
    QtObject {
        id: paginationLogic

        property int itemsPerPage: 10 // 每页显示10条
        property int currentPage: 1
        property int totalItems: fullDataModel.count
        property int totalPages: Math.ceil(totalItems / itemsPerPage)

        // 核心函数：根据当前页码更新 pagedDataModel
        function updatePagedView() {
            // 1. 清空当前页数据
            pagedDataModel.clear();

            // 2. 计算当前页在 fullDataModel 中的起始和结束索引
            var startIndex = (currentPage - 1) * itemsPerPage;
            var endIndex = Math.min(startIndex + itemsPerPage, totalItems);

            // 3. 遍历 fullDataModel，将对应数据添加到 pagedDataModel
            for (var i = startIndex; i < endIndex; i++) {
                pagedDataModel.append(fullDataModel.get(i));
            }
        }

        // 上一页
        function prevPage() {
            if (currentPage > 1) {
                currentPage--;
                updatePagedView();
            }
        }

        // 下一页
        function nextPage() {
            if (currentPage < totalPages) {
                currentPage++;
                updatePagedView();
            }
        }
    }

    // ------------------
    // 界面布局
    // ------------------
    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Text {
            text: "表格视图 (带翻页)"
            font.pixelSize: 24
            font.bold: true
        }

        // 4. TableView 组件
        TableView {
            id: tableView
            width: parent.width
            height: 450 // 固定高度
            clip: true

            // 绑定到“分页后”的模型
            model: pagedDataModel

            // 5. 定义列
            TableViewColumn {
                role: "col_id"
                title: "ID"
                width: 100
                delegate: Text {
                    text: model.col_id
                    padding: 8
                }
            }

            TableViewColumn {
                role: "col_name"
                title: "项目名称"
                width: 250
                delegate: Text {
                    text: model.col_name
                    padding: 8
                    font.bold: true
                }
            }

            TableViewColumn {
                role: "col_status"
                title: "状态"
                width: 150
                delegate: Text {
                    text: model.col_status
                    padding: 8
                    color: model.col_status === "已完成" ? "green" : "orange"
                }
            }

            TableViewColumn {
                role: "col_progress"
                title: "进度"
                width: 150
                delegate: Rectangle {
                    // 简单的进度条委托
                    width: 100
                    height: 10
                    color: "#e0e0e0"
                    radius: 5
                    anchors.verticalCenter: parent.verticalCenter
                    
                    Rectangle {
                        width: parent.width * (model.col_progress / 100)
                        height: parent.height
                        color: "#2196F3"
                        radius: 5
                    }
                    Text {
                        text: model.col_progress + "%"
                        anchors.left: parent.right
                        anchors.leftMargin: 8
                        anchors.verticalCenter: parent.verticalCenter
                        font.pixelSize: 12
                    }
                }
            }
        }

        // 6. 翻页控制 UI
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Button {
                text: "上一页"
                enabled: paginationLogic.currentPage > 1
                onClicked: paginationLogic.prevPage()
            }

            Text {
                text: "第 " + paginationLogic.currentPage + " / " + paginationLogic.totalPages + " 页"
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: 14
            }

            Button {
                text: "下一页"
                enabled: paginationLogic.currentPage < paginationLogic.totalPages
                onClicked: paginationLogic.nextPage()
            }
        }
    }
}
```

### 技术实现要点

上述代码展示了在 QML 中实现 `TableView` 翻页的一种核心策略。重点在于**数据模型的分离**：

1.  **双模型策略 (Data Separation)**

      * `fullDataModel` (完整模型): 这是一个 `ListModel`，它持有所有的数据（例如从数据库或网络 API 获取的 100 条记录）。它不直接与 `TableView` 绑定。
      * `pagedDataModel` (分页模型): 这是另一个 `ListModel`，它只持有当前页面需要显示的数据（例如 10 条记录）。`TableView` 的 `model` 属性**绑定到这个模型**。

2.  **状态管理 (State Management)**

      * 使用一个 `QtObject` (或在根组件上定义 `property`) 来管理翻页所需的状态：
          * `itemsPerPage`: 每页显示多少条。
          * `currentPage`: 当前在哪一页。
          * `totalItems`: 总数据量 (来自 `fullDataModel.count`)。
          * `totalPages`: 总页数 (通过 `Math.ceil(totalItems / itemsPerPage)` 计算得出)。

3.  **核心翻页逻辑 (Pagination Logic)**

      * 关键在于 `updatePagedView()` 函数。当 `currentPage` 改变时（通过点击“上一页”或“下一页”），此函数被调用。
      * **计算索引**: 它首先根据 `currentPage` 和 `itemsPerPage` 计算出需要从 `fullDataModel` 中抓取数据的 `startIndex` 和 `endIndex`。
      * **清空和填充**: 它先调用 `pagedDataModel.clear()` 清空上一页的数据，然后循环遍历 `fullDataModel`，从 `startIndex` 到 `endIndex`，将数据逐条 `append()` 到 `pagedDataModel` 中。
      * `TableView` 因为绑定了 `pagedDataModel`，所以会自动刷新，只显示这 10 条新数据。

4.  **界面控制 (UI Control)**

      * “上一页”和“下一页”按钮的 `onClicked` 事件只是简单地修改 `currentPage` 属性，然后调用 `updatePagedView()`。
      * 按钮的 `enabled` 属性与 `currentPage` 和 `totalPages` 动态绑定，以防止用户翻页越界（例如，在第一页时“上一页”按钮自动禁用）。

5.  **TableView 列定义**

      * `TableView` 使用 `TableViewColumn` 来定义每一列。
      * `role` 属性指定了该列要显示 `model` 中的哪个数据字段（对应 `ListElement` 中的属性名，如 `col_id`）。
      * `delegate` 属性定义了单元格的显示方式，它可以是简单的 `Text`，也可以是像进度条一样的复杂组件。


---

## 第七章：动画系统

### 7.1 属性动画（PropertyAnimation）

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Column {
        anchors.centerIn: parent
        spacing: 50
        
        // 基本属性动画
        Rectangle {
            id: box1
            width: 100
            height: 100
            color: "#2196F3"
            radius: 10
            
            PropertyAnimation {
                id: moveAnimation
                target: box1
                property: "x"
                from: 0
                to: 500
                duration: 2000
                easing.type: Easing.InOutQuad
            }
            
            Text {
                text: "点击移动"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    if (moveAnimation.running) {
                        moveAnimation.stop()
                        box1.x = 0
                    } else {
                        moveAnimation.start()
                    }
                }
            }
        }
        
        // 颜色动画
        Rectangle {
            id: box2
            width: 100
            height: 100
            color: "#4CAF50"
            radius: 10
            
            ColorAnimation {
                id: colorAnimation
                target: box2
                property: "color"
                from: "#4CAF50"
                to: "#F44336"
                duration: 1000
            }
            
            Text {
                text: "点击变色"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: colorAnimation.start()
            }
        }
        
        // 旋转动画
        Rectangle {
            id: box3
            width: 100
            height: 100
            color: "#FF9800"
            radius: 10
            
            RotationAnimation {
                id: rotationAnimation
                target: box3
                property: "rotation"
                from: 0
                to: 360
                duration: 1000
                direction: RotationAnimation.Clockwise
            }
            
            Text {
                text: "点击旋转"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: rotationAnimation.start()
            }
        }
    }
}

```

### 7.2 Behavior - 行为动画

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
   
    Column {
        anchors.fill: parent
        anchors.margins: 50
        spacing: 40
        Text {
            text: "Behavior 动画示例"
            font.pixelSize: 28
            font.bold: true
        }
        // 位置行为动画
        Rectangle {
            id: positionBox
            width: 80
            height: 80
            color: "#2196F3"
            radius: 10
            x: 0
            
            Behavior on x {
                NumberAnimation {
                    duration: 500
                    easing.type: Easing.OutBack
                }
            }
            
            Text {
                text: "跟随"
                anchors.centerIn: parent
                color: "white"
            }
        }
        
        Rectangle {
            width: 700
            height: 100
            color: "#f0f0f0"
            radius: 10
            
            Text {
                text: "在此区域点击"
                anchors.centerIn: parent
                color: "#999"
                font.pixelSize: 16
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: function(mouse) {
                    positionBox.x = mouse.x - positionBox.width / 2
                }
            }
        }
        // 大小行为动画
        Rectangle {
            id: sizeBox
            width: 100
            height: 100
            color: "#4CAF50"
            radius: 10
            
            property bool enlarged: false
            
            Behavior on width {
                NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }
            }
            
            Behavior on height {
                NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }
            }
            
            Text {
                text: enlarged ? "缩小" : "放大"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    parent.enlarged = !parent.enlarged
                    parent.width = parent.enlarged ? 150 : 100
                    parent.height = parent.enlarged ? 150 : 100
                }
            }
        }
        // 不透明度行为动画
        Row {
            spacing: 20
            
            Repeater {
                model: 5
                
                Rectangle {
                    width: 60
                    height: 60
                    color: "#FF9800"
                    radius: 30
                    opacity: mouseArea.containsMouse ? 1.0 : 0.3
                    
                    Behavior on opacity {
                        NumberAnimation { duration: 200 }
                    }
                    
                    Text {
                        text: index + 1
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 20
                        font.bold: true
                    }
                    
                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                    }
                }
            }
        }
        // 颜色行为动画
        Rectangle {
            id: colorBox
            width: 200
            height: 80
            color: "#9C27B0"
            radius: 10
            
            Behavior on color {
                ColorAnimation { duration: 500 }
            }
            
            Text {
                text: "悬停变色"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 16
            }
            
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onEntered: parent.color = "#E91E63"
                onExited: parent.color = "#9C27B0"
            }
        }
    }
}
```

### 7.3 SequentialAnimation - 顺序动画

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Rectangle {
        id: animatedBox
        width: 100
        height: 100
        color: "#2196F3"
        radius: 10
        x: 50
        y: 250
        
        Text {
            text: "点击开始"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 14
        }
        
        SequentialAnimation {
            id: sequenceAnim
            running: false
            // 步骤1：向右移动
            PropertyAnimation {
                target: animatedBox
                property: "x"
                to: 650
                duration: 1000
                easing.type: Easing.InOutQuad
            }
            // 步骤2：改变颜色
            ColorAnimation {
                target: animatedBox
                property: "color"
                to: "#4CAF50"
                duration: 500
            }
            // 步骤3：向下移动
            PropertyAnimation {
                target: animatedBox
                property: "y"
                to: 450
                duration: 1000
                easing.type: Easing.InOutQuad
            }
            // 步骤4：旋转
            RotationAnimation {
                target: animatedBox
                property: "rotation"
                to: 360
                duration: 800
            }
            // 步骤5：向左移动
            PropertyAnimation {
                target: animatedBox
                property: "x"
                to: 50
                duration: 1000
                easing.type: Easing.InOutQuad
            }
    
            // 步骤6：改变颜色并向上移动
            ParallelAnimation {
                ColorAnimation {
                    target: animatedBox
                    property: "color"
                    to: "#FF9800"
                    duration: 500
                }
         
                PropertyAnimation {
                    target: animatedBox
                    property: "y"
                    to: 250
                    duration: 1000
                    easing.type: Easing.InOutQuad
                }
            }
            
            // 步骤7：重置旋转和颜色
            ParallelAnimation {
                PropertyAnimation {
                    target: animatedBox
                    property: "rotation"
                    to: 0
                    duration: 500
                }
                
                ColorAnimation {
                    target: animatedBox
                    property: "color"
                    to: "#2196F3"
                    duration: 500
                }
            }
            
            // 完成回调
            onFinished: {
                console.log("动画完成")
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (!sequenceAnim.running) {
                    sequenceAnim.start()
                }
            }
        }
    }
    
    // 控制按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 15
        
        Rectangle {
            width: 100
            height: 40
            color: "#4CAF50"
            radius: 5
            
            Text {
                text: "开始"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: sequenceAnim.start()
            }
        }
        
        Rectangle {
            width: 100
            height: 40
            color: "#FF9800"
            radius: 5
            
            Text {
                text: sequenceAnim.paused ? "继续" : "暂停"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: sequenceAnim.paused = !sequenceAnim.paused
            }
        }
        
        Rectangle {
            width: 100
            height: 40
            color: "#F44336"
            radius: 5
            
            Text {
                text: "停止"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    sequenceAnim.stop()
                    animatedBox.x = 50
                    animatedBox.y = 250
                    animatedBox.rotation = 0
                    animatedBox.color = "#2196F3"
                }
            }
        }
    }
}
```

### 7.4 ParallelAnimation - 并行动画

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "#212121"
    
    Rectangle {
        id: parallBox
        width: 120
        height: 120
        color: "#2196F3"
        radius: 10
        anchors.centerIn: parent
        
        Text {
            text: "并行动画"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 14
        }
        
        ParallelAnimation {
            id: parallelAnim
            
            // 同时执行多个动画
            PropertyAnimation {
                target: parallBox
                property: "scale"
                from: 1.0
                to: 1.5
                duration: 1000
                easing.type: Easing.InOutQuad
            }
            
            RotationAnimation {
                target: parallBox
                property: "rotation"
                from: 0
                to: 360
                duration: 1000
            }
            
            ColorAnimation {
                target: parallBox
                property: "color"
                from: "#2196F3"
                to: "#E91E63"
                duration: 1000
            }
            
            PropertyAnimation {
                target: parallBox
                property: "opacity"
                from: 1.0
                to: 0.5
                duration: 500
            }
            
            PropertyAnimation {
                target: parallBox
                property: "opacity"
                from: 0.5
                to: 1.0
                duration: 500
                easing.type: Easing.InOutQuad
            }
            
            onFinished: {
                // 动画完成后的逆向动画
                reverseAnim.start()
            }
        }
        
        ParallelAnimation {
            id: reverseAnim
            
            PropertyAnimation {
                target: parallBox
                property: "scale"
                to: 1.0
                duration: 1000
                easing.type: Easing.InOutQuad
            }
            
            RotationAnimation {
                target: parallBox
                property: "rotation"
                to: 0
                duration: 1000
            }
            
            ColorAnimation {
                target: parallBox
                property: "color"
                to: "#2196F3"
                duration: 1000
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (!parallelAnim.running && !reverseAnim.running) {
                    parallelAnim.start()
                }
            }
        }
    }
}
```

### 7.5 NumberAnimation 与 SmoothedAnimation

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
    
    Column {
        anchors.fill: parent
        anchors.margins: 40
        spacing: 50
        
        Text {
            text: "动画类型对比"
            font.pixelSize: 24
            font.bold: true
        }
        
        // NumberAnimation - 标准动画
        Column {
            spacing: 15
            
            Text {
                text: "NumberAnimation（标准动画）"
                font.pixelSize: 16
            }
            
            Rectangle {
                width: 720
                height: 80
                color: "#f0f0f0"
                radius: 8
                
                Rectangle {
                    id: numberBox
                    width: 60
                    height: 60
                    color: "#2196F3"
                    radius: 5
                    y: 10
                    
                    Behavior on x {
                        NumberAnimation {
                            duration: 500
                            easing.type: Easing.InOutQuad
                        }
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: function(mouse) {
                        numberBox.x = mouse.x - numberBox.width / 2
                    }
                }
            }
        }
        
        // SmoothedAnimation - 平滑动画
        Column {
            spacing: 15
            
            Text {
                text: "SmoothedAnimation（平滑跟随）"
                font.pixelSize: 16
            }
            
            Rectangle {
                width: 720
                height: 80
                color: "#f0f0f0"
                radius: 8
                
                Rectangle {
                    id: smoothBox
                    width: 60
                    height: 60
                    color: "#4CAF50"
                    radius: 5
                    y: 10
                    
                    Behavior on x {
                        SmoothedAnimation {
                            velocity: 400
                            // velocity 控制速度，而不是持续时间
                        }
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: function(mouse) {
                        smoothBox.x = mouse.x - smoothBox.width / 2
                    }
                }
            }
        }
        
        // SpringAnimation - 弹簧动画
        Column {
            spacing: 15
            
            Text {
                text: "SpringAnimation（弹簧效果）"
                font.pixelSize: 16
            }
            
            Rectangle {
                width: 720
                height: 80
                color: "#f0f0f0"
                radius: 8
                
                Rectangle {
                    id: springBox
                    width: 60
                    height: 60
                    color: "#FF9800"
                    radius: 5
                    y: 10
                    
                    Behavior on x {
                        SpringAnimation {
                            spring: 2
                            damping: 0.2
                            epsilon: 0.25
                        }
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: function(mouse) {
                        springBox.x = mouse.x - springBox.width / 2
                    }
                }
            }
        }
        
        // 说明文字
        Rectangle {
            width: 720
            height: 120
            color: "#E3F2FD"
            radius: 8
            
            Column {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 5
                
                Text {
                    text: "使用说明："
                    font.pixelSize: 14
                    font.bold: true
                }
                
                Text {
                    text: "• NumberAnimation：固定时长，适合简单动画"
                    font.pixelSize: 12
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
                
                Text {
                    text: "• SmoothedAnimation：恒定速度，适合跟随鼠标"
                    font.pixelSize: 12
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
                
                Text {
                    text: "• SpringAnimation：弹性效果，更自然的物理运动"
                    font.pixelSize: 12
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }
        }
    }
}
```

### 7.6 PathAnimation - 路径动画

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    // 绘制路径（用于可视化）
    Canvas {
        anchors.fill: parent
        
        onPaint: {
            var ctx = getContext("2d")
            ctx.strokeStyle = "#e0e0e0"
            ctx.lineWidth = 2
            ctx.setLineDash([5, 5])
            
            ctx.beginPath()
            ctx.moveTo(100, 500)
            ctx.bezierCurveTo(100, 200, 700, 200, 700, 500)
            ctx.stroke()
        }
    }
    
    Rectangle {
        id: pathBox
        width: 60
        height: 60
        color: "#2196F3"
        radius: 30
        
        Text {
            text: "🚀"
            anchors.centerIn: parent
            font.pixelSize: 32
        }
        
        PathAnimation {
            id: pathAnim
            target: pathBox
            duration: 3000
            easing.type: Easing.InOutQuad
            
            orientation: PathAnimation.RightFirst
            anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
            
            path: Path {
                startX: 100
                startY: 500
                
                PathCubic {
                    x: 700
                    y: 500
                    control1X: 100
                    control1Y: 200
                    control2X: 700
                    control2Y: 200
                }
            }
        }
        
        SequentialAnimation {
            id: loopAnim
            loops: Animation.Infinite
            
            PathAnimation {
                target: pathBox
                duration: 3000
                easing.type: Easing.InOutQuad
                orientation: PathAnimation.RightFirst
                anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
                
                path: Path {
                    startX: 100
                    startY: 500
                    
                    PathCubic {
                        x: 700
                        y: 500
                        control1X: 100
                        control1Y: 200
                        control2X: 700
                        control2Y: 200
                    }
                }
            }
            
            PathAnimation {
                target: pathBox
                duration: 3000
                easing.type: Easing.InOutQuad
                orientation: PathAnimation.RightFirst
                anchorPoint: Qt.point(pathBox.width / 2, pathBox.height / 2)
                
                path: Path {
                    startX: 700
                    startY: 500
                    
                    PathCubic {
                        x: 100
                        y: 500
                        control1X: 700
                        control1Y: 200
                        control2X: 100
                        control2Y: 200
                    }
                }
            }
        }
    }
    
    // 控制按钮
    Row {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 30
        spacing: 15
        
        Rectangle {
            width: 120
            height: 45
            color: "#4CAF50"
            radius: 8
            
            Text {
                text: "单次动画"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 14
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    loopAnim.stop()
                    pathBox.x = 100
                    pathBox.y = 500
                    pathAnim.start()
                }
            }
        }
        
        Rectangle {
            width: 120
            height: 45
            color: "#2196F3"
            radius: 8
            
            Text {
                text: "循环动画"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 14
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    pathAnim.stop()
                    pathBox.x = 100
                    pathBox.y = 500
                    loopAnim.start()
                }
            }
        }
        
        Rectangle {
            width: 120
            height: 45
            color: "#F44336"
            radius: 8
            
            Text {
                text: "停止"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 14
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    pathAnim.stop()
                    loopAnim.stop()
                    pathBox.x = 100
                    pathBox.y = 500
                }
            }
        }
    }
}
```

### 7.7 动画组合实战案例

```qml
import QtQuick

Rectangle {
    width: 600
    height: 600
    color: "#212121"
    
    // 加载动画
    Item {
        id: loadingAnimation
        anchors.centerIn: parent
        width: 200
        height: 200
        visible: true
        
        Repeater {
            model: 8
            
            Rectangle {
                id: dot
                width: 20
                height: 20
                radius: 10
                color: "#2196F3"
                x: 90
                y: 10
                
                transform: Rotation {
                    origin.x: 10
                    origin.y: 90
                    angle: index * 45
                }
                
                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    
                    PauseAnimation {
                        duration: index * 100
                    }
                    
                    NumberAnimation {
                        from: 0.2
                        to: 1.0
                        duration: 800
                    }
                    
                    NumberAnimation {
                        from: 1.0
                        to: 0.2
                        duration: 800
                    }
                }
            }
        }
    }
    
    // 脉冲动画
    Rectangle {
        id: pulseCircle
        width: 100
        height: 100
        radius: 50
        color: "transparent"
        border.color: "#4CAF50"
        border.width: 3
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -200
        
        SequentialAnimation on scale {
            loops: Animation.Infinite
            
            NumberAnimation {
                from: 1.0
                to: 1.3
                duration: 1000
                easing.type: Easing.InOutQuad
            }
            
            NumberAnimation {
                from: 1.3
                to: 1.0
                duration: 1000
                easing.type: Easing.InOutQuad
            }
        }
        
        SequentialAnimation on opacity {
            loops: Animation.Infinite
            
            NumberAnimation {
                from: 1.0
                to: 0.3
                duration: 1000
            }
            
            NumberAnimation {
                from: 0.3
                to: 1.0
                duration: 1000
            }
        }
        
        Text {
            text: "Pulse"
            anchors.centerIn: parent
            color: "#4CAF50"
            font.pixelSize: 16
        }
    }
    
    // 按钮点击效果
    Rectangle {
        id: clickButton
        width: 150
        height: 50
        color: "#FF9800"
        radius: 25
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 200
        
        Text {
            text: "点击我"
            anchors.centerIn: parent
            color: "white"
            font.pixelSize: 18
            font.bold: true
        }
        
        SequentialAnimation {
            id: clickAnim
            
            ParallelAnimation {
                NumberAnimation {
                    target: clickButton
                    property: "scale"
                    to: 0.9
                    duration: 100
                }
                
                ColorAnimation {
                    target: clickButton
                    property: "color"
                    to: "#F57C00"
                    duration: 100
                }
            }
            
            ParallelAnimation {
                NumberAnimation {
                    target: clickButton
                    property: "scale"
                    to: 1.0
                    duration: 100
                }
                
                ColorAnimation {
                    target: clickButton
                    property: "color"
                    to: "#FF9800"
                    duration: 100
                }
            }
        }
        
        // 波纹效果
        Item {
            id: rippleContainer
            anchors.fill: parent
            clip: true
            
            Rectangle {
                id: ripple
                width: 0
                height: 0
                radius: width / 2
                color: "#40FFFFFF"
                visible: false
                
                PropertyAnimation {
                    id: rippleAnim
                    target: ripple
                    properties: "width,height"
                    to: clickButton.width * 2.5
                    duration: 600
                    easing.type: Easing.OutQuad
                    
                    onStarted: {
                        ripple.visible = true
                    }
                    
                    onFinished: {
                        ripple.width = 0
                        ripple.height = 0
                        ripple.visible = false
                    }
                }
                
                NumberAnimation {
                    id: rippleFade
                    target: ripple
                    property: "opacity"
                    from: 1.0
                    to: 0.0
                    duration: 600
                }
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: function(mouse) {
                clickAnim.start()
                
                ripple.x = mouse.x - ripple.width / 2
                ripple.y = mouse.y - ripple.height / 2
                rippleAnim.start()
                rippleFade.start()
            }
        }
    }
}
```

---

## 第八章：状态和转换

### 8.1 State - 状态管理

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "#f5f5f5"
    
    Rectangle {
        id: trafficLight
        width: 120
        height: 320
        color: "#333"
        radius: 15
        anchors.centerIn: parent
        
        state: "red"
        
        states: [
            State {
                name: "red"
                PropertyChanges { target: redLight; color: "#F44336"; scale: 1.2 }
                PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: statusText; text: "停止"; color: "#F44336" }
            },
            State {
                name: "yellow"
                PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: yellowLight; color: "#FFEB3B"; scale: 1.2 }
                PropertyChanges { target: greenLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: statusText; text: "准备"; color: "#FFEB3B" }
            },
            State {
                name: "green"
                PropertyChanges { target: redLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: yellowLight; color: "#666"; scale: 1.0 }
                PropertyChanges { target: greenLight; color: "#4CAF50"; scale: 1.2 }
                PropertyChanges { target: statusText; text: "通行"; color: "#4CAF50" }
            }
        ]
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Rectangle {
                id: redLight
                width: 80
                height: 80
                radius: 40
                color: "#666"
                anchors.horizontalCenter: parent.horizontalCenter
                
                Behavior on color {
                    ColorAnimation { duration: 300 }
                }
                
                Behavior on scale {
                    NumberAnimation { duration: 300 }
                }
            }
            
            Rectangle {
                id: yellowLight
                width: 80
                height: 80
                radius: 40
                color: "#666"
                anchors.horizontalCenter: parent.horizontalCenter
                
                Behavior on color {
                    ColorAnimation { duration: 300 }
                }
                
                Behavior on scale {
                    NumberAnimation { duration: 300 }
                }
            }
            
            Rectangle {
                id: greenLight
                width: 80
                height: 80
                radius: 40
                color: "#666"
                anchors.horizontalCenter: parent.horizontalCenter
                
                Behavior on color {
                    ColorAnimation { duration: 300 }
                }
                
                Behavior on scale {
                    NumberAnimation { duration: 300 }
                }
            }
        }
        
        // 自动切换
        Timer {
            interval: 2000
            running: true
            repeat: true
            onTriggered: {
                if (trafficLight.state === "red") {
                    trafficLight.state = "green"
                } else if (trafficLight.state === "green") {
                    trafficLight.state = "yellow"
                } else {
                    trafficLight.state = "red"
                }
            }
        }
    }
    
    Text {
        id: statusText
        text: "停止"
        font.pixelSize: 36
        font.bold: true
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: trafficLight.bottom
        anchors.topMargin: 30
        
        Behavior on color {
            ColorAnimation { duration: 300 }
        }
    }
    
    // 手动控制按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 15
        
        Rectangle {
            width: 80
            height: 40
            color: "#F44336"
            radius: 5
            
            Text {
                text: "红灯"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: trafficLight.state = "red"
            }
        }
        
       Rectangle {
            width: 80
            height: 40
            color: "#FFEB3B"
            radius: 5
            
            Text {
                text: "黄灯"
                anchors.centerIn: parent
                color: "#333"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: trafficLight.state = "yellow"
            }
        }
        
        Rectangle {
            width: 80
            height: 40
            color: "#4CAF50"
            radius: 5
            
            Text {
                text: "绿灯"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: trafficLight.state = "green"
            }
        }
    }
}

```

### 8.2 Transition - 状态转换

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
    
    Rectangle {
        id: card
        width: 300
        height: 400
        color: "#2196F3"
        radius: 15
        anchors.centerIn: parent
        
        state: "front"
        
        states: [
            State {
                name: "front"
                PropertyChanges { target: card; rotation: 0; color: "#2196F3" }
                PropertyChanges { target: frontContent; visible: true }
                PropertyChanges { target: backContent; visible: false }
            },
            State {
                name: "back"
                PropertyChanges { target: card; rotation: 180; color: "#4CAF50" }
                PropertyChanges { target: frontContent; visible: false }
                PropertyChanges { target: backContent; visible: true }
            }
        ]
        
        transitions: [
            Transition {
                from: "front"
                to: "back"
                
                SequentialAnimation {
                    ParallelAnimation {
                        RotationAnimation {
                            target: card
                            property: "rotation"
                            to: 90
                            duration: 300
                            easing.type: Easing.InQuad
                        }
                        
                        ColorAnimation {
                            target: card
                            duration: 300
                        }
                    }
                    
                    PropertyAction {
                        target: frontContent
                        property: "visible"
                    }
                    
                    PropertyAction {
                        target: backContent
                        property: "visible"
                    }
                    
                    RotationAnimation {
                        target: card
                        property: "rotation"
                        from: 90
                        to: 180
                        duration: 300
                        easing.type: Easing.OutQuad
                    }
                }
            },
            Transition {
                from: "back"
                to: "front"
                
                SequentialAnimation {
                    RotationAnimation {
                        target: card
                        property: "rotation"
                        to: 90
                        duration: 300
                        easing.type: Easing.InQuad
                    }
                    
                    PropertyAction {
                        target: frontContent
                        property: "visible"
                    }
                    
                    PropertyAction {
                        target: backContent
                        property: "visible"
                    }
                    
                    ParallelAnimation {
                        RotationAnimation {
                            target: card
                            property: "rotation"
                            from: 90
                            to: 0
                            duration: 300
                            easing.type: Easing.OutQuad
                        }
                        
                        ColorAnimation {
                            target: card
                            duration: 300
                        }
                    }
                }
            }
        ]
        
        // 正面内容
        Item {
            id: frontContent
            anchors.fill: parent
            
            Column {
                anchors.centerIn: parent
                spacing: 30
                
                Text {
                    text: "🎴"
                    font.pixelSize: 100
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "卡片正面"
                    font.pixelSize: 28
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "点击翻转"
                    font.pixelSize: 16
                    color: "white"
                    opacity: 0.8
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
        
        // 背面内容
        Item {
            id: backContent
            anchors.fill: parent
            visible: false
            transform: Rotation {
                origin.x: card.width / 2
                origin.y: card.height / 2
                axis { x: 0; y: 1; z: 0 }
                angle: 180
            }
            
            Column {
                anchors.centerIn: parent
                spacing: 30
                
                Text {
                    text: "✅"
                    font.pixelSize: 100
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "卡片背面"
                    font.pixelSize: 28
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "再次点击返回"
                    font.pixelSize: 16
                    color: "white"
                    opacity: 0.8
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                card.state = card.state === "front" ? "back" : "front"
            }
        }
    }
}
```

### 8.3 复杂状态转换示例

```qml
import QtQuick

Rectangle {
    width: 700
    height: 600
    color: "#f5f5f5"
    
    Rectangle {
        id: panel
        width: 600
        height: 400
        color: "white"
        radius: 15
        anchors.centerIn: parent
        
        state: "collapsed"
        
        states: [
            State {
                name: "collapsed"
                PropertyChanges {
                    target: panel
                    width: 100
                    height: 100
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 0
                    scale: 0
                }
                PropertyChanges {
                    target: headerText
                    text: "+"
                    font.pixelSize: 48
                }
            },
            State {
                name: "expanded"
                PropertyChanges {
                    target: panel
                    width: 600
                    height: 400
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 1
                    scale: 1
                }
                PropertyChanges {
                    target: headerText
                    text: "面板"
                    font.pixelSize: 28
                }
            },
            State {
                name: "maximized"
                PropertyChanges {
                    target: panel
                    width: 680
                    height: 580
                }
                PropertyChanges {
                    target: contentArea
                    opacity: 1
                    scale: 1.1
                }
                PropertyChanges {
                    target: headerText
                    text: "最大化"
                    font.pixelSize: 32
                }
            }
        ]
        
        transitions: [
            Transition {
                from: "*"
                to: "*"
                
                ParallelAnimation {
                    NumberAnimation {
                        properties: "width,height,opacity,scale"
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }
                    
                    NumberAnimation {
                        target: headerText
                        property: "font.pixelSize"
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }
                }
            }
        ]
        
        // 标题区域
        Rectangle {
            id: header
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 60
            color: "#2196F3"
            radius: panel.radius
            
            Text {
                id: headerText
                anchors.centerIn: parent
                color: "white"
                font.bold: true
            }
        }
        
        // 内容区域
        Item {
            id: contentArea
            anchors.top: header.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 20
            
            Column {
                anchors.fill: parent
                spacing: 20
                
                Text {
                    text: "这是一个可扩展的面板"
                    font.pixelSize: 18
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
                
                Rectangle {
                    width: parent.width
                    height: 150
                    color: "#E3F2FD"
                    radius: 8
                    
                    Text {
                        anchors.centerIn: parent
                        text: "内容区域"
                        font.pixelSize: 24
                        color: "#1976D2"
                    }
                }
                
                Row {
                    spacing: 15
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    Repeater {
                        model: 3
                        Rectangle {
                            width: 80
                            height: 80
                            color: "#4CAF50"
                            radius: 10
                            
                            Text {
                                text: "项 " + (index + 1)
                                anchors.centerIn: parent
                                color: "white"
                                font.pixelSize: 16
                            }
                        }
                    }
                }
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (panel.state === "collapsed") {
                    panel.state = "expanded"
                } else if (panel.state === "expanded") {
                    panel.state = "maximized"
                } else {
                    panel.state = "collapsed"
                }
            }
        }
    }
    
    // 状态指示器
    Text {
        text: "当前状态: " + panel.state
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        font.pixelSize: 18
    }
}
```

### 8.4 when 属性与状态

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "white"
    
    Rectangle {
        id: container
        width: 400
        height: 300
        anchors.centerIn: parent
        color: "#f5f5f5"
        radius: 10
        
        Rectangle {
            id: box
            width: 100
            height: 100
            color: "#2196F3"
            radius: 10
            x: 20
            y: 100
            
            Text {
                text: "拖动我"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                id: dragArea
                anchors.fill: parent
                drag.target: parent
                drag.axis: Drag.XAxis
                drag.minimumX: 0
                drag.maximumX: container.width - box.width
            }
            
            states: [
                State {
                    name: "left"
                    when: box.x < container.width / 3
                    PropertyChanges {
                        target: box
                        color: "#2196F3"
                    }
                    PropertyChanges {
                        target: statusText
                        text: "左侧"
                        color: "#2196F3"
                    }
                },
                State {
                    name: "center"
                    when: box.x >= container.width / 3 && box.x < container.width * 2 / 3
                    PropertyChanges {
                        target: box
                        color: "#FF9800"
                    }
                    PropertyChanges {
                        target: statusText
                        text: "中间"
                        color: "#FF9800"
                    }
                },
                State {
                    name: "right"
                    when: box.x >= container.width * 2 / 3
                    PropertyChanges {
                        target: box
                        color: "#4CAF50"
                    }
                    PropertyChanges {
                        target: statusText
                        text: "右侧"
                        color: "#4CAF50"
                    }
                }
            ]
            
            transitions: Transition {
                ColorAnimation {
                    duration: 300
                }
            }
        }
        
        // 区域标记
        Row {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 40
            
            Rectangle {
                width: parent.width / 3
                height: parent.height
                color: "#E3F2FD"
                
                Text {
                    text: "左侧区域"
                    anchors.centerIn: parent
                    font.pixelSize: 14
                }
            }
            
            Rectangle {
                width: parent.width / 3
                height: parent.height
                color: "#FFF3E0"
                
                Text {
                    text: "中间区域"
                    anchors.centerIn: parent
                    font.pixelSize: 14
                }
            }
            
            Rectangle {
                width: parent.width / 3
                height: parent.height
                color: "#E8F5E9"
                
                Text {
                    text: "右侧区域"
                    anchors.centerIn: parent
                    font.pixelSize: 14
                }
            }
        }
    }
    
    Text {
        id: statusText
        text: "左侧"
        font.pixelSize: 28
        font.bold: true
        anchors.top: container.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 40
        
        Behavior on color {
            ColorAnimation { duration: 300 }
        }
    }
}
```

---

## 第九章：自定义组件开发

### 9.1 创建基本自定义组件

​	创建文件 `MyButton.qml`：

```qml
// MyButton.qml
import QtQuick

Rectangle {
    id: root
    
    // 对外暴露的属性
    property string text: "Button"
    property color buttonColor: "#2196F3"
    property color textColor: "white"
    
    // 对外暴露的信号
    signal clicked()
    signal pressed()
    signal released()
    
    width: 120
    height: 45
    color: buttonColor
    radius: 8
    
    // 内部状态
    state: mouseArea.pressed ? "pressed" : "normal"
    
    states: [
        State {
            name: "normal"
            PropertyChanges { target: root; scale: 1.0 }
        },
        State {
            name: "pressed"
            PropertyChanges { target: root; scale: 0.95 }
        }
    ]
    
    transitions: Transition {
        NumberAnimation {
            properties: "scale"
            duration: 100
            easing.type: Easing.OutQuad
        }
    }
    
    Text {
        text: root.text
        anchors.centerIn: parent
        color: textColor
        font.pixelSize: 16
    }
    
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        
        onClicked: root.clicked()
        onPressed: root.pressed()
        onReleased: root.released()
        
        onEntered: {
            root.color = Qt.lighter(buttonColor, 1.1)
        }
        
        onExited: {
            root.color = buttonColor
        }
    }
}
```

使用自定义组件：

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "#f5f5f5"
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        MyButton {
            text: "确认"
            buttonColor: "#4CAF50"
            
            onClicked: {
                console.log("确认按钮被点击")
            }
        }
        
        MyButton {
            text: "取消"
            buttonColor: "#F44336"
            
            onClicked: {
                console.log("取消按钮被点击")
            }
        }
        
        MyButton {
            text: "默认按钮"
            
            onPressed: {
                console.log("按钮按下")
            }
            
            onReleased: {
                console.log("按钮释放")
            }
        }
    }
}
```

### 9.2 带图标的按钮组件

​	创建文件 `IconButton.qml`：

```qml
// IconButton.qml
import QtQuick

Rectangle {
    id: root
    
    property string icon: "❓"
    property string text: ""
    property color backgroundColor: "#2196F3"
    property color hoverColor: "#1976D2"
    property color pressColor: "#0D47A1"
    property int iconSize: 24
    property int spacing: 10
    
    signal clicked()
    
    width: contentRow.width + 30
    height: 50
    color: mouseArea.pressed ? pressColor : 
           mouseArea.containsMouse ? hoverColor : backgroundColor
    radius: 25
    
    Behavior on color {
        ColorAnimation { duration: 150 }
    }
    
    Row {
        id: contentRow
        anchors.centerIn: parent
        spacing: root.spacing
        
        Text {
            text: root.icon
            font.pixelSize: iconSize
            anchors.verticalCenter: parent.verticalCenter
        }
        
        Text {
            text: root.text
            font.pixelSize: 16
            color: "white"
            anchors.verticalCenter: parent.verticalCenter
            visible: text.length > 0
        }
    }
    
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        
        onClicked: root.clicked()
    }
    
    // 点击波纹效果
    Rectangle {
        id: ripple
        width: 0
        height: 0
        radius: width / 2
        color: "#40FFFFFF"
        visible: false
        
        SequentialAnimation {
            id: rippleAnim
            
            PropertyAction { target: ripple; property: "visible"; value: true }
            
            ParallelAnimation {
                NumberAnimation {
                    target: ripple
                    properties: "width,height"
                    to: root.width * 2
                    duration: 400
                    easing.type: Easing.OutQuad
                }
                
                NumberAnimation {
                    target: ripple
                    property: "opacity"
                    from: 1.0
                    to: 0.0
                    duration: 400
                }
            }
            
            PropertyAction { target: ripple; property: "visible"; value: false }
            PropertyAction { target: ripple; property: "opacity"; value: 1.0 }
            PropertyAction { target: ripple; property: "width"; value: 0 }
            PropertyAction { target: ripple; property: "height"; value: 0 }
        }
    }
    
    Connections {
        target: mouseArea
        function onClicked(mouse) {
            ripple.x = mouse.x - ripple.width / 2
            ripple.y = mouse.y - ripple.height / 2
            rippleAnim.start()
        }
    }
}
```

使用示例：

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "white"
    
    Flow {
        anchors.centerIn: parent
        spacing: 15
        width: 500
        
        IconButton {
            icon: "🏠"
            text: "首页"
            
            onClicked: console.log("首页")
        }
        
        IconButton {
            icon: "🔍"
            text: "搜索"
            backgroundColor: "#4CAF50"
            hoverColor: "#388E3C"
            
            onClicked: console.log("搜索")
        }
        
        IconButton {
            icon: "⭐"
            text: "收藏"
            backgroundColor: "#FF9800"
            hoverColor: "#F57C00"
            
            onClicked: console.log("收藏")
        }
        
        IconButton {
            icon: "⚙️"
            text: "设置"
            backgroundColor: "#9C27B0"
            hoverColor: "#7B1FA2"
            
            onClicked: console.log("设置")
        }
        
        IconButton {
            icon: "📱"
            iconSize: 32
            
            onClicked: console.log("仅图标")
        }
        
        IconButton {
            icon: "❤️"
            text: "点赞"
            backgroundColor: "#F44336"
            hoverColor: "#D32F2F"
            
            onClicked: console.log("点赞")
        }
    }
}
```

### 9.3 卡片组件

​	创建文件 `Card.qml`：

```qml
// Card.qml
import QtQuick

Rectangle {
    id: root
    
    property string title: "标题"
    property string subtitle: "副标题"
    property string description: "这是卡片的描述内容"
    property string image: ""
    property color cardColor: "white"
    property bool elevated: true
    
    signal clicked()
    signal actionClicked()
    
    width: 300
    height: 400
    color: cardColor
    radius: 12
    
    // 阴影效果
    layer.enabled: elevated
    layer.effect: ShaderEffect {
        property real shadowOpacity: 0.3
    }
    
    Column {
        anchors.fill: parent
        spacing: 0
        
        // 图片区域
        Rectangle {
            width: parent.width
            height: 180
            color: "#E3F2FD"
            radius: root.radius
            
            Text {
                text: root.image.length > 0 ? root.image : "🖼️"
                anchors.centerIn: parent
                font.pixelSize: 64
            }
            
            // 只有顶部圆角
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: parent.radius
                color: parent.color
            }
        }
        
        // 内容区域
        Column {
            width: parent.width
            padding: 20
            spacing: 10
            
            Text {
                text: root.title
                font.pixelSize: 22
                font.bold: true
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            Text {
                text: root.subtitle
                font.pixelSize: 14
                color: "#666"
                width: parent.width - 40
                wrapMode: Text.WordWrap
            }
            
            Text {
                text: root.description
                font.pixelSize: 14
                color: "#333"
                width: parent.width - 40
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
            }
        }
        
        // 操作按钮区域
        Item {
            width: parent.width
            height: 60
            
            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 20
                spacing: 10
                
                Rectangle {
                    width: 80
                    height: 36
                    color: "transparent"
                    border.color: "#2196F3"
                    border.width: 2
                    radius: 18
                    
                    Text {
                        text: "取消"
                        anchors.centerIn: parent
                        color: "#2196F3"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.clicked()
                    }
                }
                
                Rectangle {
                    width: 80
                    height: 36
                    color: "#2196F3"
                    radius: 18
                    
                    Text {
                        text: "操作"
                        anchors.centerIn: parent
                        color: "white"
                        font.pixelSize: 14
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.actionClicked()
                    }
                }
            }
        }
    }
    
    // 鼠标悬停效果
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        propagateComposedEvents: true
        
        onEntered: {
            root.scale = 1.02
        }
        
        onExited: {
            root.scale = 1.0
        }
    }
    
    Behavior on scale {
        NumberAnimation {
            duration: 200
            easing.type: Easing.OutQuad
        }
    }
}
```

使用卡片组件：

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#f5f5f5"
    
    Flow {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        Card {
            title: "产品 A"
            subtitle: "新品推荐"
            description: "这是一款非常棒的产品，具有出色的性能和优雅的设计。"
            image: "📱"
            
            onActionClicked: {
                console.log("购买产品 A")
            }
        }
        
        Card {
            title: "产品 B"
            subtitle: "限时优惠"
            description: "限时特价，优惠力度空前，机会难得，不容错过！"
            image: "💻"
            
            onActionClicked: {
                console.log("购买产品 B")
            }
        }
        
        Card {
            title: "产品 C"
            subtitle: "热门推荐"
            description: "用户好评如潮，销量领先，品质保证。"
            image: "⌚"
            
            onActionClicked: {
                console.log("购买产品 C")
            }
        }
    }
}
```

### 9.4 输入框组件

​	创建文件 `TextField.qml`：

```qml
// TextField.qml
import QtQuick

FocusScope {
    id: root
    
    property alias text: textInput.text
    property alias placeholderText: placeholder.text
    property string label: ""
    property bool isPassword: false
    property bool hasError: false
    property string errorText: ""
    property int maxLength: 32767
    
    signal textChanged(string text)
    signal accepted()
    
    width: 300
    height: label.length > 0 ? 85 : 65
    
    Column {
        anchors.fill: parent
        spacing: 5
        
        // 标签
        Text {
            text: root.label
            font.pixelSize: 14
            color: "#666"
            visible: label.length > 0
        }
        
        // 输入框容器
        Rectangle {
            width: parent.width
            height: 50
            color: "white"
            border.width: 2
            border.color: hasError ? "#F44336" : 
                         textInput.activeFocus ? "#2196F3" : "#E0E0E0"
            radius: 8
            
            Behavior on border.color {
                ColorAnimation { duration: 200 }
            }
            
            Row {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                TextInput {
                    id: textInput
                    width: parent.width - (clearButton.visible ? clearButton.width + 10 : 0)
                    height: parent.height
                    font.pixelSize: 16
                    verticalAlignment: TextInput.AlignVCenter
                    echoMode: isPassword ? TextInput.Password : TextInput.Normal
                    maximumLength: root.maxLength
                    focus: true
                    
                    onTextChanged: root.textChanged(text)
                    onAccepted: root.accepted()
                    
                    Text {
                        id: placeholder
                        anchors.fill: parent
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: parent.font.pixelSize
                        color: "#999"
                        visible: textInput.text.length === 0 && !textInput.activeFocus
                    }
                }
                
                // 清除按钮
                Rectangle {
                    id: clearButton
                    width: 24
                    height: 24
                    radius: 12
                    color: "#E0E0E0"
                    anchors.verticalCenter: parent.verticalCenter
                    visible: textInput.text.length > 0 && textInput.activeFocus
                    
                    Text {
                        text: "×"
                        anchors.centerIn: parent
                        font.pixelSize: 18
                        color: "#666"
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: textInput.text = ""
                    }
                }
            }
        }
        
        // 错误提示
        Text {
            text: root.errorText
            font.pixelSize: 12
            color: "#F44336"
            visible: hasError && errorText.length > 0
        }
    }
}
```

使用输入框组件：

```qml
import QtQuick

Rectangle {
    width: 500
    height: 600
    color: "#f5f5f5"
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
		TextField {
            id: usernameField
            label: "用户名"
            placeholderText: "请输入用户名"
            
            onTextChanged: function(text) {
                if (text.length > 0 && text.length < 3) {
                    usernameField.hasError = true
                    usernameField.errorText = "用户名至少3个字符"
                } else {
                    usernameField.hasError = false
                    usernameField.errorText = ""
                }
            }
        }
        
        TextField {
            id: emailField
            label: "邮箱"
            placeholderText: "example@email.com"
            
            onTextChanged: function(text) {
                var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
                if (text.length > 0 && !emailPattern.test(text)) {
                    emailField.hasError = true
                    emailField.errorText = "邮箱格式不正确"
                } else {
                    emailField.hasError = false
                    emailField.errorText = ""
                }
            }
        }
        
        TextField {
            id: passwordField
            label: "密码"
            placeholderText: "请输入密码"
            isPassword: true
            
            onTextChanged: function(text) {
                if (text.length > 0 && text.length < 6) {
                    passwordField.hasError = true
                    passwordField.errorText = "密码至少6个字符"
                } else {
                    passwordField.hasError = false
                    passwordField.errorText = ""
                }
            }
        }
        
        TextField {
            label: "限制长度"
            placeholderText: "最多10个字符"
            maxLength: 10
        }
        
        Rectangle {
            width: 300
            height: 50
            color: "#2196F3"
            radius: 25
            
            Text {
                text: "提交"
                anchors.centerIn: parent
                color: "white"
                font.pixelSize: 18
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    console.log("用户名:", usernameField.text)
                    console.log("邮箱:", emailField.text)
                    console.log("密码:", passwordField.text)
                }
            }
        }
    }
}
````


---

## 第十章：Qt Quick Controls

### 10.1 Button 控件
````qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 600
    height: 500
    title: "Button 示例"
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        // 基本按钮
        Button {
            text: "普通按钮"
            onClicked: {
                console.log("按钮被点击")
            }
        }
        
        // 带图标的按钮
        Button {
            text: "刷新"
            icon.source: "refresh.png"
            icon.color: "transparent"
            
            onClicked: {
                console.log("刷新")
            }
        }
        
        // 扁平按钮
        Button {
            text: "扁平按钮"
            flat: true
            
            onClicked: {
                console.log("扁平按钮点击")
            }
        }
        
        // 高亮按钮
        Button {
            text: "高亮按钮"
            highlighted: true
            
            onClicked: {
                console.log("高亮按钮点击")
            }
        }
        
        // 禁用按钮
        Button {
            text: "禁用按钮"
            enabled: false
        }
        
        // 自定义样式按钮
        Button {
            text: "自定义样式"
            
            background: Rectangle {
                color: parent.pressed ? "#1976D2" : 
                       parent.hovered ? "#42A5F5" : "#2196F3"
                radius: 8
                
                Behavior on color {
                    ColorAnimation { duration: 150 }
                }
            }
            
            contentItem: Text {
                text: parent.text
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
            }
        }
        
        // 圆形按钮
        Button {
            width: 60
            height: 60
            text: "+"
            font.pixelSize: 24
            
            background: Rectangle {
                color: parent.pressed ? "#388E3C" : "#4CAF50"
                radius: 30
            }
            
            contentItem: Text {
                text: parent.text
                color: "white"
                font.pixelSize: parent.font.pixelSize
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
        
        // 按钮组
        Row {
            spacing: 10
            
            Button {
                text: "左"
                checkable: true
                ButtonGroup.group: buttonGroup
            }
            
            Button {
                text: "中"
                checkable: true
                ButtonGroup.group: buttonGroup
            }
            
            Button {
                text: "右"
                checkable: true
                checked: true
                ButtonGroup.group: buttonGroup
            }
            
            ButtonGroup {
                id: buttonGroup
                exclusive: true
                
                onClicked: function(button) {
                    console.log("选中:", button.text)
                }
            }
        }
    }
}
````

### 10.2 CheckBox 和 RadioButton
````qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 500
    height: 600
    title: "复选框和单选按钮"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        // CheckBox 示例
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "复选框示例"
                font.pixelSize: 20
                font.bold: true
            }
            
            CheckBox {
                text: "接受条款和条件"
                checked: false
                
                onCheckedChanged: {
                    console.log("接受条款:", checked)
                }
            }
            
            CheckBox {
                text: "接收邮件通知"
                checked: true
            }
            
            CheckBox {
                text: "三态复选框"
                tristate: true
                checkState: Qt.PartiallyChecked
                
                onCheckStateChanged: {
                    if (checkState === Qt.Unchecked) {
                        console.log("未选中")
                    } else if (checkState === Qt.PartiallyChecked) {
                        console.log("部分选中")
                    } else {
                        console.log("全选中")
                    }
                }
            }
            
            CheckBox {
                text: "禁用的复选框"
                enabled: false
                checked: true
            }
            
            // 多选示例
            Column {
                spacing: 10
                
                Text {
                    text: "选择你喜欢的水果："
                    font.pixelSize: 14
                }
                
                CheckBox {
                    id: appleBox
                    text: "苹果 🍎"
                }
                
                CheckBox {
                    id: bananaBox
                    text: "香蕉 🍌"
                }
                
                CheckBox {
                    id: orangeBox
                    text: "橙子 🍊"
                }
                
                Button {
                    text: "查看选择"
                    
                    onClicked: {
                        var selected = []
                        if (appleBox.checked) selected.push("苹果")
                        if (bananaBox.checked) selected.push("香蕉")
                        if (orangeBox.checked) selected.push("橙子")
                        console.log("选择的水果:", selected.join(", "))
                    }
                }
            }
        }
        
        Rectangle {
            width: parent.width
            height: 1
            color: "#E0E0E0"
        }
        
        // RadioButton 示例
        Column {
            spacing: 15
            width: parent.width
            
            Text {
                text: "单选按钮示例"
                font.pixelSize: 20
                font.bold: true
            }
            
            Text {
                text: "选择你的性别："
                font.pixelSize: 14
            }
            
            ButtonGroup {
                id: genderGroup
                
                onCheckedButtonChanged: {
                    console.log("选择:", checkedButton.text)
                }
            }
            
            RadioButton {
                text: "男"
                ButtonGroup.group: genderGroup
                checked: true
            }
            
            RadioButton {
                text: "女"
                ButtonGroup.group: genderGroup
            }
            
            RadioButton {
                text: "其他"
                ButtonGroup.group: genderGroup
            }
            
            // 另一组单选按钮
            Text {
                text: "选择支付方式："
                font.pixelSize: 14
            }
            
            Column {
                spacing: 8
                
                RadioButton {
                    text: "支付宝 💰"
                    ButtonGroup.group: paymentGroup
                }
                
                RadioButton {
                    text: "微信支付 💳"
                    ButtonGroup.group: paymentGroup
                    checked: true
                }
                
                RadioButton {
                    text: "银行卡 🏦"
                    ButtonGroup.group: paymentGroup
                }
                
                ButtonGroup {
                    id: paymentGroup
                }
            }
        }
    }
}
````

### 10.3 Slider 和 ProgressBar
````qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 600
    height: 700
    title: "滑块和进度条"
    
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        
        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30
            
            // Slider 示例
            GroupBox {
                title: "Slider 滑块"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本滑块
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "音量:"
                            Layout.preferredWidth: 80
                        }
                        
                        Slider {
                            id: volumeSlider
                            from: 0
                            to: 100
                            value: 50
                            stepSize: 1
                            Layout.fillWidth: true
                            
                            onValueChanged: {
                                volumeText.text = Math.round(value) + "%"
                            }
                        }
                        
                        Text {
                            id: volumeText
                            text: "50%"
                            Layout.preferredWidth: 50
                        }
                    }
                    
                    // 带刻度的滑块
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "亮度:"
                            Layout.preferredWidth: 80
                        }
                        
                        Slider {
                            id: brightnessSlider
                            from: 0
                            to: 100
                            value: 75
                            stepSize: 25
                            snapMode: Slider.SnapAlways
                            Layout.fillWidth: true
                            
                            background: Rectangle {
                                x: brightnessSlider.leftPadding
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                implicitWidth: 200
                                implicitHeight: 4
                                width: brightnessSlider.availableWidth
                                height: implicitHeight
                                radius: 2
                                color: "#E0E0E0"
                                
                                Rectangle {
                                    width: brightnessSlider.visualPosition * parent.width
                                    height: parent.height
                                    color: "#2196F3"
                                    radius: 2
                                }
                            }
                            
                            handle: Rectangle {
                                x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * 
                                   (brightnessSlider.availableWidth - width)
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                implicitWidth: 20
                                implicitHeight: 20
                                radius: 10
                                color: brightnessSlider.pressed ? "#1976D2" : "#2196F3"
                                border.color: "white"
                                border.width: 2
                            }
                        }
                        
                        Text {
                            text: Math.round(brightnessSlider.value) + "%"
                            Layout.preferredWidth: 50
                        }
                    }
                    
                    // 垂直滑块
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 30
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 30
                            Layout.preferredHeight: 150
                        }
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 60
                            Layout.preferredHeight: 150
                        }
                        
                        Slider {
                            orientation: Qt.Vertical
                            from: 0
                            to: 100
                            value: 90
                            Layout.preferredHeight: 150
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                }
            }
            
            // ProgressBar 示例
            GroupBox {
                title: "ProgressBar 进度条"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "下载进度"
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            id: downloadProgress
                            from: 0
                            to: 100
                            value: 45
                            Layout.fillWidth: true
                        }
                        
                        Text {
                            text: Math.round(downloadProgress.value) + "%"
                            font.pixelSize: 12
                            color: "#666"
                        }
                    }
                    
                    // 不确定进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "正在加载..."
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            indeterminate: true
                            Layout.fillWidth: true
                        }
                    }
                    
                    // 自定义样式进度条
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Text {
                            text: "安装进度"
                            font.pixelSize: 14
                        }
                        
                        ProgressBar {
                            id: customProgress
                            from: 0
                            to: 100
                            value: 70
                            Layout.fillWidth: true
                            
                            background: Rectangle {
                                implicitWidth: 200
                                implicitHeight: 12
                                color: "#E0E0E0"
                                radius: 6
                            }
                            
                            contentItem: Item {
                                implicitWidth: 200
                                implicitHeight: 12
                                
                                Rectangle {
                                    width: customProgress.visualPosition * parent.width
                                    height: parent.height
                                    radius: 6
                                    color: customProgress.value < 30 ? "#F44336" :
                                           customProgress.value < 70 ? "#FF9800" : "#4CAF50"
                                    
                                    Behavior on color {
                                        ColorAnimation { duration: 300 }
                                    }
                                }
                            }
                        }
                    }
                    
                    // 控制按钮
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        
                        Button {
                            text: "开始"
                            onClicked: progressTimer.start()
                        }
                        
                        Button {
                            text: "暂停"
                            onClicked: progressTimer.stop()
                        }
                        
                        Button {
                            text: "重置"
                            onClicked: {
                                progressTimer.stop()
                                downloadProgress.value = 0
                                customProgress.value = 0
                            }
                        }
                    }
                    
                    Timer {
                        id: progressTimer
                        interval: 100
                        repeat: true
                        onTriggered: {
                            downloadProgress.value = (downloadProgress.value + 2) % 100
                            customProgress.value = (customProgress.value + 2) % 100
                        }
                    }
                }
            }
            
            // RangeSlider 示例
            GroupBox {
                title: "RangeSlider 范围滑块"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 15
                    
                    Text {
                        text: "价格范围选择"
                        font.pixelSize: 14
                    }
                    
                    RangeSlider {
                        id: priceRange
                        from: 0
                        to: 1000
                        first.value: 200
                        second.value: 800
                        stepSize: 50
                        Layout.fillWidth: true
                    }
                    
                    Text {
                        text: "¥" + Math.round(priceRange.first.value) + 
                              " - ¥" + Math.round(priceRange.second.value)
                        font.pixelSize: 16
                        color: "#2196F3"
                    }
                }
            }
        }
    }
}
````

### 10.4 ComboBox 和 SpinBox
````qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 500
    height: 600
    title: "下拉框和数字框"
    
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30
        
        // ComboBox 示例
        GroupBox {
            title: "ComboBox 下拉框"
            Layout.fillWidth: true
            
            ColumnLayout {
                anchors.fill: parent
                spacing: 20
                
                // 基本下拉框
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "选择城市:"
                        Layout.preferredWidth: 100
                    }
                    
                    ComboBox {
                        id: cityBox
                        model: ["北京", "上海", "广州", "深圳", "杭州"]
                        Layout.fillWidth: true
                        
                        onActivated: function(index) {
                            console.log("选择城市:", cityBox.currentText)
                        }
                    }
                }
                
                // 可编辑下拉框
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "输入或选择:"
                        Layout.preferredWidth: 100
                    }
                    
                    ComboBox {
                        editable: true
                        model: ["选项1", "选项2", "选项3"]
                        Layout.fillWidth: true
                        
                        onAccepted: {
                            if (find(editText) === -1) {
                                model.append({text: editText})
                            }
                        }
                    }
                }
                
                // 使用 ListModel
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "选择语言:"
                        Layout.preferredWidth: 100
                    }
                    
                    ComboBox {
                        id: languageBox
                        textRole: "name"
                        Layout.fillWidth: true
                        
                        model: ListModel {
                            ListElement { name: "中文"; code: "zh" }
                            ListElement { name: "English"; code: "en" }
                            ListElement { name: "日本語"; code: "ja" }
                            ListElement { name: "한국어"; code: "ko" }
                        }
                        
                        onActivated: {
                            var item = model.get(index)
                            console.log("选择语言:", item.name, item.code)
                        }
                    }
                }
                
                // 自定义委托
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "选择颜色:"
                        Layout.preferredWidth: 100
                    }
                    
                    ComboBox {
                        Layout.fillWidth: true
                        model: ["红色", "绿色", "蓝色", "黄色"]
                        
                        delegate: ItemDelegate {
                            width: parent.width
                            
                            contentItem: Row {
                                spacing: 10
                                
                                Rectangle {
                                    width: 20
                                    height: 20
                                    color: getColor(modelData)
                                    border.color: "#ccc"
                                    anchors.verticalCenter: parent.verticalCenter
                                    
                                    function getColor(name) {
                                        var colors = {
                                            "红色": "#F44336",
                                            "绿色": "#4CAF50",
                                            "蓝色": "#2196F3",
                                            "黄色": "#FFEB3B"
                                        }
                                        return colors[name] || "#999"
                                    }
                                }
                                
                                Text {
                                    text: modelData
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }
                        }
                    }
                }
            }
        }
        
        // SpinBox 示例
        GroupBox {
            title: "SpinBox 数字框"
            Layout.fillWidth: true
            
            ColumnLayout {
                anchors.fill: parent
                spacing: 20
                
                // 基本数字框
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "数量:"
                        Layout.preferredWidth: 100
                    }
                    
                    SpinBox {
                        id: quantityBox
                        from: 1
                        to: 100
                        value: 10
                        
                        onValueChanged: {
                            console.log("数量:", value)
                        }
                    }
                }
                
                // 步长控制
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "价格 (¥):"
                        Layout.preferredWidth: 100
                    }
                    
                    SpinBox {
                        from: 0
                        to: 10000
                        stepSize: 100
                        value: 1000
                        
                        property int decimals: 2
                        property real realValue: value / 100
                        
                        validator: DoubleValidator {
                            bottom: Math.min(parent.from, parent.to)
                            top: Math.max(parent.from, parent.to)
                        }
                        
                        textFromValue: function(value, locale) {
                            return Number(value / 100).toLocaleString(locale, 'f', decimals)
                        }
                        
                        valueFromText: function(text, locale) {
                            return Number.fromLocaleString(locale, text) * 100
                        }
                    }
                }
                
                // 时间选择
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "时间:"
                        Layout.preferredWidth: 100
                    }
                    
                    SpinBox {
                        id: hourBox
                        from: 0
                        to: 23
                        value: 12
                        
                        textFromValue: function(value) {
                            return value.toString().padStart(2, '0')
                        }
                    }
                    
                    Text {
                        text: ":"
                        font.pixelSize: 20
                    }
                    
                    SpinBox {
                        id: minuteBox
                        from: 0
                        to: 59
                        value: 30
                        
                        textFromValue: function(value) {
                            return value.toString().padStart(2, '0')
                        }
                    }
                }
                
                // 自定义样式
                RowLayout {
                    Layout.fillWidth: true
                    
                    Text {
                        text: "评分:"
                        Layout.preferredWidth: 100
                    }
                    
                    SpinBox {
                        from: 0
                        to: 5
                        value: 3
                        
                        contentItem: TextInput {
                            text: parent.textFromValue(parent.value, parent.locale)
                            font.pixelSize: 18
                            font.bold: true
                            color: "#2196F3"
                            horizontalAlignment: Qt.AlignHCenter
                            verticalAlignment: Qt.AlignVCenter
                            readOnly: !parent.editable
                            validator: parent.validator
                            inputMethodHints: Qt.ImhFormattedNumbersOnly
                        }
                        
                        up.indicator: Rectangle {
                            x: parent.width - width
                            height: parent.height
                            implicitWidth: 40
                            color: parent.up.pressed ? "#E3F2FD" : "#F5F5F5"
                            border.color: "#2196F3"
                            
                            Text {
                                text: "+"
                                font.pixelSize: 20
                                anchors.centerIn: parent
                                color: "#2196F3"
                            }
                        }
                        
                        down.indicator: Rectangle {
                            x: 0
                            height: parent.height
                            implicitWidth: 40
                            color: parent.down.pressed ? "#E3F2FD" : "#F5F5F5"
                            border.color: "#2196F3"
                            
                            Text {
                                text: "-"
                                font.pixelSize: 20
                                anchors.centerIn: parent
                                color: "#2196F3"
                            }
                        }
                    }
                    
                    Text {
                        text: "⭐".repeat(5)
                        font.pixelSize: 20
                    }
                }
            }
        }
        
        Item {
            Layout.fillHeight: true
        }
    }
}
````

---

## 第十一章：数据绑定与属性

### 11.1 属性绑定机制
````qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 30
        
        // 简单属性绑定
        Rectangle {
            id: master
            width: 200
            height: 100
            color: "#2196F3"
            
            Text {
                text: "主控方块\n宽度: " + master.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        Rectangle {
            id: slave
            // 绑定到 master 的宽度
            width: master.width
            height: 100
            color: "#4CAF50"
            
            Text {
                text: "跟随方块\n宽度: " + slave.width
                anchors.centerIn: parent
                color: "white"
                horizontalAlignment: Text.AlignHCenter
            }
        }
        
        // 控制滑块
        Row {
            spacing: 15
            
            Text {
                text: "调整宽度:"
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 300
                height: 40
                color: "#f0f0f0"
                radius: 20
                
                Rectangle {
                    id: slider
                    width: 40
                    height: 40
                    radius: 20
                    color: "#FF9800"
                    x: 0
                    
                    // 根据滑块位置更新 master 宽度
                    onXChanged: {
                        var minWidth = 100
                        var maxWidth = 400
                        var ratio = x / (parent.width - width)
                        master.width = minWidth + ratio * (maxWidth - minWidth)
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        drag.target: parent
                        drag.axis: Drag.XAxis
                        drag.minimumX: 0
                        drag.maximumX: parent.parent.width - parent.width
                    }
                }
            }
        }
    }
}
````

### 11.2 自定义属性
````qml
import QtQuick

Rectangle {
    width: 500
    height: 400
    color: "#f5f5f5"
    
    Rectangle {
        id: customPropertiesDemo
        width: 300
        height: 250
        color: "white"
        radius: 15
        anchors.centerIn: parent
        
        // 定义自定义属性
        property string title: "用户信息"
        property int userAge: 25
        property real userScore: 85.5
        property bool isActive: true
        property color themeColor: "#2196F3"
        property var userData: {
            "name": "张三",
            "email": "zhangsan@example.com",
            "phone": "138-0000-0000"
        }

        // 只读属性
        readonly property string appVersion: "1.0.0"

        // 属性别名
        property alias infoText: infoDisplay.text
        property alias mainColor: headerRect.color

        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 15

            // 标题栏
            Rectangle {
                id: headerRect
                width: parent.width
                height: 50
                color: customPropertiesDemo.themeColor
                radius: 10

                Text {
                    text: customPropertiesDemo.title
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                }
            }

            // 信息显示
            Column {
                width: parent.width
                spacing: 10

                Text {
                    text: "姓名: " + customPropertiesDemo.userData.name
                    font.pixelSize: 14
                }

                Text {
                    text: "年龄: " + customPropertiesDemo.userAge
                    font.pixelSize: 14
                }

                Text {
                    text: "分数: " + customPropertiesDemo.userScore
                    font.pixelSize: 14
                }

                Text {
                    text: "邮箱: " + customPropertiesDemo.userData.email
                    font.pixelSize: 14
                }

                Text {
                    text: "状态: " + (customPropertiesDemo.isActive ? "在线" : "离线")
                    font.pixelSize: 14
                    color: customPropertiesDemo.isActive ? "#4CAF50" : "#F44336"
                }

                Text {
                    id: infoDisplay
                    text: "版本: " + customPropertiesDemo.appVersion
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }

        // 属性变化监听
        onUserAgeChanged: {
            console.log("年龄变更为:", userAge)
        }

        onIsActiveChanged: {
            console.log("状态变更为:", isActive ? "在线" : "离线")
        }
    }

    // 修改属性的按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 10

        Rectangle {
            width: 100
            height: 40
            color: "#4CAF50"
            radius: 5

            Text {
                text: "增加年龄"
                anchors.centerIn: parent
                color: "white"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: customPropertiesDemo.userAge++
            }
        }

        Rectangle {
            width: 100
            height: 40
            color: "#FF9800"
            radius: 5

            Text {
                text: "切换状态"
                anchors.centerIn: parent
                color: "white"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: customPropertiesDemo.isActive = !customPropertiesDemo.isActive
            }
        }

        Rectangle {
            width: 100
            height: 40
            color: "#9C27B0"
            radius: 5

            Text {
                text: "改变主题"
                anchors.centerIn: parent
                color: "white"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    var colors = ["#2196F3", "#4CAF50", "#FF9800", "#E91E63"]
                    var index = Math.floor(Math.random() * colors.length)
                    customPropertiesDemo.themeColor = colors[index]
                }
            }
        }
    }
}
````

### 11.3 属性分组

```qml
import QtQuick

Rectangle {
    width: 600
    height: 400
    color: "white"
    
    Rectangle {
        id: styledRect
        width: 300
        height: 200
        anchors.centerIn: parent
        
        // 属性分组：border
        border {
            width: 3
            color: "#2196F3"
        }
        
        // 属性分组：font
        property font customFont: Qt.font({
            family: "Arial",
            pixelSize: 18,
            bold: true,
            italic: false
        })
        
        Text {
            text: "属性分组示例"
            anchors.centerIn: parent
            font: styledRect.customFont
            color: styledRect.border.color
        }
        
        // 自定义属性分组
        property QtObject theme: QtObject {
            property color primaryColor: "#2196F3"
            property color secondaryColor: "#4CAF50"
            property color backgroundColor: "#F5F5F5"
            property int spacing: 10
            property int borderRadius: 8
        }
        
        Column {
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 50
            spacing: styledRect.theme.spacing
            
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.primaryColor
                radius: styledRect.theme.borderRadius
                
                Text {
                    text: "主色"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
            
            Rectangle {
                width: 100
                height: 40
                color: styledRect.theme.secondaryColor
                radius: styledRect.theme.borderRadius
                
                Text {
                    text: "辅色"
                    anchors.centerIn: parent
                    color: "white"
                }
            }
        }
    }
}
```

### 11.4 附加属性

```qml
import QtQuick
import QtQuick.Layouts

Rectangle {
    width: 700
    height: 500
    color: "#f5f5f5"
    
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        Text {
            text: "附加属性示例"
            font.pixelSize: 24
            font.bold: true
        }
        
        // Keys 附加属性
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: "white"
            radius: 8
            focus: true
            
            Text {
                id: keyText
                text: "按下键盘上的任意键"
                anchors.centerIn: parent
                font.pixelSize: 16
            }
            
            Keys.onPressed: function(event) {
                keyText.text = "按下了: " + event.text
            }
        }
        
        // Layout 附加属性
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 8
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                Rectangle {
                    Layout.preferredWidth: 100
                    Layout.fillHeight: true
                    color: "#2196F3"
                    radius: 5
                    
                    Text {
                        text: "固定宽度\n100px"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: "#4CAF50"
                    radius: 5
                    
                    Text {
                        text: "填充剩余\n空间"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
                
                Rectangle {
                    Layout.preferredWidth: 150
                    Layout.fillHeight: true
                    color: "#FF9800"
                    radius: 5
                    
                    Text {
                        text: "固定宽度\n150px"
                        anchors.centerIn: parent
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }
        }
        
        // ListView 附加属性
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 150
            color: "white"
            radius: 8
            
            ListView {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 5
                clip: true
                
                model: 10
                
                delegate: Rectangle {
                    width: ListView.view.width
                    height: 30
                    color: ListView.isCurrentItem ? "#E3F2FD" : "#F5F5F5"
                    radius: 5
                    
                    Text {
                        text: "项目 " + (index + 1) + 
                              (ListView.isCurrentItem ? " (当前)" : "")
                        anchors.centerIn: parent
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        onClicked: ListView.view.currentIndex = index
                    }
                }
            }
        }
    }
}
```

### 11.5 属性值源

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "white"
    
    Column {
        anchors.centerIn: parent
        spacing: 40
        
        // Binding 对象
        Rectangle {
            id: bindingDemo
            width: 200
            height: 100
            color: "#2196F3"
            
            property bool useBinding: true
            
            Binding {
                target: bindingDemo
                property: "color"
                value: "#4CAF50"
                when: bindingDemo.useBinding
            }
            
            Text {
                text: "点击切换绑定"
                anchors.centerIn: parent
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: parent.useBinding = !parent.useBinding
            }
        }
        
        // Timer 属性值源
        Rectangle {
            width: 200
            height: 100
            color: timerRect.active ? "#FF9800" : "#E0E0E0"
            
            property bool active: false
            
            Text {
                text: "定时器: " + (parent.active ? "运行中" : "已停止")
                anchors.centerIn: parent
                color: parent.active ? "white" : "#666"
            }
            
            Timer {
                id: timerRect
                interval: 1000
                running: true
                repeat: true
                onTriggered: parent.active = !parent.active
            }
        }
        
        // Animation 属性值源
        Rectangle {
            id: animRect
            width: 100
            height: 100
            color: "#9C27B0"
            
            SequentialAnimation on rotation {
                loops: Animation.Infinite
                running: true
                
                NumberAnimation {
                    from: 0
                    to: 360
                    duration: 2000
                    easing.type: Easing.InOutQuad
                }
                
                PauseAnimation {
                    duration: 500
                }
            }
            
            Text {
                text: "旋转"
                anchors.centerIn: parent
                color: "white"
            }
        }
        
        // 属性绑定表达式
        Row {
            spacing: 20
            
            Rectangle {
                id: sourceRect
                width: 80
                height: 80
                color: "#F44336"
                
                property int counter: 0
                
                Text {
                    text: parent.counter
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: parent.counter++
                }
            }
            
            Text {
                text: "→"
                font.pixelSize: 32
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 80
                height: 80
                color: "#4CAF50"
                
                // 绑定到 sourceRect.counter
                property int value: sourceRect.counter * 2
                
                Text {
                    text: parent.value
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: 24
                }
            }
        }
    }
}
```

---

## 第十二章：JavaScript 集成

### 12.1 在 QML 中使用 JavaScript

```qml
import QtQuick

Rectangle {
    width: 600
    height: 700
    color: "#f5f5f5"
    
    Column {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20
        
        Text {
            text: "JavaScript 集成示例"
            font.pixelSize: 24
            font.bold: true
        }
        
        // 内联 JavaScript 函数
        Rectangle {
            width: parent.width
            height: 100
            color: "white"
            radius: 8
            
            // 定义 JavaScript 函数
            function calculateBMI(weight, height) {
                var bmi = weight / (height * height)
                return bmi.toFixed(2)
            }
            
            function getBMICategory(bmi) {
                if (bmi < 18.5) return "偏瘦"
                if (bmi < 24) return "正常"
                if (bmi < 28) return "偏胖"
                return "肥胖"
            }
            
            Column {
                anchors.centerIn: parent
                spacing: 10
                
                Text {
                    text: "BMI 计算器"
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Row {
                    spacing: 10
                    
                    Text { text: "体重(kg):"; anchors.verticalCenter: parent.verticalCenter }
                    Rectangle {
                        width: 80
                        height: 30
                        border.color: "#ccc"
                        TextInput {
                            id: weightInput
                            anchors.fill: parent
                            anchors.margins: 5
                            text: "70"
                            validator: DoubleValidator { bottom: 1; top: 300 }
                        }
                    }
                    
                    Text { text: "身高(m):"; anchors.verticalCenter: parent.verticalCenter }
                    Rectangle {
                        width: 80
                        height: 30
                        border.color: "#ccc"
                        TextInput {
                            id: heightInput
                            anchors.fill: parent
                            anchors.margins: 5
                            text: "1.75"
                            validator: DoubleValidator { bottom: 0.5; top: 3.0 }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: "#2196F3"
                        radius: 5
                        
                        Text {
                            text: "计算"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                var bmi = parent.parent.parent.parent.calculateBMI(
                                    parseFloat(weightInput.text),
                                    parseFloat(heightInput.text)
                                )
                                var category = parent.parent.parent.parent.getBMICategory(bmi)
                                resultText.text = "BMI: " + bmi + " (" + category + ")"
                            }
                        }
                    }
                }
                
                Text {
                    id: resultText
                    text: "请输入数据并计算"
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: "#666"
                }
            }
        }
        
        // 数组和对象操作
        Rectangle {
            width: parent.width
            height: 200
            color: "white"
            radius: 8
            
            property var tasks: [
                { id: 1, title: "学习 QML", completed: false },
                { id: 2, title: "编写代码", completed: true },
                { id: 3, title: "测试程序", completed: false }
            ]
            
            function addTask(title) {
                var newTask = {
                    id: tasks.length + 1,
                    title: title,
                    completed: false
                }
                tasks.push(newTask)
                tasks = tasks  // 触发属性更新
            }
            
            function toggleTask(index) {
                tasks[index].completed = !tasks[index].completed
                tasks = tasks  // 触发属性更新
            }
            
            Column {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                Text {
                    text: "任务列表"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                Repeater {
                    model: parent.parent.tasks
                    
                    Row {
                        spacing: 10
                        
                        Rectangle {
                            width: 20
                            height: 20
                            border.color: "#666"
                            color: modelData.completed ? "#4CAF50" : "transparent"
                            
                            Text {
                                text: "✓"
                                anchors.centerIn: parent
                                color: "white"
                                visible: modelData.completed
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: parent.parent.parent.parent.toggleTask(index)
                            }
                        }
                        
                        Text {
                            text: modelData.title
                            font.strikeout: modelData.completed
                            color: modelData.completed ? "#999" : "#333"
                        }
                    }
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 200
                        height: 30
                        border.color: "#ccc"
                        
                        TextInput {
                            id: newTaskInput
                            anchors.fill: parent
                            anchors.margins: 5
                            
                            Keys.onReturnPressed: {
                                if (text.trim().length > 0) {
                                    parent.parent.parent.parent.addTask(text)
                                    text = ""
                                }
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 60
                        height: 30
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "添加"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (newTaskInput.text.trim().length > 0) {
                                    parent.parent.parent.parent.addTask(newTaskInput.text)
                                    newTaskInput.text = ""
                                }
                            }
                        }
                    }
                }
            }
        }
        
        // 字符串操作
        Rectangle {
            width: parent.width
            height: 150
            color: "white"
            radius: 8
            
            function formatText(text) {
                return text.trim().toLowerCase()
                    .split(' ')
                    .map(word => word.charAt(0).toUpperCase() + word.slice(1))
                    .join(' ')
            }
            
            function reverseText(text) {
                return text.split('').reverse().join('')
            }
            
            Column {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 10
                
                Text {
                    text: "字符串工具"
                    font.pixelSize: 16
                    font.bold: true
                }
                
                Rectangle {
                    width: parent.width
                    height: 40
                    border.color: "#ccc"
                    
                    TextInput {
                        id: stringInput
                        anchors.fill: parent
                        anchors.margins: 10
                        text: "hello world"
                        font.pixelSize: 14
                    }
                }
                
                Row {
                    spacing: 10
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#2196F3"
                        radius: 5
                        
                        Text {
                            text: "首字母大写"
                            anchors.centerIn: parent
                            color: "white"
                            font.pixelSize: 11
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                stringInput.text = parent.parent.parent.parent.formatText(stringInput.text)
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#4CAF50"
                        radius: 5
                        
                        Text {
                            text: "反转"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                stringInput.text = parent.parent.parent.parent.reverseText(stringInput.text)
                            }
                        }
                    }
                    
                    Rectangle {
                        width: 80
                        height: 35
                        color: "#FF9800"
                        radius: 5
                        
                        Text {
                            text: "大写"
                            anchors.centerIn: parent
                            color: "white"
                        }
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                stringInput.text = stringInput.text.toUpperCase()
                            }
                        }
                    }
                }
                
                Text {
                    text: "长度: " + stringInput.text.length + " 字符"
                    font.pixelSize: 12
                    color: "#666"
                }
            }
        }
    }
}
```

-----

### 12.2 外部 JavaScript 文件

​	当 JavaScript 逻辑变得复杂时，将其内联在 QML 文件中会使代码难以维护。最佳实践是将可重用的 JavaScript 函数组织到单独的 `.js` 文件中。

这些 `.js` 文件被称为“JavaScript 库”。为了让 QML 引擎能够正确识别和优化它们，必须在文件的顶部（或至少在第一个函数之外）添加 `.pragma library` 声明。

**创建 `utils.js` 文件：**

```javascript
// utils.js
.pragma library

// 数学工具函数
function formatNumber(num, decimals) {
    return Number(num).toFixed(decimals || 2)
}

function randomInRange(min, max) {
    return Math.floor(Math.random() * (max - min + 1)) + min
}

function clamp(value, min, max) {
    return Math.max(min, Math.min(max, value))
}

// 日期工具函数
function formatDate(date) {
    var d = date || new Date()
    var year = d.getFullYear()
    var month = String(d.getMonth() + 1).padStart(2, '0')
    var day = String(d.getDate()).padStart(2, '0')
    return year + '-' + month + '-' + day
}

// 颜色工具函数
function randomColor() {
    var letters = '0123456789ABCDEF'
    var color = '#'
    for (var i = 0; i < 6; i++) {
        color += letters[Math.floor(Math.random() * 16)]
    }
    return color
}

// 验证函数
function isEmail(email) {
    var re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return re.test(email)
}
```

**在 QML 中导入和使用 `utils.js`：**

使用 `import "path/to/file.js" as Alias` 语法来导入。

```qml
// main.qml
import QtQuick
import "utils.js" as Utils  // 导入 JS 库并设置别名为 Utils

Rectangle {
    width: 600
    height: 500
    color: "#f5f5f5"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            id: dateText
            text: "日期: " + Utils.formatDate(new Date()) // 调用 JS 函数
            font.pixelSize: 18
        }

        Text {
            id: emailStatus
            text: "请输入邮箱"
            font.pixelSize: 16
        }

        TextInput {
            id: emailInput
            width: 300
            height: 40
            placeholderText: "example@email.com"
            font.pixelSize: 16
            
            onTextChanged: {
                if (Utils.isEmail(text)) { // 调用 JS 函数进行验证
                    emailStatus.text = "邮箱格式正确"
                    emailStatus.color = "#4CAF50"
                } else {
                    emailStatus.text = "邮箱格式错误"
                    emailStatus.color = "#F44336"
                }
            }
        }

        Rectangle {
            id: colorBox
            width: 100
            height: 100
            color: Utils.randomColor() // 调用 JS 函数
            radius: 8

            Text {
                text: "点击变色"
                anchors.centerIn: parent
                color: "white"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    colorBox.color = Utils.randomColor()
                }
            }
        }
    }
}
```

### 12.3 QML 与 C++ 交互

​	QML 的强大之处在于它能与 C++ 后端无缝集成。QML 负责界面（View），C++ 负责业务逻辑和数据处理（Model/Controller）。

#### 12.3.1 在 QML 中调用 C++ 方法

​	要使 C++ 对象的公有方法能被 QML 调用，该方法需要被声明为 `Q_INVOKABLE`。

**C++ 端 (backend.h):**

```cpp
#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QString>

class Backend : public QObject
{
    Q_OBJECT
public:
    explicit Backend(QObject *parent = nullptr);

    // 声明为 Q_INVOKABLE，QML 即可调用
    Q_INVOKABLE void performAction(const QString &actionName);
    
    Q_INVOKABLE QString getUserData() const;
};

#endif // BACKEND_H
```

**C++ 端 (backend.cpp):**

```cpp
#include "backend.h"
#include <QDebug>

Backend::Backend(QObject *parent) : QObject(parent) {}

void Backend::performAction(const QString &actionName)
{
    qDebug() << "C++: Action performed:" << actionName;
}

QString Backend::getUserData() const
{
    // 假设这是从数据库或网络获取的数据
    return "User: John Doe";
}
```

#### 12.3.2 注册 C++ 对象到 QML

​	为了让 QML 能访问 `Backend` 对象，我们需要在 `main.cpp` 中将其注册到 QML 上下文中。最简单的方法是使用 `setContextProperty`。

**C++ 端 (main.cpp):**

```cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext> // 包含头文件
#include "backend.h"  // 包含我们的 C++ 类

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    Backend backend; // 创建 C++ 对象实例

    QQmlApplicationEngine engine;

    // 将 C++ 对象注册到 QML 根上下文
    // QML 中可以通过 "cppBackend" 这个名字来访问该对象
    engine.rootContext()->setContextProperty("cppBackend", &backend);

    const QUrl url(u"qrc:/main.qml"_qs);
    // ... (省略部分 engine.load 代码)
    engine.load(url);

    return app.exec();
}
```

**QML 端 (main.qml):**

```qml
import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: "C++ Integration"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            id: infoText
            text: "等待 C++ 数据..."
            font.pixelSize: 20
        }

        Button {
            text: "从 C++ 获取数据"
            onClicked: {
                // 调用 C++ 的 Q_INVOKABLE 方法
                var data = cppBackend.getUserData()
                infoText.text = data
            }
        }

        Button {
            text: "通知 C++ 执行操作"
            onClicked: {
                // 调用 C++ 的 Q_INVOKABLE 方法并传递参数
                cppBackend.performAction("QML Button Clicked")
            }
        }
    }
}
```

#### 12.3.3 C++ 属性与 QML 绑定

​	C++ 对象的属性（Property）可以与 QML 自动绑定。这需要使用 Qt 的元对象系统（Meta-Object System）和 `Q_PROPERTY` 宏。

**C++ 端 (backend.h):**

```cpp
#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QString>

class Backend : public QObject
{
    Q_OBJECT
    
    // 声明一个 Q_PROPERTY
    // READ: QML 读取属性时调用的 C++ getter 函数
    // NOTIFY: 当 C++ 属性变化时，必须发射这个 signal，QML 才能自动更新
    Q_PROPERTY(QString message READ message NOTIFY messageChanged)

public:
    explicit Backend(QObject *parent = nullptr);

    QString message() const;
    void updateMessage(); // 模拟一个触发消息更新的函数

signals:
    // NOTIFY 信号
    void messageChanged();

private:
    QString m_message;
    int m_counter = 0;
};

#endif // BACKEND_H
```

**C++ 端 (backend.cpp):**

```cpp
#include "backend.h"
#include <QDebug>
#include <QTimer>

Backend::Backend(QObject *parent) : QObject(parent), m_message("Initial Message")
{
    // 创建一个定时器，每 3 秒更新一次 message
    QTimer *timer = new QTimer(this);
    connect(timer, &QTimer::timeout, this, &Backend::updateMessage);
    timer->start(3000);
}

QString Backend::message() const
{
    return m_message;
}

void Backend::updateMessage()
{
    m_counter++;
    m_message = QString("C++ Message Updated: %1").arg(m_counter);
    qDebug() << "C++: Updating message to" << m_message;

    // 发射信号！这是 QML 绑定的关键
    emit messageChanged();
}
```

**QML 端 (main.qml):**

```qml
import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: "C++ Property Binding"

    // 绑定到 C++ 属性
    // 当 C++ 发射 messageChanged() 信号时，这个 text 属性会自动更新
    Text {
        anchors.centerIn: parent
        font.pixelSize: 24
        text: cppBackend.message // 直接绑定
        color: "#2196F3"
    }
}
```

#### 12.3.4 C++ 信号与 QML 槽

​	C++ 可以定义 `signal`，QML 可以像处理 QML 信号一样处理它。

**C++ 端 (backend.h):**

```cpp
// ... (在 Backend 类中添加)
signals:
    // 一个带参数的 C++ 信号
    void dataReady(const QString &data, int value);
```

**C++ 端 (backend.cpp):**

```cpp
// ... (在 Backend 的构造函数或某个方法中)
void Backend::someFunction() {
    // 模拟数据处理完成，发射信号
    emit dataReady("Processed Data", 123);
}
```

**QML 端 (main.qml):**

```qml
import QtQuick

Window {
    // ...
    
    // 1. 使用 Connections 对象
    Connections {
        target: cppBackend // 监听 C++ 对象
        
        // 信号处理器：on<SignalName>
        function onDataReady(data, value) {
            console.log("QML received C++ signal:")
            console.log("Data:", data)
            console.log("Value:", value)
        }
    }

    // 2. (如果是在 C++ 类型的实例上)
    // 假设我们通过 qmlRegisterType 注册了 Backend
    /*
    Backend {
        id: myBackendInstance
        onDataReady: {
            console.log("Data:", data, "Value:", value)
        }
    }
    */
}
```

### 12.4 注册 C++ 类型到 QML

​	`setContextProperty` 适合注册单个全局对象。但如果想在 QML 中像使用 `Rectangle` 一样创建 C++ 类型的多个实例，就需要使用 `qmlRegisterType`。而Qt6.2之后引入了QML_ELEMENT宏，用于将 C++ 类注册为 QML 类型，使其能够在 QML 中直接使用。通过这个宏，开发者可以将 C++ 类暴露给 QML，从而在 QML 文件中像使用内置元素一样使用这些类。

**C++ 端 (main.cpp):**

```cpp
#include "backend.h"

int main(int argc, char *argv[])
{
    // ...
    
    // 注册类型
    // 参数1: URI (包名)
    // 参数2: 主版本号
    // 参数3: 次版本号
    // 参数4: QML 中的类型名
    qmlRegisterType<Backend>("com.mycompany.backend", 1, 0, "Backend");

    QQmlApplicationEngine engine;
    // engine.rootContext()->setContextProperty("cppBackend", &backend); // 不再需要
    // ...
    engine.load(url);
    // ...
}
```

```cpp
// 使用 QML_ELEMENT 宏 (推荐)
#include <QObject>
#include <QtQml/qqml.h>

class UserManager : public QObject {
    Q_OBJECT
    QML_ELEMENT  // Qt 6.2+
    Q_PROPERTY(QString userName READ userName WRITE setUserName NOTIFY userNameChanged)
    
public:
    explicit UserManager(QObject *parent = nullptr);
    
    QString userName() const;
    void setUserName(const QString &name);
    
    Q_INVOKABLE void login(const QString &username, const QString &password);
    
signals:
    void userNameChanged();
    void loginSucceeded();
    void loginFailed(const QString &error);
    
private:
    QString m_userName;
};
```

**QML 端 (main.qml):**

```qml
import QtQuick
import com.mycompany.backend 1.0 // 导入 C++ 注册的包

Window {
    width: 640
    height: 480
    visible: true
    title: "qmlRegisterType"

    // 像创建 QML 组件一样创建 C++ 类型的实例
    Backend {
        id: backend1
        
        // 绑定 C++ 属性
        Text {
            text: "Backend 1 Message: " + backend1.message
            y: 20
        }
    }

    Backend {
        id: backend2
        
        // 绑定 C++ 属性
        Text {
            text: "Backend 2 Message: " + backend2.message
            y: 60
        }
    }
}
```

-----

## 第十三章：Canvas 画布

​	`Canvas` 是一个 QML 类型，提供了一个 2D 绘图 API，其灵感来自于 HTML5 的 Canvas。它允许你使用 JavaScript 进行即时模式 (immediate-mode) 的 2D 绘图。

**何时使用 Canvas：**

  * 当你需要绘制复杂的 2D 图形、图表或进行像素级操作时。
  * 当你熟悉 HTML5 Canvas API 时。
  * 当 QML 的 `Shape` 类型（Qt 6.2+）或场景图（Scene Graph）不方便实现特定效果时。

**注意：** `Canvas` 是一种即时模式 API，这意味着它不会像 `Rectangle` 或 `Text` 那样保留绘制状态。你必须在 `onPaint` 信号处理器中完成所有绘图操作。

### 13.1 Canvas 基本用法

​	`Canvas` 元素本身是透明的。你必须实现 `onPaint` 信号处理器来绘制内容。

```qml
import QtQuick

Rectangle {
    width: 600
    height: 500
    color: "#f5f5f5"

    Canvas {
        id: canvas
        anchors.centerIn: parent
        width: 400
        height: 300
        
        // onPaint 是核心
        onPaint: {
            // 1. 获取 2D 上下文
            var ctx = getContext("2d")
            
            // 2. 清除画布 (如果需要)
            ctx.clearRect(0, 0, width, height)

            // 3. 设置绘图属性
            ctx.fillStyle = "#2196F3"
            ctx.strokeStyle = "#F44336"
            ctx.lineWidth = 4

            // 4. 绘制一个填充矩形
            ctx.fillRect(20, 20, 150, 100)

            // 5. 绘制一个描边矩形
            ctx.strokeRect(200, 20, 150, 100)
        }
    }
}
```

### 13.2 绘制路径

​	路径用于绘制复杂的形状，如直线、曲线、圆形等。

```qml
import QtQuick

Canvas {
    width: 400
    height: 400

    onPaint: {
        var ctx = getContext("2d")

        // 示例 1: 绘制一个三角形
        ctx.beginPath()         // 开始新路径
        ctx.moveTo(50, 50)      // 移动画笔到起点
        ctx.lineTo(150, 50)     // 画线
        ctx.lineTo(100, 150)    // 画线
        ctx.closePath()         // 闭合路径 (连接终点和起点)
        
        ctx.fillStyle = "#4CAF50"
        ctx.fill()              // 填充
        ctx.strokeStyle = "black"
        ctx.lineWidth = 2
        ctx.stroke()            // 描边

        // 示例 2: 绘制一个圆形 (使用 arc)
        ctx.beginPath()
        // arc(x, y, radius, startAngle, endAngle, [anticlockwise])
        // 角度使用弧度 (Radians)
        ctx.arc(250, 100, 50, 0, 2 * Math.PI) // 2 * PI = 360度
        
        ctx.fillStyle = "#FF9800"
        ctx.fill()

        // 示例 3: 绘制贝塞尔曲线
        ctx.beginPath()
        ctx.moveTo(50, 200)
        // quadraticCurveTo(cp1x, cp1y, x, y) - 二次
        // bezierCurveTo(cp1x, cp1y, cp2x, cp2y, x, y) - 三次
        ctx.bezierCurveTo(100, 300, 250, 300, 300, 200)
        
        ctx.lineWidth = 5
        ctx.strokeStyle = "#9C27B0"
        ctx.stroke()
    }
}
```

### 13.3 样式、渐变与阴影

```qml
import QtQuick

Canvas {
    width: 400
    height: 400

    onPaint: {
        var ctx = getContext("2d")

        // 示例 1: 线性渐变
        var gradient = ctx.createLinearGradient(0, 0, 400, 0) // 从左到右
        gradient.addColorStop(0, "#E91E63")
        gradient.addColorStop(0.5, "#2196F3")
        gradient.addColorStop(1, "#4CAF50")

        ctx.fillStyle = gradient
        ctx.fillRect(20, 20, 360, 100)

        // 示例 2: 径向渐变
        var radialGrad = ctx.createRadialGradient(200, 250, 10, 200, 250, 100)
        radialGrad.addColorStop(0, "white")
        radialGrad.addColorStop(1, "#00BCD4")

        ctx.fillStyle = radialGrad
        ctx.fillRect(100, 150, 200, 200)

        // 示例 3: 阴影
        ctx.shadowColor = "rgba(0, 0, 0, 0.5)"
        ctx.shadowBlur = 10
        ctx.shadowOffsetX = 5
        ctx.shadowOffsetY = 5

        ctx.fillStyle = "white"
        ctx.fillRect(50, 300, 100, 50)
        
        // 清除阴影
        ctx.shadowColor = "transparent"
        ctx.shadowBlur = 0
    }
}
```

### 13.4 绘制文本和图像

```qml
import QtQuick

Canvas {
    id: canvas
    width: 400
    height: 400

    // 用于加载图像
    property QtObject imageLoader: Image {
        source: "https://via.placeholder.com/100"
        visible: false
        onStatusChanged: {
            if (status === Image.Ready) {
                canvas.requestPaint() // 图像加载完成后重绘 Canvas
            }
        }
    }

    onPaint: {
        var ctx = getContext("2d")

        // 示例 1: 绘制文本
        ctx.font = "bold 32px Arial"
        ctx.fillStyle = "#333"
        ctx.textAlign = "center"
        ctx.fillText("Hello Canvas!", 200, 100)

        ctx.font = "16px sans-serif"
        ctx.strokeStyle = "#F44336"
        ctx.textAlign = "left"
        ctx.strokeText("这是描边文本", 50, 150)

        // 示例 2: 绘制图像
        if (imageLoader.status === Image.Ready) {
            // drawImage(image, dx, dy)
            ctx.drawImage(imageLoader.source, 50, 200)

            // drawImage(image, dx, dy, dWidth, dHeight) - 带缩放
            ctx.drawImage(imageLoader.source, 200, 200, 150, 150)
        }
    }
}
```

### 13.5 变换 (Transformations)

​	变换（如平移、旋转、缩放）会影响坐标系，它们是累积的。使用 `ctx.save()` 和 `ctx.restore()` 来保存和恢复上下文状态（包括变换、样式等）是一个好习惯。

```qml
import QtQuick

Canvas {
    width: 400
    height: 400

    onPaint: {
        var ctx = getContext("2d")

        // 示例 1: 旋转
        ctx.save() // 保存当前状态
        ctx.fillStyle = "#FF9800"

        // 将原点 (0,0) 移动到画布中心
        ctx.translate(200, 200)
        
        // 旋转坐标系 (45度)
        var angleInRadians = 45 * Math.PI / 180
        ctx.rotate(angleInRadians)

        // 在新的(旋转后的)坐标系的原点绘制
        // 注意：它会被绘制在 (200, 200) 并旋转 45 度
        ctx.fillRect(-50, -50, 100, 100) // 绘制一个以 (0,0) 为中心的矩形

        ctx.restore() // 恢复到 translate 和 rotate 之前的状态

        // 示例 2: 缩放
        ctx.save()
        ctx.fillStyle = "#9C27B0"
        ctx.translate(50, 50)
        
        // 缩放坐标系
        ctx.scale(2, 2) // 放大两倍
        
        ctx.fillRect(0, 0, 50, 50) // 实际会绘制在 (50, 50)，大小为 100x100
        
        ctx.restore()
    }
}
```

### 13.6 Canvas 动画

​	`Canvas` 自身不支持动画。你必须使用 `Timer` 或 `NumberAnimation` 来周期性地改变属性，并调用 `canvas.requestPaint()` 来触发 `onPaint` 重绘。

```qml
import QtQuick

Rectangle {
    width: 500
    height: 300
    color: "#f0f0f0"

    Canvas {
        id: canvas
        anchors.fill: parent
        
        property real rotationAngle: 0
        property real scaleFactor: 1.0
        
        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            
            ctx.save()
            ctx.translate(width / 2, height / 2)
            ctx.rotate(rotationAngle * Math.PI / 180)
            ctx.scale(scaleFactor, scaleFactor)
            
            ctx.fillStyle = "#2196F3"
            ctx.fillRect(-50, -50, 100, 100)
            
            ctx.restore()
        }
        
        // 动画 1: 旋转
        SequentialAnimation on rotationAngle {
            loops: Animation.Infinite
            NumberAnimation { from: 0; to: 360; duration: 4000 }
        }
        
        // 动画 2: 缩放
        SequentialAnimation on scaleFactor {
            loops: Animation.Infinite
            NumberAnimation { from: 1.0; to: 1.5; duration: 2000; easing.type: Easing.InOutQuad }
            NumberAnimation { from: 1.5; to: 1.0; duration: 2000; easing.type: Easing.InOutQuad }
        }
        
        // 监听属性变化并请求重绘
        onRotationAngleChanged: requestPaint()
        onScaleFactorChanged: requestPaint()
    }
}
```

-----

## 第十四章：实战项目案例

​	让我们构建一个简单的 "音乐播放器" 界面，这个案例将综合运用前面章节学到的知识：

  * **布局** (Row, Column, Layouts)
  * **基本元素** (Rectangle, Text, Image)
  * **模型视图** (ListModel, ListView)
  * **自定义组件** (创建 `IconButton`)
  * **状态管理** (播放/暂停状态)
  * **JavaScript** (模拟播放逻辑)
  * **Qt Quick Controls** (Slider, Button)

### 14.1 项目结构

​	我们将创建以下文件：

  * `main.qml`: 应用程序主窗口和布局。
  * `IconButton.qml`: 可重用的图标按钮组件。

(在这个例子中，我们将使用 Font Awesome 或类似的图标字体字符，而不是图像文件，以简化示例。你也可以使用 `Image` 替换 `Text` 图标。)

### 14.2 自定义组件：IconButton.qml

​	这个组件是一个简单的、可点击的图标按钮。

```qml
// IconButton.qml
import QtQuick

Rectangle {
    id: root
    
    // 属性
    property string icon: "▶" // 默认图标
    property int iconSize: 20
    property color iconColor: "#333"
    property color buttonColor: "transparent"
    property color hoverColor: "#e0e0e0"
    property color pressedColor: "#bdbdbd"
    
    // 信号
    signal clicked()
    
    width: 50
    height: 50
    radius: 25
    color: mouseArea.pressed ? pressedColor : 
           mouseArea.containsMouse ? hoverColor : buttonColor

    Behavior on color { ColorAnimation { duration: 150 } }

    Text {
        anchors.centerIn: parent
        text: root.icon
        font.pixelSize: root.iconSize
        color: root.iconColor
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
```

### 14.3 主界面：main.qml

```qml
// main.qml
import QtQuick
import QtQuick.Controls // 使用 Slider
import QtQuick.Layouts

ApplicationWindow {
    width: 400
    height: 700
    visible: true
    title: "QML 音乐播放器"

    // --- 数据模型 ---
    ListModel {
        id: songModel
        ListElement {
            title: "QML 之歌"
            artist: "开发者"
            albumArt: "https://via.placeholder.com/300/2196F3/FFFFFF?text=QML"
            duration: 240 // 4:00
        }
        ListElement {
            title: "C++ 协奏曲"
            artist: "编译器"
            albumArt: "https://via.placeholder.com/300/4CAF50/FFFFFF?text=C++"
            duration: 185 // 3:05
        }
        ListElement {
            title: "信号与槽"
            artist: "Qt Core"
            albumArt: "https://via.placeholder.com/300/FF9800/FFFFFF?text=Qt"
            duration: 300 // 5:00
        }
    }

    // --- 状态属性 ---
    property bool isPlaying: false
    property int currentIndex: 0
    property real currentPosition: 0 // 当前播放进度 (秒)

    property var currentSong: songModel.get(currentIndex)

    // 模拟播放的计时器
    Timer {
        id: playerTimer
        interval: 1000 // 每秒触发一次
        running: isPlaying
        repeat: true
        onTriggered: {
            currentPosition++;
            if (currentPosition >= currentSong.duration) {
                playNext()
            }
        }
    }

    // --- JavaScript 逻辑 ---
    function playSong(index) {
        currentIndex = index
        currentSong = songModel.get(index)
        currentPosition = 0
        isPlaying = true
        playerTimer.restart()
    }

    function togglePlayPause() {
        isPlaying = !isPlaying
        if (isPlaying) {
            playerTimer.start()
        } else {
            playerTimer.stop()
        }
    }

    function playNext() {
        var nextIndex = (currentIndex + 1) % songModel.count
        playSong(nextIndex)
    }

    function playPrevious() {
        var prevIndex = (currentIndex - 1 + songModel.count) % songModel.count
        playSong(prevIndex)
    }

    function formatTime(seconds) {
        var min = Math.floor(seconds / 60)
        var sec = Math.round(seconds % 60)
        return min + ":" + (sec < 10 ? "0" + sec : sec)
    }

    // --- UI 布局 ---
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // 1. 专辑封面
        Image {
            id: albumArt
            Layout.fillWidth: true
            Layout.preferredHeight: 400
            source: currentSong.albumArt
            fillMode: Image.PreserveAspectCrop
        }

        // 2. 歌曲信息
        ColumnLayout {
            Layout.fillWidth: true
            Layout.margins: 20
            spacing: 5

            Text {
                text: currentSong.title
                font.pixelSize: 24
                font.bold: true
                color: "#333"
            }
            Text {
                text: currentSong.artist
                font.pixelSize: 16
                color: "#666"
            }
        }

        // 3. 进度条
        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 20
            Layout.rightMargin: 20

            Text {
                text: formatTime(currentPosition)
                font.pixelSize: 12
            }
            Slider {
                id: progressSlider
                Layout.fillWidth: true
                from: 0
                to: currentSong.duration
                value: currentPosition

                // 允许用户拖动
                onMoved: {
                    currentPosition = value
                }
            }
            Text {
                text: formatTime(currentSong.duration)
                font.pixelSize: 12
            }
        }

        // 4. 控制按钮
        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignCenter
            spacing: 20

            IconButton {
                icon: "⏮" // 上一首
                iconSize: 24
                onClicked: playPrevious()
            }
            IconButton {
                icon: isPlaying ? "⏸" : "▶" // 播放/暂停
                iconSize: 32
                width: 70
                height: 70
                radius: 35
                buttonColor: "#f0f0f0"
                onClicked: togglePlayPause()
            }
            IconButton {
                icon: "⏭" // 下一首
                iconSize: 24
                onClicked: playNext()
            }
        }
        
        // 5. 播放列表
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true // 填充剩余空间
            clip: true
            model: songModel
            
            delegate: Rectangle {
                width: parent.width
                height: 60
                color: index === currentIndex ? "#e3f2fd" : "white"
                
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    
                    ColumnLayout {
                        Text {
                            text: model.title
                            font.bold: true
                        }
                        Text {
                            text: model.artist
                            font.pixelSize: 12
                            color: "#555"
                        }
                    }
                    
                    Item { Layout.fillWidth: true } // 弹簧
                    
                    Text {
                        text: formatTime(model.duration)
                        font.pixelSize: 12
                        color: "#666"
                    }
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        playSong(index)
                    }
                }
            }
        }
    }
}
```

### 14.4 总结与扩展

​	这个案例展示了一个完整 QML 应用的骨架。

  * **视图 (View):** `main.qml` 和 `IconButton.qml` 负责所有可见元素。
  * **模型 (Model):** `ListModel` 存储了歌曲数据。
  * **控制器 (Controller):** `main.qml` 中的 JavaScript 函数（`playSong`, `togglePlayPause` 等）和 `Timer` 充当了控制器逻辑。

**如何扩展？**

​	在真实项目中，`Timer` 和 `ListModel` 中的硬编码数据会被 C++ 替代：

1.  **C++ 音乐引擎：** 创建一个 `MusicPlayer` C++ 类，继承 `QObject`。
2.  **注册到 QML：** 使用 `qmlRegisterType` 或 `setContextProperty` 将其暴露给 QML。
3.  **C++ 属性：** `MusicPlayer` 类将拥有 `Q_PROPERTY`，如 `currentSong`、`isPlaying`、`position`（带 `NOTIFY` 信号）。
4.  **C++ 方法：** `MusicPlayer` 类将拥有 `Q_INVOKABLE` 方法，如 `play()`, `pause()`, `next()`, `seek(int pos)`。
5.  **C++ 信号：** `MusicPlayer` 类会发射信号，如 `songChanged()`, `positionChanged(int pos)`。
6.  **QML 绑定：** QML 中的 `Slider`、`Text` 和按钮将直接绑定到 C++ `MusicPlayer` 对象的属性和方法上，完全移除 QML 中的 `Timer` 和模拟逻辑。

​	这实现了 QML (UI) 和 C++ (后端逻辑) 的完美分离。



​	**以下是高级用法章节**：

-----

## 第十五章：Qt Quick 场景图 (Scene Graph) 机制

​	前面章节我们学习的所有 QML 可视化元素（`Rectangle`、`Text`、`Image` 等）之所以能被高效地渲染到屏幕上，都归功于 Qt Quick 的核心——**场景图 (Scene Graph)**。理解场景图是进行 Qt Quick 性能优化和开发高阶自定义组件的必备知识。

### 15.1 什么是场景图？

​	Qt Quick 场景图是一个**图形基元 (graphical primitive)** 的树状结构，它由 Qt Quick 场景图渲染器 (renderer) 负责处理和绘制。

这听起来很抽象，让我们做一个对比：

  * **QML Item 树 (我们熟悉的)**：这是我们在 QML 文件中定义的 `Item`、`Rectangle` 等元素的逻辑树。它关心的是 **"是什么"**（这是一个按钮、这是一个列表）、**布局**（`anchors`）和 **行为**（`onClicked`）。
  * **Scene Graph 树 (QML 的内部)**：这是 QML Item 树的**图形化表示**。它只关心 **"画什么"**（"在 (10,10) 处画一个 100x100 的蓝色矩形"、"在 (50,50) 处画一段文本")。它由 `QSGNode` 对象组成。

​	简单来说，QML 引擎会遍历你的 QML Item 树，并将其**翻译**成一个更低级、更接近 GPU 的场景图 (QSGNode) 树。然后，渲染器会遍历这个场景图树，将其转换为 OpenGL/Vulkan/Metal/Direct3D 命令来在屏幕上绘图。

### 15.2 为什么需要场景图？(与 QPainter 对比)

​	在 Qt Quick 出现之前，Qt 的主流 2D 绘图是 `QPainter` (例如 `QGraphicsView`)。`QPainter` 是一个**命令式 (immediate-mode)** API。

  * **`QPainter` 的工作方式**：
    1.  `paintEvent()` 被调用。
    2.  你告诉 `QPainter`："画个矩形"、"画个圆"、"写个字"。
    3.  `QPainter` 立即在 CPU 上计算这些指令，并将它们发送给 GPU。
    4.  下一帧，`paintEvent()` 再次被调用，你必须**重新**告诉 `QPainter` 画所有东西，即使只有一点点东西改变了。

​	这种方式在 UI 复杂时会导致大量的 CPU 开销和 GPU 状态切换。

  * **场景图的工作方式 (retained-mode)**：
    1.  QML 引擎构建一个场景图 (`QSGNode` 树)，这个树被**保留**在内存中。
    2.  渲染器拿到这个树，在 GPU 上高效地绘制它（例如，将所有同类型的矩形一次性绘制，称为**批处理 Batching**）。
    3.  当你的 QML `Rectangle` 的 `color` 改变时，QML 引擎**不会**重构整个树，它只会找到那个 `Rectangle` 对应的 `QSGNode`，并更新它的颜色属性。
    4.  渲染器在下一帧发现树的大部分都**没有变化**，它只需要处理那个被更新的节点，极大地提高了效率。

**核心优势：**

  * **GPU 友好**：场景图的结构与 GPU 的工作方式（顶点、材质、变换）高度匹配。
  * **状态保持 (Retained-Mode)**：渲染器"记住"了要画什么，QML 只需要在数据变化时通知它，而不是每帧都重发所有绘图指令。
  * **自动优化**：渲染器会自动进行批处理 (Batching) 和剔除 (Culling)，将多个绘图操作合并，或者跳过绘制屏幕外的内容。
  * **并发**：Qt 6 中，场景图的渲染可以（默认）在一个**单独的渲染线程 (Render Thread)** 上运行，与处理用户输入和 JavaScript 的主线程 (GUI Thread) 分离，保证了即使主线程繁忙，UI 也能保持流畅。

### 15.3 场景图渲染循环 (The Render Loop) 



```
+-------------------------------------------------------------------+
|                     ( Main Thread / GUI Thread )             		|
|                                                                   |
|   ┌────────────────────────────────────────────────────────────┐  |
|   │                   [开始1帧 (FrameN)]                        │  |
|   │                                                   		 │  |
|   │  1. 事件处理(Input，Timers)                                  │  |
|   │  2. 动画更新(Animations)                                     │  |
|   │  3. 属性绑定 / 布局                                           │  |
|   │     (QML Items 被标记为 "dirty")                             │  |
|   └────────────────────────────────┬───────────────────────────┘  |
|                                    │                              |
|                                    ↓                              |
|   ┌────────────────────────────────────────────────────────────┐  |
|   │                                [同步 (Sync Phase)]          │  |
|   │                                                            │  |
|   │  调用QQuickItem::updatePaintNode()来更新 "dirty" 节点         │  |
|   │  (Main 线程在此处更新 QSGNode 树)                             │  |
|   └────────────────────────────────┬───────────────────────────┘  |
|                                    │                       		|
|                                    │ (QSGNode 树 (Frame N)准备就绪) |
|                                    │                              |
+------------------------------------+-------------------------------+
|                                    │ (锁定&提交)               	   |
+-----------------------+------------+--------+----------------------+
|                       |            		  |            	 		 |
| (Main Thread)         ↓           		  ↓   (RenderThread)     |
|                       |            		  |                    	 |
| ┌─────────────────────┴─────────────────┐   | ┌──────────────────┐ |
| │ [主线程开始处理下一帧(Frame N+1)的事件...] │   | │[渲染(RenderPhase)]│ |
| │ (返回步骤 1)                           .│   | │ 1. 渲染器接管树 (N)│ |
| └───────────────────────────────────────┘   | │ 2. 优化 (批处理)   │ |
|                                             | │ 3. 生成 GPU命令    │ |
|                                             | └─────────┬───────-┘ |
|                                             |           │          |
|                                             |           ↓          |
|                                             |     [ GPU 绘制 (N) ]  |
|                                             |           │          |
|                                             |     (等待 VSync)      |
+---------------------------------------------+-----------------------+
```

**关键阶段解释：**

1. **Main 线程 (GUI 线程)**：负责处理所有逻辑。它在一个循环中处理**第 N 帧**：
   - 响应用户输入、触发 Timer、更新动画。
   - 这些操作导致 QML Item 属性变化，Item 被标记为 "dirty"。
2. **同步 (Sync Phase) (Main 线程)**：
   - 这是 `QQuickWindow::beforeSynchronizing()` 信号发出的地方。
   - Main 线程遍历所有 "dirty" 的 Item，并调用它们的 `updatePaintNode()`。
   - **这是 Main 线程唯一可以修改场景图 (QSGNode) 的时机。**
3. **提交 (Commit) (Handoff)**：
   - Main 线程完成对 QSGNode 树的更新。
   - 它短暂地**锁定**，将更新后的状态（针对第 N 帧）提交给 Render 线程。
4. **并发执行**：
   - **Main 线程**：提交完成后**立即解锁**，开始处理**第 N+1 帧**的事件和动画，完全不等待 GPU。
   - **Render 线程**：(此时是独立工作的) 接管**第 N 帧**的 QSGNode 树，执行**渲染 (Render Phase)**——进行优化、批处理，并将绘图指令发送给 GPU。

​	这种并发模型确保了即使 Main 线程（例如，正在执行复杂的 JavaScript 或 C++ 逻辑）发生卡顿，Render 线程也能继续使用**上一帧**的数据进行渲染，从而使动画和界面保持流畅。

### 15.4 关键 C++ 类

​	如果你想创建自己的高性能 QML 组件，你需要熟悉这些 C++ 类：

  * **`QQuickItem`**: 所有 QML 可视化元素的 C++ 基类。我们通过**继承**它来创建自定义组件。
  * **`QSGNode`**: 场景图树中所有节点的基类。它代表一个变换（平移、旋转、缩放）或一个状态（透明度、裁剪）。
  * **`QSGGeometryNode`**: 一个 `QSGNode` 子类，代表一个可绘制的几何体。它**持有** `QSGGeometry` 和 `QSGMaterial`。
  * **`QSGGeometry`**: 定义几何体，即**顶点数据**（位置、颜色、纹理坐标）。
  * **`QSGMaterial`**: 定义**着色器 (Shader)** 和 **材质**。它告诉 GPU 如何绘制 `QSGGeometry`。
      * **`QSGFlatColorMaterial`**: 用于绘制纯色。
      * **`QSGTextureMaterial`**: 用于绘制纹理 (图片)。
  * **`QSGTexture`**: 代表一个 GPU 纹理，通常从 `QImage` 创建。

### 15.5 自定义 Item 与场景图 (实战)

​	让我们创建一个 `FastRect` 组件，它使用场景图直接绘制一个矩形。这比 QML `Rectangle` 更快，因为它绕过了 `Rectangle` 的许多高级功能（如 `radius`, `border`, `gradient`）。

#### 15.5.1 C++ 头文件 (fastrectitem.h)

​	我们继承 `QQuickItem` 并添加一个 `color` 属性。

```cpp
// fastrectitem.h
#ifndef FASTRECTITEM_H
#define FASTRECTITEM_H

#include <QQuickItem>
#include <QColor>

// 必须包含场景图相关的头文件
#include <QSGNode>
#include <QSGGeometryNode>
#include <QSGFlatColorMaterial>

class FastRectItem : public QQuickItem
{
    Q_OBJECT
    // 1. 声明 QML 属性，并设置 NOTIFY 信号
    Q_PROPERTY(QColor color READ color WRITE setColor NOTIFY colorChanged)

public:
    FastRectItem(QQuickItem *parent = nullptr);
    QColor color() const { return m_color; }
    void setColor(const QColor &color);

signals:
    void colorChanged();

protected:
    // 2. 关键！重写 updatePaintNode()
    QSGNode *updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *data) override;

private:
    QColor m_color;
};

#endif // FASTRECTITEM_H
```

#### 15.5.2 C++ 实现文件 (fastrectitem.cpp)

​	这是最核心的部分。

```cpp
// fastrectitem.cpp
#include "fastrectitem.h"
#include <QSGGeometry>

FastRectItem::FastRectItem(QQuickItem *parent)
    : QQuickItem(parent), m_color(Qt::white)
{
    // 必须设置这个 Flag，QML 引擎才会为我们调用 updatePaintNode()
    setFlag(ItemHasContents, true);
}

void FastRectItem::setColor(const QColor &color)
{
    if (m_color == color)
        return;

    m_color = color;
    emit colorChanged();
    
    // 当属性变化时，标记 Item "dirty"
    // 这将触发下一帧调用 updatePaintNode()
    update();
}

// 重点：updatePaintNode() 的实现
QSGNode *FastRectItem::updatePaintNode(QSGNode *oldNode, UpdatePaintNodeData *)
{
    // ----------------------------------------------------
    // 阶段 1: 创建/复用节点
    // ----------------------------------------------------
    QSGGeometryNode *node = nullptr;
    QSGGeometry *geometry = nullptr;

    // oldNode 是引擎传入的上一帧的节点
    // 如果是第一次绘制 (oldNode == nullptr)，我们需要创建所有东西
    if (!oldNode) {
        // 1. 创建 QSGGeometryNode
        node = new QSGGeometryNode();
        
        // 2. 创建 QSGGeometry (定义顶点)
        geometry = new QSGGeometry(QSGGeometry::defaultAttributes_Point2D(), 4); // 4 个顶点
        geometry->setDrawingMode(QSGGeometry::DrawTriangleStrip); // 使用三角带绘制矩形
        node->setGeometry(geometry);
        node->setFlag(QSGNode::OwnsGeometry, true); // 节点负责释放 geometry 内存

        // 3. 创建 QSGMaterial (材质)
        QSGFlatColorMaterial *material = new QSGFlatColorMaterial();
        material->setColor(m_color);
        node->setMaterial(material);
        node->setFlag(QSGNode::OwnsMaterial, true); // 节点负责释放 material 内存
    } else {
        // 如果 oldNode 存在，我们就复用它，这是高性能的关键！
        node = static_cast<QSGGeometryNode *>(oldNode);
        geometry = node->geometry();
        
        // 我们只需要更新材质的颜色
        static_cast<QSGFlatColorMaterial *>(node->material())->setColor(m_color);
    }

    // ----------------------------------------------------
    // 阶段 2: 更新几何体 (顶点)
    // ----------------------------------------------------
    // 获取 QML Item 的尺寸 (width() 和 height() 来自 QQuickItem)
    const QRectF b = boundingRect();
    QSGGeometry::Point2D *vertices = geometry->vertexDataAsPoint2D();
    
    // 设置4个顶点的位置
    vertices[0].set(b.left(), b.top());
    vertices[1].set(b.left(), b.bottom());
    vertices[2].set(b.right(), b.top());
    vertices[3].set(b.right(), b.bottom());

    // 标记几何体数据 "dirty"，以便渲染器知道要重新上传到 GPU
    node->markDirty(QSGNode::DirtyGeometry);
    // 标记材质数据 "dirty"
    node->markDirty(QSGNode::DirtyMaterial);

    // 返回我们创建/更新的节点
    return node;
}
```

#### 15.5.3 注册到 QML (main.cpp)

​	在 `main.cpp` 中，我们需要注册这个 C++ 类型，以便 QML 可以使用它。

```cpp
// main.cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>

// 包含我们的头文件
#include "fastrectitem.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 注册类型
    // 参数: 模块名, 主版本, 次版本, QML中的类型名
    qmlRegisterType<FastRectItem>("com.tutorial.graphics", 1, 0, "FastRect");

    QQmlApplicationEngine engine;
    // ... (加载 main.qml)
    
    return app.exec();
}
```

#### 15.5.4 在 QML 中使用

​	现在，我们可以在 QML 中像使用 `Rectangle` 一样使用 `FastRect`。

```qml
// main.qml
import QtQuick
// 导入我们 C++ 注册的模块
import com.tutorial.graphics 1.0

Window {
    width: 600
    height: 500
    visible: true
    color: "#333"

    // 使用我们的自定义组件
    FastRect {
        id: rect
        width: 200
        height: 150
        color: "#2196F3" // 设置 C++ 属性
        anchors.centerIn: parent

        // 我们可以像普通 Item 一样使用它
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // 点击时改变 C++ 属性
                // 这将触发 C++ 中的 update() -> updatePaintNode()
                rect.color = Qt.rgba(Math.random(), Math.random(), Math.random(), 1)
            }
        }
    }
}
```

### 15.6 总结

  * 场景图是 Qt Quick 的高性能渲染后端。
  * 它将 QML Item 树翻译成 `QSGNode` 树进行 GPU 渲染。
  * 渲染循环通过**同步 (Sync)** 和**渲染 (Render)** 两个阶段（通常在不同线程上）来工作。
  * 通过继承 `QQuickItem` 并重写 `updatePaintNode()`，我们可以创建完全自定义的、直接与场景图交互的高性能组件。
  * 在 `updatePaintNode()` 中，**复用 (`oldNode`)** 而不是**重建**节点是保证高性能的核心原则。



## 第十六章：性能优化与最佳实践

### 16.1 性能分析工具

​	在优化之前，我们需要先了解如何定位性能瓶颈。

#### 16.1.1 QML Profiler

​	Qt Creator 内置了强大的 QML Profiler，可以帮助我们分析：

- **渲染性能**：帧率、渲染时间
- **内存使用**：对象创建和销毁
- **JavaScript 执行时间**
- **信号槽调用次数**

**启用 QML Profiler：**

1. 在 Qt Creator 中，点击菜单 `Analyze` → `QML Profiler`
2. 运行应用程序，Profiler 会自动记录数据
3. 停止后，分析时间线上的性能热点

**在代码中启用性能日志：**

```qml
import QtQuick

Window {
    width: 800
    height: 600
    visible: true
    
    // 启用性能监控输出
    Component.onCompleted: {
        // 环境变量方式（需要在启动前设置）
        // export QSG_RENDER_TIMING=1
        // export QT_LOGGING_RULES="qt.scenegraph.time.renderloop=true"
        
        console.log("应用启动完成")
    }
    
    // 监控帧率
    Item {
        id: fpsMonitor
        
        property int frameCount: 0
        property real fps: 0
        
        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                fpsMonitor.fps = fpsMonitor.frameCount
                fpsMonitor.frameCount = 0
            }
        }
        
        onFrameCountChanged: frameCount++
    }
    
    Text {
        text: "FPS: " + fpsMonitor.fps
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 10
        font.pixelSize: 16
        color: fpsMonitor.fps < 60 ? "red" : "green"
    }
}
```

#### 16.1.2 场景图可视化

​	Qt 提供了环境变量来可视化场景图的渲染过程：

```bash
# 显示场景图更新统计
export QSG_VISUALIZE=overdraw

# 其他可视化选项：
# QSG_VISUALIZE=batches    # 显示批处理
# QSG_VISUALIZE=clip       # 显示裁剪区域
# QSG_VISUALIZE=changes    # 显示变化的节点
```

### 16.2 属性绑定优化

​	属性绑定虽然方便，但过度使用或不当使用会导致性能问题。

#### 16.2.1 避免复杂绑定表达式

**不好的做法：**

```qml
Rectangle {
    width: parent.width * 0.8
    height: Math.max(
        parent.height * 0.5,
        someComplexCalculation(parent.width, parent.height) + otherItem.value
    )
    
    function someComplexCalculation(w, h) {
        // 复杂计算...
        return Math.sqrt(w * w + h * h) * Math.PI / 180
    }
}
```

**改进方案：**

```qml
Rectangle {
    id: root
    
    // 使用中间属性缓存计算结果
    property real cachedWidth: parent.width * 0.8
    property real cachedHeight: Math.max(
        parent.height * 0.5,
        calculatedValue
    )
    
    property real calculatedValue: {
        // 只在依赖项改变时重新计算
        let w = parent.width
        let h = parent.height
        return Math.sqrt(w * w + h * h) * Math.PI / 180 + otherItem.value
    }
    
    width: cachedWidth
    height: cachedHeight
}
```

#### 16.2.2 使用 Binding 对象控制绑定

​	当绑定不总是需要时，使用 `Binding` 对象可以按需启用：

```qml
import QtQuick

Rectangle {
    width: 400
    height: 300
    
    Rectangle {
        id: box
        width: 100
        height: 100
        color: "blue"
        x: 0
        
        // 只在动画播放时才绑定到动画值
        Binding {
            target: box
            property: "x"
            value: animationValue
            when: animation.running
        }
        
        property real animationValue: 0
        
        NumberAnimation on animationValue {
            id: animation
            from: 0
            to: 300
            duration: 2000
            running: false
        }
    }
    
    MouseArea {
        anchors.fill: parent
        onClicked: animation.running = !animation.running
    }
}
```

#### 16.2.3 避免绑定循环

**错误示例（导致绑定循环）：**

```qml
Rectangle {
    id: rect1
    width: rect2.height  // 依赖 rect2
}

Rectangle {
    id: rect2
    height: rect1.width  // 依赖 rect1 - 形成循环！
}
```

**正确做法：**

```qml
Rectangle {
    id: container
    
    property real sharedValue: 100
    
    Rectangle {
        id: rect1
        width: sharedValue
    }
    
    Rectangle {
        id: rect2
        height: sharedValue
    }
}
```

### 16.3 ListView 和模型优化

​	ListView 是最常用但也最容易出现性能问题的组件。

#### 16.3.1 使用 cacheBuffer 预加载

```qml
import QtQuick

ListView {
    width: 400
    height: 600
    
    // 关键优化：预加载屏幕外的代理
    cacheBuffer: 200  // 在可见区域外缓存 200 像素的代理
    
    model: 10000  // 大量数据
    
    delegate: Rectangle {
        width: ListView.view.width
        height: 50
        color: index % 2 === 0 ? "#f0f0f0" : "white"
        
        Text {
            text: "Item " + index
            anchors.centerIn: parent
        }
    }
}
```

#### 16.3.2 使用 Loader 按需加载复杂内容

​	当代理包含复杂内容时，使用 `Loader` 延迟加载：

```qml
import QtQuick

ListView {
    width: 400
    height: 600
    model: contactModel
    
    delegate: Item {
        width: ListView.view.width
        height: 80
        
        // 始终显示的简单内容
        Rectangle {
            anchors.fill: parent
            color: "#f0f0f0"
            
            Row {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.margins: 10
                spacing: 10
                
                Image {
                    source: model.avatar
                    width: 50
                    height: 50
                }
                
                Text {
                    text: model.name
                    font.pixelSize: 16
                }
            }
        }
        
        // 复杂的详情内容使用 Loader
        Loader {
            id: detailLoader
            anchors.fill: parent
            active: false  // 默认不加载
            
            sourceComponent: Component {
                Rectangle {
                    color: "#e0e0e0"
                    
                    Column {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5
                        
                        Text { text: "邮箱: " + model.email }
                        Text { text: "电话: " + model.phone }
                        Text { text: "地址: " + model.address }
                        
                        // 更多复杂内容...
                    }
                }
            }
        }
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // 点击时才加载详情
                detailLoader.active = !detailLoader.active
            }
        }
    }
}
```

#### 16.3.3 使用 DelegateModel 进行高级过滤和排序

```qml
import QtQuick
import QtQml.Models

Rectangle {
    width: 500
    height: 600
    
    // 原始数据模型
    ListModel {
        id: sourceModel
        ListElement { name: "Alice"; age: 25; role: "Engineer" }
        ListElement { name: "Bob"; age: 30; role: "Designer" }
        ListElement { name: "Charlie"; age: 22; role: "Engineer" }
        ListElement { name: "Diana"; age: 28; role: "Manager" }
    }
    
    // DelegateModel 提供过滤和排序
    DelegateModel {
        id: delegateModel
        model: sourceModel
        
        // 分组
        groups: [
            DelegateModelGroup {
                name: "engineers"
                includeByDefault: false
            }
        ]
        
        // 过滤逻辑
        filterOnGroup: showEngineersOnly ? "engineers" : "items"
        
        Component.onCompleted: {
            // 初始化分组
            for (var i = 0; i < sourceModel.count; i++) {
                var item = sourceModel.get(i)
                if (item.role === "Engineer") {
                    items.get(i).inEngineers = true
                }
            }
        }
        
        delegate: Rectangle {
            width: ListView.view.width
            height: 60
            color: index % 2 === 0 ? "#f0f0f0" : "white"
            
            Row {
                anchors.centerIn: parent
                spacing: 20
                
                Text { text: model.name; font.pixelSize: 16 }
                Text { text: "Age: " + model.age }
                Text { text: model.role; color: "#666" }
            }
        }
    }
    
    Column {
        anchors.fill: parent
        spacing: 10
        
        property bool showEngineersOnly: false
        
        Row {
            padding: 10
            spacing: 10
            
            Text {
                text: "过滤选项:"
                anchors.verticalCenter: parent.verticalCenter
            }
            
            Rectangle {
                width: 100
                height: 35
                color: "#2196F3"
                radius: 5
                
                Text {
                    text: parent.parent.parent.showEngineersOnly ? "显示全部" : "仅工程师"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        parent.parent.parent.showEngineersOnly = 
                            !parent.parent.parent.showEngineersOnly
                    }
                }
            }
        }
        
        ListView {
            width: parent.width
            height: parent.height - 55
            model: delegateModel
            clip: true
        }
    }
}
```

### 16.4 图像和纹理优化

#### 16.4.1 选择合适的图像格式和大小

```qml
import QtQuick

Item {
    width: 800
    height: 600
    
    Column {
        spacing: 20
        padding: 20
        
        // 1. 使用合适的图像大小
        Text {
            text: "不好的做法：加载大图再缩小"
            font.bold: true
        }
        
        Image {
            // 不要这样做！加载 4K 图像然后显示为 100x100
            source: "huge_4k_image.jpg"  // 3840x2160
            width: 100
            height: 100
            fillMode: Image.PreserveAspectFit
        }
        
        Text {
            text: "好的做法：预先缩放图像或使用 sourceSize"
            font.bold: true
        }
        
        Image {
            source: "huge_4k_image.jpg"
            // sourceSize 会让 Qt 在加载时缩放图像，节省内存
            sourceSize.width: 100
            sourceSize.height: 100
            width: 100
            height: 100
            fillMode: Image.PreserveAspectFit
        }
        
        // 2. 对于重复使用的图像，考虑使用 asynchronous
        Text {
            text: "异步加载避免阻塞 UI"
            font.bold: true
        }
        
        Image {
            source: "large_photo.jpg"
            asynchronous: true  // 在后台线程加载
            width: 200
            height: 150
            
            // 显示加载状态
            Rectangle {
                anchors.fill: parent
                color: "#f0f0f0"
                visible: parent.status === Image.Loading
                
                Text {
                    text: "加载中..."
                    anchors.centerIn: parent
                }
            }
        }
    }
}
```

#### 16.4.2 纹理图集（Texture Atlas）

​	Qt 会自动将小图像合并到纹理图集中以提高性能，但你需要注意：

```qml
import QtQuick

// 小图标应该让 Qt 自动打包到图集中
Item {
    // 好的做法：小图标（< 1024x1024）
    Image {
        source: "small_icon_32x32.png"
        // Qt 会自动将其放入纹理图集
    }
    
    // 大图像会独占纹理，避免使用图集
    Image {
        source: "large_background_4k.jpg"
        // 不会被放入图集（太大）
    }
    
    // 如果需要禁用图集（例如，需要平铺的图像）
    Image {
        source: "pattern_tile.png"
        sourceSize: Qt.size(64, 64)
        fillMode: Image.Tile
        // 平铺图像不应使用图集
    }
}
```

### 16.5 减少对象创建和销毁

#### 16.5.1 对象池模式

​	频繁创建和销毁对象会导致性能问题，使用对象池可以复用对象：

```qml
import QtQuick

Item {
    id: root
    width: 800
    height: 600
    
    // 对象池
    QtObject {
        id: particlePool
        
        property var pool: []
        property int poolSize: 100
        property Component particleComponent: Component {
            Rectangle {
                width: 10
                height: 10
                color: "red"
                radius: 5
                visible: false
                
                property real vx: 0
                property real vy: 0
                
                function reset(px, py, velocityX, velocityY) {
                    x = px
                    y = py
                    vx = velocityX
                    vy = velocityY
                    visible = true
                }
                
                function recycle() {
                    visible = false
                    particlePool.returnToPool(this)
                }
            }
        }
        
        Component.onCompleted: {
            // 预创建对象池
            for (var i = 0; i < poolSize; i++) {
                var obj = particleComponent.createObject(root)
                pool.push(obj)
            }
        }
        
        function acquire(x, y, vx, vy) {
            if (pool.length > 0) {
                var particle = pool.pop()
                particle.reset(x, y, vx, vy)
                return particle
            }
            // 池已空，创建新对象
            return particleComponent.createObject(root)
        }
        
        function returnToPool(particle) {
            if (pool.length < poolSize) {
                pool.push(particle)
            } else {
                particle.destroy()  // 超出池大小，销毁
            }
        }
    }
    
    // 粒子系统示例
    Timer {
        interval: 100
        running: true
        repeat: true
        onTriggered: {
            // 从池中获取粒子而不是创建新的
            var particle = particlePool.acquire(
                Math.random() * root.width,
                root.height,
                (Math.random() - 0.5) * 100,
                -Math.random() * 200
            )
            
            // 2秒后回收
            Qt.callLater(function() {
                particle.recycle()
            }, 2000)
        }
    }
}
```

### 16.6 Shader 着色器效果优化

#### 16.6.1 使用 ShaderEffect 而不是多层叠加

**不好的做法（性能差）：**

```qml
Rectangle {
    width: 200
    height: 200
    
    // 多个半透明层叠加会导致过度绘制
    Rectangle {
        anchors.fill: parent
        color: "#80FF0000"
    }
    
    Rectangle {
        anchors.fill: parent
        color: "#8000FF00"
    }
    
    Rectangle {
        anchors.fill: parent
        color: "#800000FF"
    }
}
```

**好的做法（使用着色器）：**

```qml
import QtQuick

ShaderEffect {
    width: 200
    height: 200
    
    // 顶点着色器（默认）
    vertexShader: "
        uniform highp mat4 qt_Matrix;
        attribute highp vec4 qt_Vertex;
        attribute highp vec2 qt_MultiTexCoord0;
        varying highp vec2 coord;
        
        void main() {
            coord = qt_MultiTexCoord0;
            gl_Position = qt_Matrix * qt_Vertex;
        }
    "
    
    // 片段着色器（自定义混合）
    fragmentShader: "
        varying highp vec2 coord;
        uniform lowp float qt_Opacity;
        
        void main() {
            // 在一个着色器中完成所有混合
            lowp vec3 color = vec3(0.0);
            color += vec3(1.0, 0.0, 0.0) * 0.5;
            color += vec3(0.0, 1.0, 0.0) * 0.5;
            color += vec3(0.0, 0.0, 1.0) * 0.5;
            
            gl_FragColor = vec4(color, 1.0) * qt_Opacity;
        }
    "
}
```

### 16.7 CPU 与 GPU 平衡

#### 16.7.1 避免频繁的 CPU-GPU 数据传输

```qml
import QtQuick

Item {
    // 不好的做法：每帧更新纹理
    Canvas {
        id: badCanvas
        width: 400
        height: 400
        
        Timer {
            interval: 16  // 60 FPS
            running: true
            repeat: true
            onTriggered: {
                // 每帧重绘整个 Canvas - CPU 密集！
                badCanvas.requestPaint()
            }
        }
        
        onPaint: {
            var ctx = getContext("2d")
            // 大量 CPU 绘图操作...
            for (var i = 0; i < 1000; i++) {
                ctx.fillRect(Math.random() * width, Math.random() * height, 5, 5)
            }
        }
    }
    
    // 好的做法：使用 GPU 驱动的粒子系统或场景图
    Repeater {
        model: 1000
        
        Rectangle {
            width: 5
            height: 5
            color: "white"
            
            // 使用 GPU 动画
            SequentialAnimation on x {
                loops: Animation.Infinite
                NumberAnimation {
                    from: 0
                    to: 400
                    duration: Math.random() * 2000 + 1000
                }
            }
            
            SequentialAnimation on y {
                loops: Animation.Infinite
                NumberAnimation {
                    from: 0
                    to: 400
                    duration: Math.random() * 2000 + 1000
                }
            }
        }
    }
}
```

### 16.8 性能优化清单

​	以下是一个实用的性能优化清单：

```qml
import QtQuick

// 性能优化最佳实践总结
Item {
    // ✅ 1. 绑定优化
    property bool useOptimizedBinding: true
    
    Rectangle {
        // 避免：width: parent.width * Math.random() * someFunction()
        // 推荐：使用中间属性缓存复杂计算
        property real cachedWidth: parent.width * someValue
        width: cachedWidth
    }
    
    // ✅ 2. ListView 优化
    ListView {
        cacheBuffer: 100  // 预加载
        reuseItems: true  // Qt 6 新特性：复用代理
        
        delegate: Item {
            // 使用 Loader 延迟加载复杂内容
        }
    }
    
    // ✅ 3. 图像优化
    Image {
        asynchronous: true
        sourceSize.width: 200  // 避免加载过大图像
        cache: true  // 默认开启，确保缓存
    }
    
    // ✅ 4. 避免不必要的绑定
    Binding {
        target: someItem
        property: "x"
        value: animatedValue
        when: animation.running  // 仅在需要时启用
    }
    
    // ✅ 5. 使用 Loader 按需加载
    Loader {
        active: visible  // 仅在可见时加载
        asynchronous: true
        source: "HeavyComponent.qml"
    }
    
    // ✅ 6. 批量更新属性
    function updateMultipleProperties() {
        // 不好：
        // item.x = 10
        // item.y = 20
        // item.width = 100
        // item.height = 100  // 每次都触发重绘
        
        // 好：使用 JavaScript 对象批量更新
        item.x = 10; item.y = 20; item.width = 100; item.height = 100
    }
    
    // ✅ 7. 避免透明度叠加
    Rectangle {
        // 不好：多个半透明层
        // 好：使用单个着色器或合并颜色
        color: Qt.rgba(1, 0, 0, 0.5)
    }
    
    // ✅ 8. 使用 clip 谨慎
    Item {
        clip: false  // 除非必要，否则禁用裁剪（裁剪有性能开销）
    }
}
```

------

## 第十七章：高级渲染技术

### 17.1 自定义 ShaderEffect

​	`ShaderEffect` 允许我们编写 GLSL 着色器来实现自定义视觉效果。

#### 17.1.1 基础着色器结构

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "black"
    
    // 最简单的着色器：显示纯色
    ShaderEffect {
        id: simpleShader
        width: 300
        height: 300
        anchors.centerIn: parent
        
        // 片段着色器（Fragment Shader）
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform lowp float qt_Opacity;
            
            void main() {
                // 输出红色
                gl_FragColor = vec4(1.0, 0.0, 0.0, 1.0) * qt_Opacity;
            }
        "
    }
}
```

​	**着色器关键概念：**

- **`varying`**: 从顶点着色器传递到片段着色器的插值变量
- **`uniform`**: 从 QML 传递到着色器的常量（每个绘制调用相同）
- **`qt_TexCoord0`**: 纹理坐标 (0-1 范围)
- **`qt_Opacity`**: QML Item 的不透明度
- **`gl_FragColor`**: 输出的像素颜色

#### 17.1.2 渐变和动画效果

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#333"
    
    ShaderEffect {
        width: 400
        height: 400
        anchors.centerIn: parent
        
        // 从 QML 传递到着色器的参数
        property real time: 0.0
        property color color1: "#FF6B6B"
        property color color2: "#4ECDC4"
        
        // 时间动画
        NumberAnimation on time {
            from: 0
            to: Math.PI * 2
            duration: 3000
            loops: Animation.Infinite
        }
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform lowp float qt_Opacity;
            uniform lowp float time;
            uniform lowp vec4 color1;
            uniform lowp vec4 color2;
            
            void main() {
                highp vec2 uv = qt_TexCoord0;
                
                // 基于时间和位置的动态渐变
                lowp float gradient = sin(uv.x * 3.14159 + time) * 0.5 + 0.5;
                
                // 混合两种颜色
                lowp vec4 color = mix(color1, color2, gradient);
                
                gl_FragColor = color * qt_Opacity;
            }
        "
    }
}
```

#### 17.1.3 波浪效果

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    
    Image {
        id: sourceImage
        source: "landscape.jpg"
        visible: false  // 隐藏原图，只显示着色器效果
    }
    
    ShaderEffect {
        width: 600
        height: 400
        anchors.centerIn: parent
        
        property variant source: sourceImage
        property real time: 0
        property real amplitude: 0.02
        property real frequency: 10.0
        
        NumberAnimation on time {
            from: 0
            to: Math.PI * 2
            duration: 2000
            loops: Animation.Infinite
        }
        
        vertexShader: "
            uniform highp mat4 qt_Matrix;
            attribute highp vec4 qt_Vertex;
            attribute highp vec2 qt_MultiTexCoord0;
            varying highp vec2 coord;
            uniform highp float time;
            uniform highp float amplitude;
            uniform highp float frequency;
            
            void main() {
                coord = qt_MultiTexCoord0;
                
                // 在顶点着色器中创建波浪变形
                highp vec4 pos = qt_Vertex;
                pos.x += sin(pos.y * frequency + time) * amplitude * qt_Vertex.w;
                
                gl_Position = qt_Matrix * pos;
            }
        "
        
        fragmentShader: "
            varying highp vec2 coord;
            uniform sampler2D source;
            uniform lowp float qt_Opacity;
            
            void main() {
                gl_FragColor = texture2D(source, coord) * qt_Opacity;
            }
        "
    }
}
```

#### 17.1.4 模糊效果（Blur）

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    
    Image {
        id: backgroundImage
        source: "background.jpg"
        anchors.fill: parent
        visible: false
    }
    
    // 高斯模糊着色器
    ShaderEffect {
        anchors.fill: parent
        property variant source: backgroundImage
        property real blurRadius: 5.0
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform sampler2D source;
            uniform lowp float qt_Opacity;
            uniform highp float blurRadius;
            
            void main() {
                highp vec2 uv = qt_TexCoord0;
                lowp vec4 color = vec4(0.0);
                
                // 简单的 box blur (9 个采样点)
                highp float offset = blurRadius / 1000.0;
                
                color += texture2D(source, uv + vec2(-offset, -offset));
                color += texture2D(source, uv + vec2(0.0, -offset));
                color += texture2D(source, uv + vec2(offset, -offset));
                color += texture2D(source, uv + vec2(-offset, 0.0));
                color += texture2D(source, uv);
                color += texture2D(source, uv + vec2(offset, 0.0));
                color += texture2D(source, uv + vec2(-offset, offset));
                color += texture2D(source, uv + vec2(0.0, offset));
                color += texture2D(source, uv + vec2(offset, offset));
                
                color /= 9.0;
                
                gl_FragColor = color * qt_Opacity;
            }
        "
    }
    
    // 前景内容（在模糊背景上）
    Rectangle {
        width: 400
        height: 300
        anchors.centerIn: parent
        color: "#40FFFFFF"
        radius: 15
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: "毛玻璃效果"
                font.pixelSize: 32
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "背景使用了高斯模糊着色器"
                font.pixelSize: 16
                color: "#666"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
```

### 17.2 多通道渲染（Multi-Pass Rendering）

​	有些效果需要多次渲染才能实现，例如高质量的模糊、发光效果等。

#### 17.2.1 两阶段模糊（更高效）

```qml
import QtQuick

Item {
    width: 800
    height: 600
    
    Image {
        id: sourceImage
        source: "photo.jpg"
        anchors.fill: parent
        visible: false
    }
    
    // 第一步：水平模糊
    ShaderEffectSource {
        id: horizontalBlur
        sourceItem: sourceImage
        width: sourceImage.width
        height: sourceImage.height
        visible: false
        
        ShaderEffect {
            anchors.fill: parent
            property variant source: sourceImage
            property real blurSize: 1.0 / width
            
            fragmentShader: "
                varying highp vec2 qt_TexCoord0;
                uniform sampler2D source;
                uniform lowp float qt_Opacity;
                uniform highp float blurSize;
                
                void main() {
                    lowp vec4 color = vec4(0.0);
                    highp vec2 uv = qt_TexCoord0;
                    
                    // 5 个水平采样
                    color += texture2D(source, uv + vec2(-2.0 * blurSize, 0.0)) * 0.05;
                    color += texture2D(source, uv + vec2(-1.0 * blurSize, 0.0)) * 0.25;
                    color += texture2D(source, uv) * 0.4;
                    color += texture2D(source, uv + vec2(1.0 * blurSize, 0.0)) * 0.25;
                    color += texture2D(source, uv + vec2(2.0 * blurSize, 0.0)) * 0.05;
                    
                    gl_FragColor = color * qt_Opacity;
                }
            "
        }
    }
    
    // 第二步：垂直模糊
    ShaderEffect {
        anchors.fill: parent
        property variant source: horizontalBlur
        property real blurSize: 1.0 / height
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform sampler2D source;
            uniform lowp float qt_Opacity;
            uniform highp float blurSize;
            
            void main() {
                lowp vec4 color = vec4(0.0);
                highp vec2 uv = qt_TexCoord0;
                
                // 5 个垂直采样
                color += texture2D(source, uv + vec2(0.0, -2.0 * blurSize)) * 0.05;
                color += texture2D(source, uv + vec2(0.0, -1.0 * blurSize)) * 0.25;
                color += texture2D(source, uv) * 0.4;
                color += texture2D(source, uv + vec2(0.0, 1.0 * blurSize)) * 0.25;
                color += texture2D(source, uv + vec2(0.0, 2.0 * blurSize)) * 0.05;
                
                gl_FragColor = color * qt_Opacity;
            }
        "
    }
}
```

#### 17.2.2 发光效果（Glow）

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#1a1a1a"
    
    // 原始图像
    Text {
        id: glowText
        text: "GLOW"
        font.pixelSize: 120
        font.bold: true
        color: "#00D9FF"
        anchors.centerIn: parent
        visible: false
    }
    
    // 步骤 1：提取亮部（阈值）
    ShaderEffectSource {
        id: brightPass
        sourceItem: glowText
        width: glowText.width
        height: glowText.height
        visible: false
    }
    
    ShaderEffect {
        id: thresholdEffect
        anchors.fill: brightPass
        property variant source: brightPass
        visible: false
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform sampler2D source;
            uniform lowp float qt_Opacity;
            
            void main() {
                lowp vec4 color = texture2D(source, qt_TexCoord0);
                
                // 亮度阈值
                lowp float brightness = dot(color.rgb, vec3(0.299, 0.587, 0.114));
                if (brightness > 0.5) {
                    gl_FragColor = color * qt_Opacity;
                } else {
                    gl_FragColor = vec4(0.0);
                }
            }
        "
    }
    
    // 步骤 2：模糊亮部
    ShaderEffectSource {
        id: blurredGlow
        sourceItem: thresholdEffect
        width: thresholdEffect.width
        height: thresholdEffect.height
        visible: false
        recursive: true
    }
    
    ShaderEffect {
        anchors.fill: blurredGlow
        property variant source: blurredGlow
        property real blurSize: 2.0 / width
        visible: false
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform sampler2D source;
            uniform lowp float qt_Opacity;
            uniform highp float blurSize;
            
            void main() {
                lowp vec4 color = vec4(0.0);
                highp vec2 uv = qt_TexCoord0;
                
                // 简化的径向模糊
                for (int i = -3; i <= 3; i++) {
                    for (int j = -3; j <= 3; j++) {
                        color += texture2D(source, uv + vec2(float(i), float(j)) * blurSize);
                    }
                }
                color /= 49.0;
                
                gl_FragColor = color * qt_Opacity;
            }
        "
    }
    
    // 步骤 3：混合原图和发光
    ShaderEffect {
        anchors.fill: parent
        property variant originalSource: glowText
        property variant glowSource: blurredGlow
        property real glowIntensity: 2.0
        
        fragmentShader: "
            varying highp vec2 qt_TexCoord0;
            uniform sampler2D originalSource;
            uniform sampler2D glowSource;
            uniform lowp float qt_Opacity;
            uniform lowp float glowIntensity;
            
            void main() {
                lowp vec4 original = texture2D(originalSource, qt_TexCoord0);
                lowp vec4 glow = texture2D(glowSource, qt_TexCoord0);
                
                // 加法混合
                lowp vec4 result = original + glow * glowIntensity;
                
                gl_FragColor = result * qt_Opacity;
            }
        "
    }
}
```

### 17.3 粒子系统（Particles）

​	Qt Quick 提供了强大的粒子系统用于创建火焰、烟雾、爆炸等效果。

#### 17.3.1 基础粒子系统

```qml
import QtQuick
import QtQuick.Particles

Rectangle {
    width: 800
    height: 600
    color: "black"
    
    // 粒子系统容器
    ParticleSystem {
        id: particleSystem
        anchors.fill: parent
        
        // 粒子发射器
        Emitter {
            id: emitter
            anchors.centerIn: parent
            width: 10
            height: 10
            
            // 发射设置
            emitRate: 100  // 每秒发射 100 个粒子
            lifeSpan: 2000  // 粒子寿命 2 秒
            lifeSpanVariation: 500  // 寿命随机变化 ±500ms
            
            // 初始速度
            velocity: AngleDirection {
                angle: 270  // 向上
                angleVariation: 30  // 角度变化 ±30°
                magnitude: 100  // 速度大小
                magnitudeVariation: 50
            }
            
            // 粒子大小
            size: 16
            sizeVariation: 8
        }
        
        // 粒子外观
        ImageParticle {
            source: "qrc:///particleresources/glowdot.png"
            color: "#FFD700"
            colorVariation: 0.3
            alpha: 0.8
            alphaVariation: 0.2
        }
        
        // 重力影响
        Gravity {
            magnitude: 50
            angle: 90  // 向下
        }
    }
    
    // 鼠标交互
    MouseArea {
        anchors.fill: parent
        onPositionChanged: {
            emitter.x = mouse.x - emitter.width / 2
            emitter.y = mouse.y - emitter.height / 2
        }
    }
}
```

#### 17.3.2 火焰效果

```qml
import QtQuick
import QtQuick.Particles

Rectangle {
    width: 800
    height: 600
    color: "#1a1a1a"
    
    ParticleSystem {
        anchors.fill: parent
        
        // 火焰发射器
        Emitter {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            
            width: 50
            height: 10
            
            emitRate: 200
            lifeSpan: 1500
            lifeSpanVariation: 300
            
            velocity: AngleDirection {
                angle: 270
                angleVariation: 15
                magnitude: 80
                magnitudeVariation: 40
            }
            
            size: 30
            endSize: 5  // 粒子结束时的大小
        }
        
        // 火焰颜色渐变
        ImageParticle {
            source: "qrc:///particleresources/glowdot.png"
            
            // 颜色随时间变化：黄色 -> 橙色 -> 红色 -> 透明
            color: "#FFFF00"
            colorVariation: 0.2
            
            // 使用颜色表
            colorTable: "flame_gradient.png"
            
            alpha: 1.0
            alphaVariation: 0.1
            
            // 旋转
            rotation: 0
            rotationVelocity: 45
            rotationVelocityVariation: 30
        }
        
        // 热空气上升（加速度）
        Gravity {
            magnitude: -20  // 负值表示向上
        }
        
        // 湍流效果
        Turbulence {
            strength: 20
            frequency: 0.5
        }
    }
}
```

#### 17.3.3 爆炸效果

```qml
import QtQuick
import QtQuick.Particles

Rectangle {
    width: 800
    height: 600
    color: "#0a0a0a"
    
    ParticleSystem {
        id: explosionSystem
        anchors.fill: parent
        running: false  // 初始不运行
        
        // 爆炸中心
        Emitter {
            id: explosionEmitter
            
            emitRate: 0  // 平时不发射
            lifeSpan: 1000
            
            // 爆炸时一次性发射大量粒子
            velocity: PointDirection {
                xVariation: 200
                yVariation: 200
            }
            
            size: 20
            sizeVariation: 10
        }
        
        // 爆炸粒子外观
        ImageParticle {
            groups: ["explosion"]
            source: "qrc:///particleresources/star.png"
            color: "#FF4500"
            colorVariation: 0.4
            alpha: 1.0
            
            // 粒子淡出
            alphaVariation: 0.2
        }
        
        // 重力
        Gravity {
            magnitude: 100
        }
        
        // 碰撞检测（粒子落到地面时停止）
        Age {
            anchors.fill: parent
            system: explosionSystem
            advancePosition: true
            lifeLeft: 500
            once: true
        }
    }
    
    // 点击触发爆炸
    MouseArea {
        anchors.fill: parent
        onClicked: {
            explosionEmitter.x = mouse.x
            explosionEmitter.y = mouse.y
            explosionEmitter.burst(500)  // 一次性发射 500 个粒子
        }
    }
    
    Text {
        text: "点击任意位置触发爆炸"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.margins: 20
        color: "white"
        font.pixelSize: 18
    }
}
```

### 17.4 3D 变换与透视

​	Qt Quick 支持 3D 变换，可以创建伪 3D 效果。

#### 17.4.1 基础 3D 旋转

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#2c3e50"
    
    Item {
        anchors.centerIn: parent
        width: 300
        height: 300
        
        // 卡片
        Rectangle {
            id: card
            anchors.fill: parent
            color: "#3498db"
            radius: 15
            
            // 3D 变换
            transform: [
                Rotation {
                    id: rotationX
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 1; y: 0; z: 0 }  // 绕 X 轴旋转
                    angle: 0
                },
                Rotation {
                    id: rotationY
                    origin.x: card.width / 2
                    origin.y: card.height / 2
                    axis { x: 0; y: 1; z: 0 }  // 绕 Y 轴旋转
                    angle: 0
                }
            ]
            
            Column {
                anchors.centerIn: parent
                spacing: 20
                
                Text {
                    text: "3D 旋转卡片"
                    font.pixelSize: 28
                    font.bold: true
                    color: "white"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                Text {
                    text: "拖动鼠标旋转"
                    font.pixelSize: 14
                    color: "#ecf0f1"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
        
        // 鼠标拖动控制旋转
        MouseArea {
            anchors.fill: parent
            
            property real lastX: 0
            property real lastY: 0
            
            onPressed: {
                lastX = mouse.x
                lastY = mouse.y
            }
            
            onPositionChanged: {
                if (pressed) {
                    var dx = mouse.x - lastX
                    var dy = mouse.y - lastY
                    
                    rotationY.angle += dx * 0.5
                    rotationX.angle -= dy * 0.5
                    
                    lastX = mouse.x
                    lastY = mouse.y
                }
            }
        }
    }
}
```

#### 17.4.2 3D 轮播效果

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "#34495e"
    
    ListView {
        id: carousel
        anchors.fill: parent
        orientation: ListView.Horizontal
        
        // 关键：启用 3D 效果
        snapMode: ListView.SnapOneItem
        highlightRangeMode: ListView.StrictlyEnforceRange
        highlightMoveDuration: 500
        
        model: ListModel {
            ListElement { title: "卡片 1"; color: "#e74c3c" }
            ListElement { title: "卡片 2"; color: "#3498db" }
            ListElement { title: "卡片 3"; color: "#2ecc71" }
            ListElement { title: "卡片 4"; color: "#f39c12" }
            ListElement { title: "卡片 5"; color: "#9b59b6" }
        }
        
        delegate: Item {
            width: carousel.width
            height: carousel.height
            
            Rectangle {
                id: cardRect
                width: 400
                height: 500
                anchors.centerIn: parent
                color: model.color
                radius: 20
                
                // 3D 透视变换
                transform: [
                    Rotation {
                        origin.x: cardRect.width / 2
                        origin.y: cardRect.height / 2
                        axis { x: 0; y: 1; z: 0 }
                        
                        // 根据 Item 的位置计算旋转角度
                        angle: {
                            var itemX = x + width / 2
                            var centerX = carousel.width / 2
                            var offset = (itemX - centerX) / carousel.width
                            return offset * 60  // ±60° 旋转
                        }
                    },
                    Scale {
                        origin.x: cardRect.width / 2
                        origin.y: cardRect.height / 2
                        
                        // 中心的卡片最大
                        xScale: {
                            var itemX = x + width / 2
                            var centerX = carousel.width / 2
                            var offset = Math.abs(itemX - centerX) / carousel.width
                            return 1.0 - offset * 0.3
                        }
                        yScale: xScale
                    }
                ]
                
                // 内容
                Column {
                    anchors.centerIn: parent
                    spacing: 20
                    
                    Text {
                        text: model.title
                        font.pixelSize: 48
                        font.bold: true
                        color: "white"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    
                    Text {
                        text: "索引: " + index
                        font.pixelSize: 24
                        color: "#ecf0f1"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
                
                // 阴影效果
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom
                    anchors.topMargin: 20
                    width: parent.width * 0.8
                    height: 20
                    radius: 10
                    color: "#000000"
                    opacity: 0.3
                }
            }
        }
    }
    
    // 导航按钮
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        spacing: 20
        
        Rectangle {
            width: 50
            height: 50
            color: "#2c3e50"
            radius: 25
            
            Text {
                text: "‹"
                anchors.centerIn: parent
                font.pixelSize: 32
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: carousel.decrementCurrentIndex()
            }
        }
        
        Rectangle {
            width: 50
            height: 50
            color: "#2c3e50"
            radius: 25
            
            Text {
                text: "›"
                anchors.centerIn: parent
                font.pixelSize: 32
                color: "white"
            }
            
            MouseArea {
                anchors.fill: parent
                onClicked: carousel.incrementCurrentIndex()
            }
        }
    }
}
```

### 17.5 Layer 和混合模式

​	Qt Quick 的 `layer` 属性可以将 Item 渲染到离屏纹理，然后应用特效。

#### 17.5.1 图层基础

```qml
import QtQuick
import QtQuick.Effects

Rectangle {
    width: 800
    height: 600
    color: "#ecf0f1"
    
    // 不使用 layer 的对照组
    Column {
        x: 50
        y: 50
        spacing: 10
        
        Text {
            text: "无 Layer（普通渲染）"
            font.bold: true
        }
        
        Rectangle {
            width: 200
            height: 150
            color: "#3498db"
            
            Text {
                anchors.centerIn: parent
                text: "普通矩形"
                color: "white"
                font.pixelSize: 18
            }
        }
    }
    
    // 使用 layer 并应用效果
    Column {
        x: 400
        y: 50
        spacing: 10
        
        Text {
            text: "使用 Layer + 阴影"
            font.bold: true
        }
        
        Rectangle {
            width: 200
            height: 150
            color: "#3498db"
            
            // 启用 layer
            layer.enabled: true
            
            // 应用阴影效果
            layer.effect: MultiEffect {
                shadowEnabled: true
                shadowColor: "#80000000"
                shadowBlur: 0.8
                shadowHorizontalOffset: 10
                shadowVerticalOffset: 10
            }
            
            Text {
                anchors.centerIn: parent
                text: "Layer 矩形"
                color: "white"
                font.pixelSize: 18
            }
        }
    }
    
    // Layer + 模糊
    Column {
        x: 50
        y: 300
        spacing: 10
        
        Text {
            text: "Layer + 模糊"
            font.bold: true
        }
        
        Image {
            source: "photo.jpg"
            width: 200
            height: 150
            fillMode: Image.PreserveAspectCrop
            
            layer.enabled: true
            layer.effect: MultiEffect {
                blurEnabled: true
                blur: 0.5
                blurMax: 32
            }
        }
    }
}
```

#### 17.5.2 混合模式

```qml
import QtQuick

Rectangle {
    width: 800
    height: 600
    color: "white"
    
    Grid {
        anchors.centerIn: parent
        columns: 3
        spacing: 30
        
        // 辅助函数：创建混合模式示例
        function createBlendExample(blendMode, name) {
            return {
                "mode": blendMode,
                "name": name
            }
        }
        
        property var blendModes: [
            { mode: "normal", name: "Normal" },
            { mode: "multiply", name: "Multiply" },
            { mode: "screen", name: "Screen" },
            { mode: "overlay", name: "Overlay" },
            { mode: "darken", name: "Darken" },
            { mode: "lighten", name: "Lighten" }
        ]
        
        Repeater {
            model: parent.blendModes
            
            Column {
                spacing: 5
                
                Item {
                    width: 150
                    height: 150
                    
                    // 底层圆形
                    Rectangle {
                        x: 25
                        y: 25
                        width: 100
                        height: 100
                        radius: 50
                        color: "#FF0000"
                    }
                    
                    // 顶层圆形（应用混合模式）
                    Rectangle {
                        x: 50
                        y: 50
                        width: 100
                        height: 100
                        radius: 50
                        color: "#0000FF"
                        
                        // 启用 layer 以使用混合模式
                        layer.enabled: true
                        layer.effect: ShaderEffect {
                            property variant source
                            
                            // 根据模式选择着色器
                            fragmentShader: getBlendShader(modelData.mode)
                            
                            function getBlendShader(mode) {
                                var baseShader = "
                                    varying highp vec2 qt_TexCoord0;
                                    uniform sampler2D source;
                                    uniform lowp float qt_Opacity;
                                    
                                    void main() {
                                        lowp vec4 color = texture2D(source, qt_TexCoord0);
                                "
                                
                                var blendCode = ""
                                switch(mode) {
                                    case "multiply":
                                        blendCode = "color.rgb *= 0.5;";
                                        break;
                                    case "screen":
                                        blendCode = "color.rgb = vec3(1.0) - (vec3(1.0) - color.rgb) * 0.5;";
                                        break;
                                    // 更多混合模式...
                                }
                                
                                return baseShader + blendCode + "
                                        gl_FragColor = color * qt_Opacity;
                                    }
                                ";
                            }
                        }
                    }
                }
                
                Text {
                    text: modelData.name
                    anchors.horizontalCenter: parent.horizontalCenter
                    font.pixelSize: 12
                }
            }
        }
    }
}
```

### 17.6 综合案例：交互式粒子画板

​	将多种高级渲染技术结合到一起：

```qml
import QtQuick
import QtQuick.Particles
import QtQuick.Controls

Rectangle {
    id: root
    width: 1000
    height: 700
    color: "#1a1a1a"
    
    // 工具栏
    Rectangle {
        id: toolbar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 60
        color: "#2c2c2c"
        
        Row {
            anchors.centerIn: parent
            spacing: 20
            
            // 画笔大小
            Column {
                spacing: 5
                Text {
                    text: "画笔大小"
                    color: "white"
                    font.pixelSize: 12
                }
                Slider {
                    id: sizeSlider
                    from: 10
                    to: 50
                    value: 20
                    width: 150
                }
            }
            
            // 发射率
            Column {
                spacing: 5
                Text {
                    text: "粒子密度"
                    color: "white"
                    font.pixelSize: 12
                }
                Slider {
                    id: emitRateSlider
                    from: 10
                    to: 500
                    value: 100
                    width: 150
                }
            }
            
            // 颜色选择
            Row {
                spacing: 10
                
                Repeater {
                    model: ["#FF0000", "#00FF00", "#0000FF", "#FFFF00", "#FF00FF", "#00FFFF", "#FFFFFF"]
                    
                    Rectangle {
                        width: 30
                        height: 30
                        color: modelData
                        radius: 15
                        border.color: particleSystem.currentColor === modelData ? "white" : "transparent"
                        border.width: 3
                        
                        MouseArea {
                            anchors.fill: parent
                            onClicked: particleSystem.currentColor = modelData
                        }
                    }
                }
            }
            
            // 清除按钮
            Rectangle {
                width: 80
                height: 35
                color: "#e74c3c"
                radius: 5
                
                Text {
                    text: "清除"
                    anchors.centerIn: parent
                    color: "white"
                }
                
                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        // 重置粒子系统
                        particleSystem.reset()
                    }
                }
            }
        }
    }
    
    // 画布区域
    Rectangle {
        anchors.top: toolbar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        color: "#0a0a0a"
        
        // 粒子系统
        ParticleSystem {
            id: particleSystem
            anchors.fill: parent
            
            property color currentColor: "#FF0000"
            property bool isDrawing: false
            
            // 跟随鼠标的发射器
            Emitter {
                id: mouseEmitter
                
                emitRate: emitRateSlider.value
                lifeSpan: 3000
                lifeSpanVariation: 500
                
                enabled: particleSystem.isDrawing
                
                velocity: PointDirection {
                    xVariation: 20
                    yVariation: 20
                }
                
                size: sizeSlider.value
                sizeVariation: sizeSlider.value * 0.3
            }
            
            // 粒子外观
            ImageParticle {
                source: "qrc:///particleresources/glowdot.png"
                color: particleSystem.currentColor
                colorVariation: 0.2
                alpha: 0.8
                alphaVariation: 0.2
                
                // 旋转效果
                rotation: 0
                rotationVariation: 180
                rotationVelocity: 45
                rotationVelocityVariation: 30
            }
            
            // 重力效果（轻微下落）
            Gravity {
                magnitude: 20
            }
            
            // 湍流效果
            Turbulence {
                strength: 10
                frequency: 0.5
            }
            
            // 衰减效果
            Age {
                anchors.fill: parent
                advancePosition: false
            }
        }
        
        // 鼠标交互
        MouseArea {
            anchors.fill: parent
            
            onPressed: {
                particleSystem.isDrawing = true
                mouseEmitter.x = mouse.x
                mouseEmitter.y = mouse.y
            }
            
            onReleased: {
                particleSystem.isDrawing = false
            }
            
            onPositionChanged: {
                if (pressed) {
                    mouseEmitter.x = mouse.x
                    mouseEmitter.y = mouse.y
                }
            }
        }
        
        // 使用 ShaderEffectSource 创建持久化效果
        ShaderEffectSource {
            id: persistentCanvas
            anchors.fill: parent
            sourceItem: particleSystem
            live: true
            recursive: true
            
            // 应用发光效果
            layer.enabled: true
            layer.effect: ShaderEffect {
                property variant source
                
                fragmentShader: "
                    varying highp vec2 qt_TexCoord0;
                    uniform sampler2D source;
                    uniform lowp float qt_Opacity;
                    
                    void main() {
                        lowp vec4 color = texture2D(source, qt_TexCoord0);
                        
                        // 增强亮度
                        color.rgb *= 1.2;
                        
                        gl_FragColor = color * qt_Opacity;
                    }
                "
            }
        }
        
        // 提示文字
        Text {
            anchors.centerIn: parent
            text: "拖动鼠标绘制粒子\n选择颜色和调整参数"
            color: "#404040"
            font.pixelSize: 24
            horizontalAlignment: Text.AlignHCenter
            visible: !particleSystem.isDrawing && particleSystem.particleCount === 0
        }
    }
    
    // FPS 显示
    Text {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 10
        text: "粒子数: " + particleSystem.particleCount
        color: "#808080"
        font.pixelSize: 12
    }
}
```

------

## 第十八章：架构设计与工程实践

### 18.1 MVVM 架构模式

​	MVVM（Model-View-ViewModel）是 Qt Quick 应用的推荐架构模式。

#### 18.1.1 架构概述

```
┌─────────────────────────────────────────────────┐
│                    View (QML)                   │
│  • UI 组件                                       │
│  • 用户交互                                      │
│  • 数据绑定                                      │
└─────────────┬───────────────────────────────────┘
              │ 属性绑定、命令
              │ 通知变化
              ↓
┌─────────────────────────────────────────────────┐
│              ViewModel (C++ / QML)              │
│  • 表示逻辑                                      │
│  • UI 状态管理                                   │
│  • 命令处理                                      │
│  • 数据转换                                      │
└─────────────┬───────────────────────────────────┘
              │ 数据请求
              │ 业务逻辑调用
              ↓
┌─────────────────────────────────────────────────┐
│                  Model (C++)                    │
│  • 业务逻辑                                      │
│  • 数据持久化                                    │
│  • 网络通信                                      │
│  • 算法实现                                      │
└─────────────────────────────────────────────────┘
```

#### 18.1.2 实战示例：待办事项应用

**Model 层（C++ - todomodel.h）：**

```cpp
// todomodel.h
#ifndef TODOMODEL_H
#define TODOMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include <QList>
#include <QJsonDocument>
#include <QFile>

// 单个待办事项数据结构
struct TodoItem {
    int id;
    QString title;
    QString description;
    bool completed;
    QDateTime createdAt;
    
    Q_GADGET
    Q_PROPERTY(int id MEMBER id)
    Q_PROPERTY(QString title MEMBER title)
    Q_PROPERTY(QString description MEMBER description)
    Q_PROPERTY(bool completed MEMBER completed)
};

// Model：负责数据管理和持久化
class TodoModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)
    Q_PROPERTY(int completedCount READ getCompletedCount NOTIFY countChanged)
    
public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        TitleRole,
        DescriptionRole,
        CompletedRole,
        CreatedAtRole
    };
    
    explicit TodoModel(QObject *parent = nullptr);
    
    // QAbstractListModel 必须实现的方法
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;
    
    // 自定义方法
    Q_INVOKABLE void addTodo(const QString &title, const QString &description);
    Q_INVOKABLE void removeTodo(int index);
    Q_INVOKABLE void toggleCompleted(int index);
    Q_INVOKABLE void updateTodo(int index, const QString &title, const QString &description);
    Q_INVOKABLE void clearCompleted();
    
    // 持久化
    Q_INVOKABLE void save();
    Q_INVOKABLE void load();
    
    int getCompletedCount() const;
    
signals:
    void countChanged();
    void dataChanged();
    
private:
    QList<TodoItem> m_todos;
    int m_nextId;
    QString m_dataFilePath;
    
    void saveToFile();
    void loadFromFile();
};

#endif // TODOMODEL_H
```

**Model 层实现（todomodel.cpp）：**

```cpp
// todomodel.cpp
#include "todomodel.h"
#include <QJsonArray>
#include <QJsonObject>
#include <QStandardPaths>
#include <QDir>

TodoModel::TodoModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_nextId(1)
{
    // 设置数据文件路径
    QString dataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir dir(dataPath);
    if (!dir.exists()) {
        dir.mkpath(".");
    }
    m_dataFilePath = dataPath + "/todos.json";
    
    loadFromFile();
}

int TodoModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_todos.count();
}

QVariant TodoModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_todos.count())
        return QVariant();
    
    const TodoItem &item = m_todos.at(index.row());
    
    switch (role) {
    case IdRole:
        return item.id;
    case TitleRole:
        return item.title;
    case DescriptionRole:
        return item.description;
    case CompletedRole:
        return item.completed;
    case CreatedAtRole:
        return item.createdAt;
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> TodoModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[TitleRole] = "title";
    roles[DescriptionRole] = "description";
    roles[CompletedRole] = "completed";
    roles[CreatedAtRole] = "createdAt";
    return roles;
}

void TodoModel::addTodo(const QString &title, const QString &description)
{
    beginInsertRows(QModelIndex(), m_todos.count(), m_todos.count());
    
    TodoItem item;
    item.id = m_nextId++;
    item.title = title;
    item.description = description;
    item.completed = false;
    item.createdAt = QDateTime::currentDateTime();
    
    m_todos.append(item);
    endInsertRows();
    
    emit countChanged();
    saveToFile();
}

void TodoModel::removeTodo(int index)
{
    if (index < 0 || index >= m_todos.count())
        return;
    
    beginRemoveRows(QModelIndex(), index, index);
    m_todos.removeAt(index);
    endRemoveRows();
    
    emit countChanged();
    saveToFile();
}

void TodoModel::toggleCompleted(int index)
{
    if (index < 0 || index >= m_todos.count())
        return;
    
    m_todos[index].completed = !m_todos[index].completed;
    
    QModelIndex modelIndex = createIndex(index, 0);
    emit dataChanged(modelIndex, modelIndex, {CompletedRole});
    emit countChanged();
    
    saveToFile();
}

void TodoModel::clearCompleted()
{
    for (int i = m_todos.count() - 1; i >= 0; --i) {
        if (m_todos[i].completed) {
            removeTodo(i);
        }
    }
}

int TodoModel::getCompletedCount() const
{
    int count = 0;
    for (const auto &item : m_todos) {
        if (item.completed)
            count++;
    }
    return count;
}

void TodoModel::saveToFile()
{
    QJsonArray array;
    for (const auto &item : m_todos) {
        QJsonObject obj;
        obj["id"] = item.id;
        obj["title"] = item.title;
        obj["description"] = item.description;
        obj["completed"] = item.completed;
        obj["createdAt"] = item.createdAt.toString(Qt::ISODate);
        array.append(obj);
    }
    
    QJsonDocument doc(array);
    QFile file(m_dataFilePath);
    if (file.open(QIODevice::WriteOnly)) {
        file.write(doc.toJson());
        file.close();
    }
}

void TodoModel::loadFromFile()
{
    QFile file(m_dataFilePath);
    if (!file.exists() || !file.open(QIODevice::ReadOnly))
        return;
    
    QJsonDocument doc = QJsonDocument::fromJson(file.readAll());
    file.close();
    
    if (!doc.isArray())
        return;
    
    beginResetModel();
    m_todos.clear();
    
    QJsonArray array = doc.array();
    for (const auto &value : array) {
        QJsonObject obj = value.toObject();
        TodoItem item;
        item.id = obj["id"].toInt();
        item.title = obj["title"].toString();
        item.description = obj["description"].toString();
        item.completed = obj["completed"].toBool();
        item.createdAt = QDateTime::fromString(obj["createdAt"].toString(), Qt::ISODate);
        
        m_todos.append(item);
        
        if (item.id >= m_nextId)
            m_nextId = item.id + 1;
    }
    
    endResetModel();
    emit countChanged();
}
```

**ViewModel 层（C++ - todoviewmodel.h）：**

```cpp
// todoviewmodel.h
#ifndef TODOVIEWMODEL_H
#define TODOVIEWMODEL_H

#include <QObject>
#include <QSortFilterProxyModel>
#include "todomodel.h"

// ViewModel：连接 View 和 Model，提供表示逻辑
class TodoViewModel : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QObject* model READ model CONSTANT)
    Q_PROPERTY(QObject* filteredModel READ filteredModel CONSTANT)
    Q_PROPERTY(FilterType currentFilter READ currentFilter WRITE setCurrentFilter NOTIFY currentFilterChanged)
    Q_PROPERTY(QString statusText READ statusText NOTIFY statusTextChanged)
    
public:
    enum FilterType {
        All,
        Active,
        Completed
    };
    Q_ENUM(FilterType)
    
    explicit TodoViewModel(QObject *parent = nullptr);
    
    QObject* model() { return m_model; }
    QObject* filteredModel() { return m_proxyModel; }
    FilterType currentFilter() const { return m_currentFilter; }
    QString statusText() const;
    
    void setCurrentFilter(FilterType filter);
    
    // 命令（Command）模式
    Q_INVOKABLE void addTodoCommand(const QString &title, const QString &description);
    Q_INVOKABLE void removeTodoCommand(int index);
    Q_INVOKABLE void toggleCompletedCommand(int index);
    Q_INVOKABLE void clearCompletedCommand();
    
signals:
    void currentFilterChanged();
    void statusTextChanged();
    void errorOccurred(const QString &message);
    
private:
    TodoModel *m_model;
    QSortFilterProxyModel *m_proxyModel;
    FilterType m_currentFilter;
    
    void updateFilter();
};

#endif // TODOVIEWMODEL_H
```

**ViewModel 实现（todoviewmodel.cpp）：**

```cpp
// todoviewmodel.cpp
#include "todoviewmodel.h"

TodoViewModel::TodoViewModel(QObject *parent)
    : QObject(parent)
    , m_model(new TodoModel(this))
    , m_proxyModel(new QSortFilterProxyModel(this))
    , m_currentFilter(All)
{
    m_proxyModel->setSourceModel(m_model);
    m_proxyModel->setFilterRole(TodoModel::CompletedRole);
    
    connect(m_model, &TodoModel::countChanged, this, &TodoViewModel::statusTextChanged);
    
    updateFilter();
}

void TodoViewModel::setCurrentFilter(FilterType filter)
{
    if (m_currentFilter == filter)
        return;
    
    m_currentFilter = filter;
    updateFilter();
    emit currentFilterChanged();
}

QString TodoViewModel::statusText() const
{
    int total = m_model->rowCount();
    int completed = m_model->getCompletedCount();
    int active = total - completed;
    
    return QString("%1 项待办, %2 项已完成").arg(active).arg(completed);
}

void TodoViewModel::addTodoCommand(const QString &title, const QString &description)
{
    if (title.trimmed().isEmpty()) {
        emit errorOccurred("标题不能为空");
        return;
    }
    
    m_model->addTodo(title, description);
}

void TodoViewModel::removeTodoCommand(int index)
{
    // 如果使用了过滤，需要映射回原始索引
    QModelIndex proxyIndex = m_proxyModel->index(index, 0);
    QModelIndex sourceIndex = m_proxyModel->mapToSource(proxyIndex);
    
    m_model->removeTodo(sourceIndex.row());
}

void TodoViewModel::toggleCompletedCommand(int index)
{
    QModelIndex proxyIndex = m_proxyModel->index(index, 0);
    QModelIndex sourceIndex = m_proxyModel->mapToSource(proxyIndex);
    
    m_model->toggleCompleted(sourceIndex.row());
}

void TodoViewModel::clearCompletedCommand()
{
    m_model->clearCompleted();
}

void TodoViewModel::updateFilter()
{
    switch (m_currentFilter) {
    case All:
        m_proxyModel->setFilterFixedString("");
        break;
    case Active:
        m_proxyModel->setFilterFixedString("false");
        break;
    case Completed:
        m_proxyModel->setFilterFixedString("true");
        break;
    }
}
```

**注册到 QML（main.cpp）：**

```cpp
// main.cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "todoviewmodel.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    
    // 注册类型
    qmlRegisterType<TodoViewModel>("com.example.todo", 1, 0, "TodoViewModel");
    qmlRegisterUncreatableMetaObject(
        TodoViewModel::staticMetaObject,
        "com.example.todo",
        1, 0,
        "FilterType",
        "Error: only enums"
    );
    
    QQmlApplicationEngine engine;
    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
    
    return app.exec();
}
```

**View 层（main.qml）：**

```qml
// main.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import com.example.todo 1.0

ApplicationWindow {
    visible: true
    width: 600
    height: 800
    title: "MVVM 待办事项"
    
    // ViewModel 实例
    TodoViewModel {
        id: viewModel
        
        onErrorOccurred: function(message) {
            errorDialog.text = message
            errorDialog.open()
        }
    }
    
    // 错误对话框
    Dialog {
        id: errorDialog
        property alias text: errorText.text
        
        modal: true
        anchors.centerIn: parent
        
        Text {
            id: errorText
            color: "#F44336"
        }
        
        standardButtons: Dialog.Ok
    }
    
    ColumnLayout {
        anchors.fill: parent
        spacing: 0
        
        // 标题栏
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            color: "#2196F3"
            
            Text {
                text: "待办事项"
                anchors.centerIn: parent
                font.pixelSize: 28
                font.bold: true
                color: "white"
            }
        }
        
        // 输入区域
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            color: "#F5F5F5"
            
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 10
                
                TextField {
                    id: titleInput
                    Layout.fillWidth: true
                    placeholderText: "添加新待办..."
                    font.pixelSize: 16
                    
                    Keys.onReturnPressed: addButton.clicked()
                }
                
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10
                    
                    TextField {
                        id: descInput
                        Layout.fillWidth: true
                        placeholderText: "描述（可选）"
                        font.pixelSize: 14
                    }
                    
                    Button {
                        id: addButton
                        text: "添加"
                        highlighted: true
                        
                        onClicked: {
                            viewModel.addTodoCommand(titleInput.text, descInput.text)
                            titleInput.clear()
                            descInput.clear()
                            titleInput.forceActiveFocus()
                        }
                    }
                }
            }
        }
        
        // 过滤按钮
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "white"
            
            RowLayout {
                anchors.centerIn: parent
                spacing: 10
                
                Repeater {
                    model: [
                        { text: "全部", filter: TodoViewModel.All },
                        { text: "进行中", filter: TodoViewModel.Active },
                        { text: "已完成", filter: TodoViewModel.Completed }
                    ]
                    
                    Button {
                        text: modelData.text
                        flat: viewModel.currentFilter !== modelData.filter
                        highlighted: viewModel.currentFilter === modelData.filter
                        
                        onClicked: {
                            viewModel.currentFilter = modelData.filter
                        }
                    }
                }
            }
        }
        
        // 列表视图
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            
            // 绑定到 ViewModel 的过滤模型
            model: viewModel.filteredModel
            
            delegate: ItemDelegate {
                width: ListView.view.width
                height: 80
                
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 15
                    
                    CheckBox {
                        checked: model.completed
                        onToggled: {
                            viewModel.toggleCompletedCommand(index)
                        }
                    }
                    
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 5
                        
                        Text {
                            text: model.title
                            font.pixelSize: 16
                            font.strikeout: model.completed
                            color: model.completed ? "#999" : "#333"
                        }
                        
                        Text {
                            text: model.description
                            font.pixelSize: 12
                            color: "#666"
                            visible: text.length > 0
                        }
                    }
                    
                    Button {
                        text: "删除"
                        flat: true
                        
                        onClicked: {
                            viewModel.removeTodoCommand(index)
                        }
                    }
                }
            }
            
            // 空状态
            Label {
                anchors.centerIn: parent
                text: "暂无待办事项\n点击上方添加新任务"
                horizontalAlignment: Text.AlignHCenter
                color: "#999"
                font.pixelSize: 16
                visible: parent.count === 0
            }
        }
        
        // 底部状态栏
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "#F5F5F5"
            
            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                
                Text {
                    // 绑定到 ViewModel 的状态文本
                    text: viewModel.statusText
                    color: "#666"
                    font.pixelSize: 14
                }
                
                Item { Layout.fillWidth: true }
                
                Button {
                    text: "清除已完成"
                    flat: true
                    visible: viewModel.model.completedCount > 0
                    
                    onClicked: {
                        viewModel.clearCompletedCommand()
                    }
                }
            }
        }
    }
}
```

### 18.2 单例模式（Singleton）

​	在 QML 中使用单例可以共享全局状态和工具函数。

#### 18.2.1 QML 单例

```qml
// AppSettings.qml
pragma Singleton
import QtQuick

QtObject {
    id: root
    
    // 应用配置
    readonly property string appName: "我的应用"
    readonly property string version: "1.0.0"
    
    // 主题配置
    property color primaryColor: "#2196F3"
    property color secondaryColor: "#4CAF50"
    property color backgroundColor: "#F5F5F5"
    property color textColor: "#333333"
    
    // 字体配置
    property int baseFontSize: 14
    property int titleFontSize: 20
    property int headerFontSize: 24
    
    // 间距配置
    property int smallSpacing: 5
    property int mediumSpacing: 10
    property int largeSpacing: 20
    
    // 动画配置
    property int shortDuration: 150
    property int mediumDuration: 300
    property int longDuration: 500
    
    // 工具函数
    function dp(value) {
        // 密度无关像素转换
        return value * Screen.devicePixelRatio
    }
    
    function formatDate(date) {
        return Qt.formatDate(date, "yyyy-MM-dd")
    }
    
    function formatTime(date) {
        return Qt.formatTime(date, "hh:mm:ss")
    }
}
```

**注册单例（qmldir 文件）：**

```
# qmldir
singleton AppSettings 1.0 AppSettings.qml
```

**使用单例：**

```qml
import QtQuick
import "."  // 导入当前目录

Rectangle {
    width: 400
    height: 300
    color: AppSettings.backgroundColor  // 使用单例
    
    Text {
        text: AppSettings.appName + " v" + AppSettings.version
        font.pixelSize: AppSettings.titleFontSize
        color: AppSettings.textColor
        anchors.centerIn: parent
    }
    
    Rectangle {
        width: 200
        height: 50
        color: AppSettings.primaryColor
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: AppSettings.largeSpacing
        
        Text {
            text: "主题色"
            anchors.centerIn: parent
            color: "white"
        }
    }
}
```

#### 18.2.2 C++ 单例

```cpp
// appsettings.h
#ifndef APPSETTINGS_H
#define APPSETTINGS_H

#include <QObject>
#include <QSettings>
#include <QColor>

class AppSettings : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString theme READ theme WRITE setTheme NOTIFY themeChanged)
    Q_PROPERTY(QString language READ language WRITE setLanguage NOTIFY languageChanged)
    Q_PROPERTY(bool notifications READ notifications WRITE setNotifications NOTIFY notificationsChanged)
    
public:
    static AppSettings* instance();
    
    QString theme() const { return m_theme; }
    void setTheme(const QString &theme);
    
    QString language() const { return m_language; }
    void setLanguage(const QString &language);
    
    bool notifications() const { return m_notifications; }
    void setNotifications(bool enabled);
    
    // 持久化
    Q_INVOKABLE void save();
    Q_INVOKABLE void load();
    Q_INVOKABLE void reset();
    
signals:
    void themeChanged();
    void languageChanged();
    void notificationsChanged();
    
private:
    explicit AppSettings(QObject *parent = nullptr);
    ~AppSettings() = default;
    
    // 禁止复制
    AppSettings(const AppSettings&) = delete;
    AppSettings& operator=(const AppSettings&) = delete;
    
    QSettings *m_settings;
    QString m_theme;
    QString m_language;
    bool m_notifications;
};

#endif // APPSETTINGS_H
// appsettings.cpp
#include "appsettings.h"

AppSettings* AppSettings::instance()
{
    static AppSettings instance;
    return &instance;
}

AppSettings::AppSettings(QObject *parent)
    : QObject(parent)
    , m_settings(new QSettings("MyCompany", "MyApp", this))
    , m_theme("light")
    , m_language("zh_CN")
    , m_notifications(true)
{
    load();
}

void AppSettings::setTheme(const QString &theme)
{
    if (m_theme == theme)
        return;
    
    m_theme = theme;
    emit themeChanged();
}

void AppSettings::setLanguage(const QString &language)
{
    if (m_language == language)
        return;
    
    m_language = language;
    emit languageChanged();
}

void AppSettings::setNotifications(bool enabled)
{
    if (m_notifications == enabled)
        return;
    
    m_notifications = enabled;
    emit notificationsChanged();
}

void AppSettings::save()
{
    m_settings->setValue("theme", m_theme);
    m_settings->setValue("language", m_language);
    m_settings->setValue("notifications", m_notifications);
    m_settings->sync();
}

void AppSettings::load()
{
    m_theme = m_settings->value("theme", "light").toString();
    m_language = m_settings->value("language", "zh_CN").toString();
    m_notifications = m_settings->value("notifications", true).toBool();
}

void AppSettings::reset()
{
    setTheme("light");
    setLanguage("zh_CN");
    setNotifications(true);
    save();
}
```

**注册单例到 QML：**

```cpp
// main.cpp
#include "appsettings.h"

// 单例提供函数
static QObject* settingsProvider(QQmlEngine *engine, QJSEngine *scriptEngine)
{
    Q_UNUSED(engine)
    Q_UNUSED(scriptEngine)
    
    return AppSettings::instance();
}

int main(int argc, char *argv[])
{
    // ...
    
    // 注册单例
    qmlRegisterSingletonType<AppSettings>(
        "com.example.settings",
        1, 0,
        "AppSettings",
        settingsProvider
    );
    
    // ...
}
```

### 18.3 异步编程模式

#### 18.3.1 使用 Promise 模式（Qt 6+）

**asyncservice.h :**
```cpp
// asyncservice.h
#ifndef ASYNCSERVICE_H
#define ASYNCSERVICE_H

#include <QObject>
#include <QFuture>
#include <QtConcurrent>

class AsyncService : public QObject
{
    Q_OBJECT
    
public:
    explicit AsyncService(QObject *parent = nullptr);
    
    // 异步操作，返回 QFuture
    Q_INVOKABLE void fetchDataAsync();
    Q_INVOKABLE void processLargeFileAsync(const QString &filePath);
    
signals:
    void dataReady(const QVariantList &data);
    void processingComplete(const QString &result);
    void errorOccurred(const QString &errorMessage);
    void progressUpdated(int percentage);
};

#endif // ASYNCSERVICE_H
```

**asyncservice.cpp :**

```cpp
// asyncservice.cpp
#include "asyncservice.h"
#include <QThread>
#include <QDebug>

AsyncService::AsyncService(QObject *parent) : QObject(parent) {}

// 1. 信号-槽模式的异步实现
void AsyncService::fetchDataAsync()
{
    // QtConcurrent::run 会在单独的线程中执行 lambda 表达式
    QtConcurrent::run([this]() {
        try {
            // 模拟耗时的网络请求
            qDebug() << "AsyncService: Starting data fetch in thread" << QThread::currentThreadId();
            QThread::sleep(3); // 模拟 3 秒延迟

            QVariantList data;
            data.append("Apple");
            data.append("Banana");
            data.append("Cherry");

            // 任务完成，发射信号 (必须在主线程发射)
            // 注意：直接发射信号是线程安全的
            emit dataReady(data);

        } catch (const std::exception& e) {
            emit errorOccurred(e.what());
        }
    });
}

// 2. 带进度和结果的异步实现
void AsyncService::processLargeFileAsync(const QString &filePath)
{
    QtConcurrent::run([this, filePath]() {
        qDebug() << "AsyncService: Processing file" << filePath << "in thread" << QThread::currentThreadId();
        
        try {
            int totalSteps = 10;
            for (int i = 0; i < totalSteps; ++i) {
                // 模拟复杂的处理
                QThread::msleep(500); // 模拟 0.5 秒
                
                // 发射进度
                emit progressUpdated((i + 1) * 100 / totalSteps);
            }
            
            emit processingComplete("File processed successfully: " + filePath);

        } catch (const std::exception& e) {
            emit errorOccurred(e.what());
        }
    });
}
```

**在 QML 中使用 (信号-槽模式):**

```qml
// main.qml
import QtQuick
import QtQuick.Controls
import com.example.async 1.0 // 假设在 main.cpp 中注册了 AsyncService

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    
    AsyncService {
        id: service
    }
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        Label {
            id: statusLabel
            text: "Ready"
            font.pixelSize: 18
        }
        
        ProgressBar {
            id: progressBar
            width: 200
            value: 0
            visible: false
        }
        
        Button {
            text: "Fetch Data (Signal/Slot)"
            onClicked: {
                statusLabel.text = "Fetching data..."
                service.fetchDataAsync()
            }
        }
        
        Button {
            text: "Process File"
            onClicked: {
                statusLabel.text = "Processing file..."
                progressBar.visible = true
                progressBar.value = 0
                service.processLargeFileAsync("my_large_file.dat")
            }
        }
    }
    
    // 使用 Connections 元素监听 C++ 信号
    Connections {
        target: service
        
        function onDataReady(data) {
            statusLabel.text = "Data received: " + data.join(", ")
        }
        
        function onProcessingComplete(result) {
            statusLabel.text = result
            progressBar.visible = false
        }
        
        function onProgressUpdated(percentage) {
            progressBar.value = percentage / 100.0
        }
        
        function onErrorOccurred(errorMessage) {
            statusLabel.text = "Error: " + errorMessage
            progressBar.visible = false
        }
    }
}
```

#### 18.3.2 使用 WorkerScript

​	`WorkerScript` 是 QML 提供的在单独线程中运行 JavaScript 的机制。

**创建 `worker.js` 文件：**

```javascript
// worker.js
// .pragma library (注意：WorkerScript 不能使用 .pragma library)

WorkerScript.onMessage = function(message) {
    console.log("Worker: Received message:", message.type)
    
    if (message.type === "calculateFibonacci") {
        var n = message.value
        
        // 模拟耗时计算
        var fib = function(num) {
            if (num <= 1) return 1;
            return fib(num - 1) + fib(num - 2);
        };
        
        var result = fib(n)
        
        // 向主线程发送结果
        WorkerScript.sendMessage({ 
            type: "resultReady", 
            result: result 
        })
    }
}
```

**在 QML 中使用 `WorkerScript`：**

```qml
// main.qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    
    WorkerScript {
        id: worker
        source: "worker.js"
        
        // 接收来自工作线程的消息
        onMessage: function(message) {
            if (message.type === "resultReady") {
                statusLabel.text = "Worker Result: " + message.result
                spinner.running = false
            }
        }
    }
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        ActivityIndicator {
            id: spinner
            running: false
        }
        
        Label {
            id: statusLabel
            text: "Ready"
            font.pixelSize: 18
        }
        
        Button {
            text: "Calculate Fibonacci (WorkerScript)"
            onClicked: {
                statusLabel.text = "Calculating..."
                spinner.running = true
                
                // 向工作线程发送消息
                worker.sendMessage({ 
                    type: "calculateFibonacci", 
                    value: 40 // 这是一个耗时操作
                })
            }
        }
    }
}
```

#### 18.3.3 QFuture 与 Promise 模式 (Qt 6 推荐)

​	Qt 6 极大地增强了 `QFuture` 与 QML 的集成，`QFuture` 可以被 QML 自动识别为 `Promise`。

**C++ 端 (`asyncservice.h` - Promise 版本):**

```cpp
// asyncservice_promise.h
#ifndef ASYNCSERVICE_PROMISE_H
#define ASYNCSERVICE_PROMISE_H

#include <QObject>
#include <QFuture>
#include <QVariant>
#include <QtConcurrent>

class AsyncServicePromise : public QObject
{
    Q_OBJECT
    
public:
    explicit AsyncServicePromise(QObject *parent = nullptr) : QObject(parent) {}
    
    // Q_INVOKABLE 方法返回 QFuture，QML 将其视为 Promise
    Q_INVOKABLE QFuture<QVariant> fetchDataPromise()
    {
        return QtConcurrent::run([]() -> QVariant {
            qDebug() << "Promise: Starting data fetch...";
            QThread::sleep(3); // 模拟 3 秒延迟

            // 模拟成功
            return QVariant::fromValue(QStringList{"Promise: OK"});
            
            // 模拟失败
            // throw std::runtime_error("Network Failed");
        });
    }
    
    Q_INVOKABLE QFuture<int> calculatePromise(int value)
    {
        return QtConcurrent::run([value]() {
            qDebug() << "Promise: Calculating...";
            QThread::sleep(2);
            if (value < 0) {
                throw std::runtime_error("Value cannot be negative");
            }
            return value * 2;
        });
    }
};
#endif // ASYNCSERVICE_PROMISE_H
```

**在 QML 中使用 (Promise 模式):**

```qml
// main.qml
import QtQuick
import QtQuick.Controls
import com.example.async_promise 1.0 // 假设注册了 AsyncServicePromise

ApplicationWindow {
    width: 600
    height: 400
    visible: true
    
    AsyncServicePromise {
        id: promiseService
    }
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        ActivityIndicator {
            id: spinner
            running: false
        }
        
        Label {
            id: statusLabel
            text: "Ready"
            font.pixelSize: 18
        }
        
        Button {
            text: "Fetch Data (Promise)"
            onClicked: {
                statusLabel.text = "Fetching (Promise)..."
                spinner.running = true
                
                // C++ 返回的 QFuture 被 QML 当作 Promise 使用
                promiseService.fetchDataPromise()
                    .then(function(result) {
                        // 成功回调
                        statusLabel.text = "Success: " + result
                    })
                    .catch(function(error) {
                        // 失败回调
                        statusLabel.text = "Error: " + error
                    })
                    .finally(function() {
                        // 最终总会执行
                        spinner.running = false
                    })
            }
        }
        
        Button {
            text: "Calculate (Promise Chain)"
            onClicked: {
                statusLabel.text = "Calculating..."
                spinner.running = true
                
                // 链式调用
                promiseService.calculatePromise(10)
                    .then(function(result1) {
                        statusLabel.text = "Step 1: " + result1
                        // 返回一个新的 Promise
                        return promiseService.calculatePromise(result1)
                    })
                    .then(function(result2) {
                        statusLabel.text = "Step 2: " + result2
                    })
                    .catch(function(error) {
                        statusLabel.text = "Error: " + error
                    })
                    .finally(function() {
                        spinner.running = false
                    })
            }
        }
    }
}
```

### 18.4 单元测试 (Unit Testing)

​	工程实践中，测试是保证代码质量的关键。

#### 18.4.1 QML 单元测试 (TestCase)

​	Qt 提供了 `QuickTest` 模块来测试 QML。

**`tst_MyButton.qml` (测试文件):**

```qml
// tst_MyButton.qml
import QtQuick
import QtTest

TestCase {
    id: testCase
    name: "MyButtonTests"
    
    // 被测试的组件
    MyButton {
        id: myButton
        text: "Click Me"
    }
    
    // 初始化函数，在每个测试函数前运行
    function init() {
        myButton.text = "Click Me"
        myButton.clickedCount = 0
    }
    
    // 测试函数必须以 "test_" 开头
    function test_defaults() {
        // 验证默认属性
        compare(myButton.text, "Click Me", "Default text should be 'Click Me'")
        verify(myButton.enabled, "Button should be enabled by default")
    }
    
    function test_clicking() {
        var signalSpy = SignalSpy {
            target: myButton
            signalName: "buttonClicked"
        }
        
        // 模拟点击
        mouseClick(myButton)
        
        // 验证信号是否发射
        compare(signalSpy.count, 1, "Clicked signal should emit once")
        
        // 验证属性变化
        compare(myButton.clickedCount, 1, "Clicked count should increment")
        
        // 再次点击
        mouseClick(myButton)
        compare(signalSpy.count, 2, "Clicked signal should emit twice")
        compare(myButton.clickedCount, 2, "Clicked count should be 2")
    }
}

// MyButton.qml (被测试的组件)
import QtQuick
Rectangle {
    property string text: ""
    property int clickedCount: 0
    signal buttonClicked()
    
    width: 100
    height: 40
    color: "blue"
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            parent.clickedCount++
            parent.buttonClicked()
        }
    }
}
```

#### 18.4.2 C++ 单元测试 (QTest)

​	使用 `QTest` 框架测试 C++ 逻辑 (例如 Model 或 ViewModel)。

**`tst_todomodel.h` (测试头文件):**

```cpp
// tst_todomodel.h
#include <QObject>
#include <QTest>
#include "todomodel.h" // 引入被测试的 Model

class TestTodoModel : public QObject
{
    Q_OBJECT
    
private slots:
    void init() {
        // 在每个测试用例前执行
        m_model = new TodoModel(this);
    }
    
    void cleanup() {
        // 在每个测试用例后执行
        delete m_model;
    }
    
    void test_addTodo() {
        QCOMPARE(m_model->rowCount(), 0); // 初始应为空
        
        m_model->addTodo("Test Task", "Test Desc");
        
        QCOMPARE(m_model->rowCount(), 1); // 验证数量
        
        QModelIndex index = m_model->index(0, 0);
        QCOMPARE(m_model->data(index, TodoModel::TitleRole).toString(), "Test Task");
        QCOMPARE(m_model->data(index, TodoModel::CompletedRole).toBool(), false);
    }
    
    void test_toggleCompleted() {
        m_model->addTodo("Task 1", "");
        
        QModelIndex index = m_model->index(0, 0);
        QVERIFY(m_model->data(index, TodoModel::CompletedRole).toBool() == false);
        
        m_model->toggleCompleted(0);
        
        QVERIFY(m_model->data(index, TodoModel::CompletedRole).toBool() == true);
    }
    
private:
    TodoModel *m_model;
};
```

### 18.5 国际化 (i18n)

​	国际化是使应用程序支持多种语言的过程。

#### 18.5.1 在 QML 中标记

使用 `qsTr()` 来标记需要翻译的字符串。

```qml
Text {
    // 标记这个字符串
    text: qsTr("Hello, World!")
}

Button {
    // 带有上下文和歧义说明
    text: qsTr("File", "Menu item")
}

Label {
    property int fileCount: 5
    // 处理复数
    text: qsTr("%n file(s) found.", "", fileCount)
}
```

#### 18.5.2 在 C++ 中标记

​	使用 `tr()` (通常在 `Q_OBJECT` 宏的上下文中) 或 `QCoreApplication::translate()`。

```cpp
// 在 Q_OBJECT 类中
void MyClass::someFunction() {
    QString hello = tr("Hello");
}

// 在静态函数中
QString staticFunction() {
    return QCoreApplication::translate("StaticContext", "Hello");
}
```

#### 18.5.3 工作流程

1.  **运行 `lupdate`**：
    `lupdate` 工具会扫描您的 `.qml` 和 `.cpp` 源文件，查找 `qsTr()` 和 `tr()`，并生成或更新 `.ts` (翻译源) XML 文件。

    ```bash
    lupdate myproject.pro -ts languages/myapp_zh_CN.ts languages/myapp_de.ts
    ```

2.  **翻译 (Qt Linguist)**：
    使用 Qt Linguist (语言家) 工具打开 `.ts` 文件，为每个源字符串提供翻译。

3.  **运行 `lrelease`**：
    `lrelease` 工具将 `.ts` 文件编译成高效的、应用可读取的 `.qm` 二进制文件。

    ```bash
    lrelease languages/*.ts
    ```

#### 18.5.4 加载翻译文件

在 `main.cpp` 中，根据当前系统语言加载对应的 `.qm` 文件。

```cpp
// main.cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QTranslator>
#include <QLocale>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    
    QTranslator translator;
    
    // 获取系统区域设置
    QLocale locale = QLocale::system();
    
    // 加载翻译文件
    // 假设 .qm 文件在 qrc:/translations/ 目录下
    if (translator.load(locale, "myapp", "_", ":/translations")) {
        app.installTranslator(&translator);
    } else {
        qDebug() << "Failed to load translation for locale:" << locale.name();
    }

    QQmlApplicationEngine engine;
    // ...
    return app.exec();
}
```

### 18.6 资源管理 (qrc)

​	Qt 资源系统 (`.qrc`) 允许您将图像、字体、QML 文件、翻译文件等资源直接编译到应用程序的二进制文件中。

**`resources.qrc` (XML 文件):**

```xml
<!DOCTYPE RCC>
<RCC version="1.0">
<qresource prefix="/">
    <file alias="main.qml">qml/main.qml</file>
    <file alias="MyButton.qml">qml/components/MyButton.qml</file>
    
    <file alias="logo.png">assets/images/logo.png</file>
    <file alias="icon_play.svg">assets/icons/play.svg</file>
    
    <file alias="translations/myapp_zh_CN.qm">languages/myapp_zh_CN.qm</file>
    
    <file alias="fonts/MyFont.ttf">assets/fonts/MyFont.ttf</file>
</qresource>
</RCC>
```

**在 QML 中访问资源:**

​	使用 `qrc:` 前缀或相对路径（如果 QML 文件本身在 qrc 中）。`alias` 定义了在代码中使用的路径。

```qml
import QtQuick

Image {
    // "logo.png" 是在 .qrc 中定义的别名
    source: "qrc:/logo.png" 
}

Text {
    text: qsTr("Play")
    
    FontLoader {
        source: "qrc:/fonts/MyFont.ttf"
    }
    
    font.family: "MyFont"
}

// main.cpp 中加载
engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
```

### 18.7 部署与打包

​	将 Qt Quick 应用分发给最终用户需要打包所有依赖项 (Qt 库、插件等)。

  * **Windows (windeployqt)**：
    这是官方工具，用于收集所有必需的 `.dll`、QML 插件和依赖项。

    ```bash
    # 1. 编译为 Release 版本
    # 2. 运行 windeployqt
    windeployqt.exe --qmldir C:\path\to\my\qml\sources C:\path\to\my\release\app.exe
    ```

  * **macOS (macdeployqt)**：
    功能类似 `windeployqt`，用于创建 `.app` 包。

    ```bash
    macdeployqt.exe MyQtApp.app -qmldir=C:\path\to\my\qml\sources
    ```

  * **Linux (linuxdeployqt)**：
    一个非官方但广泛使用的工具，用于创建 `AppImage`，它将应用和所有依赖项打包成一个可执行文件。

  * **移动平台 (Android & iOS)**：
    Qt Creator 已经集成了完整的构建和部署工作流，可以直接构建和部署 `.apk` (Android) 或 `Xcode` 项目 (iOS)。

------



## 第十九章：Qt5到Qt6迁移指南

​	从 Qt 5 迁移到 Qt 6 是一个重大的版本升级，特别是在 Qt Quick 的底层渲染机制上。Qt 6 引入了全新的渲染硬件接口 (RHI)，彻底改变了自定义渲染的方式。本章将重点介绍这一核心变化，并辅以 `rhitextureitem` 示例代码进行说明。

### 19.1 核心变化：从 OpenGL 到 QRhi

#### 19.1.1 Qt 5 的局限：强依赖 OpenGL

​	在 Qt 5 中，Qt Quick 的场景图 (Scene Graph) 几乎完全与 **OpenGL** (或 OpenGL ES) 绑定。这意味着：

- **渲染后端单一**：在 Windows 上使用 Direct3D 或在 macOS/iOS 上使用 Metal 需要通过 ANGLE 这样的转译层，这会带来额外的性能开销和不稳定性。
- **自定义渲染**：如果你想在 QML 中创建自定义的 2D 或 3D 渲染组件 (通过继承 `QQuickItem` 并重写 `updatePaintNode()`)，几乎必须多少直接编写 OpenGL 代码，glxxx()函数。这使得组件平台移植性差，且难以适应新的图形 API。

#### 19.1.2 Qt 6 的革新：QRhi 抽象层

​	Qt 6 引入了 **QRhi (Qt Rendering Hardware Interface)**。这是一个全新的图形抽象层，位于 Qt Quick 场景图和底层的图形 API 之间。

```
┌─────────────────────────┐
│     Qt Quick 场景图      │
└─────────────┬───────────┘
              │ (QRhi)
┌─────────────┴───────────┐
│ Qt 渲染硬件接口 (RHI)     │
└─────────────┬───────────┘
              │ (根据平台自动选择)
┌──────────┬──────────┬──────────┬─────────┐
│  Vulkan  │   Metal  │ Direct3D │ OpenGL  │
└──────────┴──────────┴──────────┴─────────┘
```

**QRhi 的优势：**

1. **API 独立**：您的 Qt Quick 应用 (包括自定义渲染) 现在可以原生运行在 **Vulkan**, **Metal**, **Direct3D 11/12**, 以及 **OpenGL** 上。
2. **未来兼容**：Qt 团队可以添加对未来新图形 API 的支持，而无需更改上层的 Qt Quick 代码。
3. **性能**：应用可以利用 Vulkan 和 Metal 等现代图形 API 带来的高性能和低 CPU 开销。

​	在 `main.cpp` 文件中，可以看到启用 RHI 自动检测的关键代码：

```
// main.cpp
QQuickWindow::setGraphicsApi(QSGRendererInterface::GraphicsApi::Unknown); // 自动检测
```

​	同时，程序还连接了 `sceneGraphInitialized` 信号，用于在启动时打印出 Qt 实际选择的 RHI 后端 (例如 Vulkan, Metal 等)。

### 19.2 自定义渲染：从 QQuickItem 到 QQuickRhiItem

​	在 Qt 5 中，自定义渲染依赖 `QQuickItem::updatePaintNode()` 和 `QSG*` (场景图) 节点。在 Qt 6 中，虽然保留了这种方式 (如果后端是 OpenGL)，但官方推荐的、跨 RHI 兼容的方式是使用 `QQuickRhiItem`。

​	示例程序`rhitextureitem` 就是一个使用 `QQuickRhiItem` 进行高性能自定义渲染的绝佳示例。`QQuickRhiItem` 的设计模式强制分离了**主线程 (GUI 线程)** 和 **渲染线程 (Render Thread)**，这是高性能渲染的关键。它主要由两个类组成：

#### 19.2.1 1. QML 接口类 (ExampleRhiItem)

​	这个类继承自 `QQuickRhiItem`，运行在**主线程**上。它是 QML 场景和 C++ 逻辑之间的桥梁。

- **职责**：

  - 向 QML 暴露属性 (`Q_PROPERTY`)，如 `angle`, `backgroundAlpha`, `accumulationMode`。
  - 向 QML 暴露可调用方法 (`Q_INVOKABLE`)，如 `addTriangle`, `clearTriangles` 等。
  - 创建渲染器实例。

- **核心代码 (`rhitextureitem.h`, `rhitextureitem.cpp`)**：

  ```
  // rhitextureitem.h
  class ExampleRhiItem : public QQuickRhiItem
  {
      Q_OBJECT
      QML_NAMED_ELEMENT(ExampleRhiItem) // 允许 QML 使用
      // ... 属性和信号 ...
  
  public:
      // 关键：创建渲染器
      QQuickRhiItemRenderer *createRenderer() override;
  
      // QML 调用的方法
      Q_INVOKABLE void addTriangle(...);
      Q_INVOKABLE void clearTriangles();
      // ...
  private:
      ExampleRhiItemRenderer* m_render;
  };
  
  // rhitextureitem.cpp
  QQuickRhiItemRenderer *ExampleRhiItem::createRenderer()
  {
      m_render = new ExampleRhiItemRenderer; // 创建渲染器实例
      return static_cast<QQuickRhiItemRenderer *>(m_render);
  }
  ```

​	代码中出现QML_NAMED_ELEMENT，需要说明的是 `QML_NAMED_ELEMENT` 和 `QML_ELEMENT` 都是用于将 C++ 类注册为 QML 可用对象，它们的主要区别在于是否需要 **显式指定类在 QML 中的类型名称**. `QML_ELEMENT` 会自动使用类名作为类型名称，而 `QML_NAMED_ELEMENT` 则允许你通过宏中的参数指定一个自定义的类型名称，以方便在 QML 中使用. 

#### 19.2.2 2. 渲染器类 (ExampleRhiItemRenderer)

​	这个类继承自 `QQuickRhiItemRenderer`，运行在**渲染线程**上。它负责所有的 RHI 调用和 GPU 交互。

- **职责**：

  - 管理 RHI 资源 (缓冲区、管线、着色器)。
  - 与主线程同步数据。
  - 执行渲染命令。

- **核心生命周期函数 (`rhitextureitem.cpp`)**：

  1. **initialize(QRhiCommandBuffer *cb)**

  在渲染线程上首次调用。用于创建所有持久化的 RHI 资源。

  ```
  void ExampleRhiItemRenderer::initialize(QRhiCommandBuffer *cb)
  {
      // ...
      // 创建顶点缓冲区
      m_vbuf.reset(m_rhi->newBuffer(QRhiBuffer::Dynamic, ...));
      m_vbuf->create();
  
      // 创建Uniform缓冲区
      m_ubuf.reset(m_rhi->newBuffer(QRhiBuffer::Dynamic, ...));
      m_ubuf->create();
  
      // 创建着色器资源绑定 (SRB)
      m_srb.reset(m_rhi->newShaderResourceBindings());
      // ... 绑定 m_ubuf ...
      m_srb->create();
  
      // 创建图形管线 (Pipeline)
      m_pipeline.reset(m_rhi->newGraphicsPipeline());
      // 加载 .qsb 着色器文件
      m_pipeline->setShaderStages({
          { QRhiShaderStage::Vertex, getShader(QLatin1String(":/shaders/color.vert.qsb")) },
          { QRhiShaderStage::Fragment, getShader(QLatin1String(":/shaders/color.frag.qsb")) }
      });
      // ... 设置顶点布局、SRB、混合模式等 ...
      m_pipeline->create();
  }
  ```

  2. **synchronize(QQuickRhiItem *rhiItem)**

     在主线程上、render() 之前调用。这是从 QML 接口类安全传递数据到渲染器的唯一时机。

  ```
  void ExampleRhiItemRenderer::synchronize(QQuickRhiItem *rhiItem)
  {
      ExampleRhiItem *item = static_cast<ExampleRhiItem *>(rhiItem);
      // 安全地从主线程复制数据
      if (item->angle() != m_angle) m_angle = item->angle();
      if (item->backgroundAlpha() != m_alpha) m_alpha = item->backgroundAlpha();
  }
  ```

  3. **render(QRhiCommandBuffer *cb)**

     在渲染线程上每帧调用。负责更新动态数据并执行绘图命令。

  ```
  void ExampleRhiItemRenderer::render(QRhiCommandBuffer *cb)
  {
      QRhiResourceUpdateBatch *resourceUpdates = m_rhi->nextResourceUpdateBatch();
  
      // (1) 更新动态数据 (例如顶点缓冲区)
      updateVertexBuffer(); // 检查 m_trianglesChanged 标志
      if (!m_vertexData.isEmpty()) {
          resourceUpdates->updateDynamicBuffer(m_vbuf.get(), 0, ...);
      }
  
      // (2) 更新Uniform缓冲区 (例如旋转矩阵)
      QMatrix4x4 modelViewProjection = m_viewProjection;
      modelViewProjection.rotate(m_angle, 0, 1, 0);
      resourceUpdates->updateDynamicBuffer(m_ubuf.get(), 0, 64, ...);
  
      // (3) 开始渲染通道
      // (示例中根据 m_accumulationMode 选择了不同的渲染目标)
      cb->beginPass(renderTarget(), clearColor, ...);
  
      // (4) 设置管线和资源
      cb->setGraphicsPipeline(m_pipeline.get());
      cb->setViewport(...);
      cb->setShaderResources();
  
      // (5) 绑定顶点并绘制
      const QRhiCommandBuffer::VertexInput vbufBinding(m_vbuf.get(), 0);
      cb->setVertexInput(0, 1, &vbufBinding);
      cb->draw(m_triangles.size() * 3);
  
      // (6) 结束渲染通道
      cb->endPass();
  }
  ```

### 19.3 Qt 6 中的着色器 (QSB)

​	Qt 5 的 OpenGL 渲染依赖于 GLSL 着色器。Qt 6 的 RHI 需要一种能够被编译为 Vulkan (SPIR-V)、Metal (MSL)、Direct3D (HLSL) 和 OpenGL (GLSL) 的中间格式，这就是 **QSB (Qt Shader Bakery)** 格式。

- 可继续使用 GLSL 编写着色器 (但有一些 RHI 规范)。

- Qt 的构建系统 (或 `qsb` 工具) 会将它们编译成 `.qsb` 文件。

- 在 `rhitextureitem.qrc` 中，您将这些 `.qsb` 文件作为资源嵌入：

  ```
  <file alias="shaders/color.vert.qsb">prebuilts_for_qmake/color.vert.qsb</file>
  <file alias="shaders/color.frag.qsb">prebuilts_for_qmake/color.frag.qsb</file>
  ```

- 在 `initialize()` 方法中，RHI 加载这些 `.qsb` 资源，并根据当前激活的后端 (如 Vulkan) 将其即时转换为相应的着色器代码。

​	从 Qt 5 到 Qt 6 的迁移，在渲染方面是一次从**具体实现 (OpenGL)** 到**抽象接口 (QRhi)** 的飞跃。虽然 `QQuickRhiItem` 的模板代码 (如 `initialize`, `synchronize`, `render`) 比 Qt 5 的 `updatePaintNode()` 更复杂，但它提供了前所未有的跨平台性能和兼容性，允许你的自定义 QML 组件在 Vulkan、Metal 和 Direct3D 上全速运行。

### 19.4 QML 模块和控件的其他迁移点

​	除了 RHI 这一重大变化外，从 Qt 5 迁移到 Qt 6 还涉及以下常见改动：

1. **Qt Quick Controls 1 (已废弃)**：
   - Qt 5 中的 `import QtQuick.Controls 1.x` 已被完全移除。
   - 所有代码都必须迁移到 `import QtQuick.Controls 2.x` (在 Qt 6 中，通常简写为 `import QtQuick.Controls`)。
   - `Controls 2` (Qt 6) 基于 `QQuickItem`，完全可定制样式，性能远超基于 `QQuickWidget` 的 `Controls 1`。
   
2. **模块导入版本**：
   - Qt 6 简化了 QML 导入。您不再需要指定次要版本号。
   - **Qt 5**: `import QtQuick 2.15`, `import QtQuick.Layouts 1.12`
   - **Qt 6**: `import QtQuick`, `import QtQuick.Layouts`
   
3. **C++ 模块注册 (CMake)**：
   - 如果您使用 CMake (推荐)，Qt 6 引入了新的命令来注册 QML 模块：
   - `qt_add_qml_module()`: 这是定义 QML 模块的标准方式，它会自动处理 QML 类型注册、qmldir 文件生成和插件编译。
   
4. **C++ 类型注册 (qmake)**：
   - 在 Qt 6 中，如果你仍在使用 qmake (如您提供的 `rhitextureitem.pro` 4所示)，您需要添加 `CONFIG += qmltypes` 和 `QML_IMPORT_NAME = ...` 5 来让构建系统为 C++ 类型生成 `plugins.qmltypes` 文件，以支持 QML 语言服务器 (代码补全、语法高亮)。
   
   - 在您的 `rhitextureitem.h` 中，`QML_NAMED_ELEMENT(ExampleRhiItem)` 宏就是与这个新系统配合使用的，它取代了旧的 `qmlRegisterType` 调用。
   
     


### 19.5 多媒体模块迁移指南

​	从Qt 5迁移到Qt 6时，多媒体模块是变化最大的部分之一。Qt 6对Qt Multimedia模块进行了彻底重构，既有API的简化，也有架构的优化。本节将详细讲解迁移过程中需要注意的关键点。

   #### 19.5.1 多媒体模块的架构变化

   	在Qt 6中，多媒体模块不再作为基础模块，而是被重新归类为附加模块。这一变化使框架更加模块化，开发者可以根据实际需求选择是否包含多媒体功能。

   **编译时变化**：

   ```cmake
   # Qt 5
   find_package(Qt5 COMPONENTS Multimedia REQUIRED)
   
   # Qt 6
   find_package(Qt6 COMPONENTS Multimedia REQUIRED)
   ```

   ```qmake
   # Qt 5
   QT += multimedia
   
   # Qt 6
   QT += multimediawidgets  # 如果需要widgets相关功能
   ```

   **运行时变化**：
   - Qt 6的多媒体后端不再通过插件架构实现，而是在编译时基于底层操作系统确定
   - Linux上使用gstreamer
   - Windows上使用WMF
   - macOS和iOS上使用AVFoundation
   - Android上使用Android多媒体API

 	  这意味着你不再需要将后端插件与应用一起发布，减轻了部署负担。

#### 19.5.2 被移除的功能及其替代方案

   	下表总结了Qt 5中被移除的主要多媒体功能及其在Qt 6中的替代方案：

   | 被移除的功能              | 移除原因     | Qt 6中的替代方案                                      |
   | ------------------------- | ------------ | ----------------------------------------------------- |
   | QMediaPlayer中的播放列表  | 模块功能聚焦 | 使用ListModel和自定义逻辑实现                         |
   | QMediaPlayList            | 模块功能重构 | 作为示例代码提供，而非正式API                         |
   | QAudioProbe和QVideoProbe  | API简化      | 使用QMediaCaptureSession或QVideoSink                  |
   | QAudioRecorder            | 功能整合     | 使用QMediaCaptureSession                              |
   | QCameraViewFinderSettings | API优化      | 使用QCameraFormat定义分辨率和帧率                     |
   | QMediaContent             | 简化API      | 对于单个媒体文件，使用QUrl代替                        |
   | QSound                    | 功能统一     | 使用QSoundEffect代替                                  |
   | QVideoFilterRunnable      | API简化      | 在QML中使用着色器效果，或在C++中访问QVideoFrame的内容 |
   | 公共后端API               | 架构优化     | 后端API变为私有，提高响应速度                         |
   | QVideoSink                | 新API引入    | 作为视频数据的通用接收器                              |

   #### 19.5.3 关键类的变化与迁移

   ##### 1. QMediaPlayer变化

   **Qt 5**:
   ```cpp
   QMediaPlayer *player = new QMediaPlayer;
   player->setMedia(QUrl("http://example.com/myfile.mp3"));
   player->play();
   ```

   **Qt 6**:
   ```cpp
   QMediaPlayer *player = new QMediaPlayer;
   player->setSource(QUrl("http://example.com/myfile.mp3"));
   player->play();
   ```

​      主要变化：
   - `setMedia()` 替换为 `setSource()`
   - 播放列表功能被移除，需要自行实现
   - 元数据访问使用枚举键替代字符串键

   ##### 2. QMediaCaptureSession - 媒体捕获中心

​       Qt6引入了`QMediaCaptureSession`作为媒体捕获的中心对象，统一管理摄像头、麦克风和录制器等组件。

   **Qt 5**:
   ```cpp
   QCamera *camera = new QCamera;
   QMediaRecorder *recorder = new QMediaRecorder(camera);
   camera->setCaptureMode(QCamera::CaptureVideo);
   camera->start();
   recorder->setOutputLocation(QUrl::fromLocalFile("test.mp4"));
   recorder->record();
   ```

   **Qt 6**:
   ```cpp
   QMediaCaptureSession *session = new QMediaCaptureSession;
   QCamera *camera = new QCamera;
   QMediaRecorder *recorder = new QMediaRecorder;
   
   session->setCamera(camera);
   session->setRecorder(recorder);
   
   camera->start();
   recorder->setOutputLocation(QUrl::fromLocalFile("test.mp4"));
   recorder->record();
   ```

   ##### 3. QVideoSink - 视频处理

​     `QAbstractVideoSurface`已被`QVideoSink`替代，用于获取视频帧数据：

   **Qt 6** (C++):
   ```cpp
   QMediaPlayer player;
   QVideoSink videoSink;
   
   QObject::connect(&videoSink, &QVideoSink::videoFrameChanged,
                    [&](const QVideoFrame &frame) {
       // 处理视频帧
   });
   
   player.setVideoOutput(&videoSink);
   player.setSource(QUrl::fromLocalFile("/path/to/video.mp4"));
   player.play();
   ```

   **Qt 6** (QML):
   ```qml
   import QtMultimedia
   
   MediaPlayer {
       id: player
       source: "video.mp4"
       videoOutput: VideoOutput {
           id: videoOutput
       }
   }
   
   // 处理视频帧
   VideoSink {
       id: videoSink
       videoFrame: videoOutput.videoFrame
       onVideoFrameChanged: {
           // 处理视频帧
       }
   }
   ```

   ##### 4. QCameraFormat - 相机配置

   `QCameraViewFinderSettings`已被`QCameraFormat`替代，用于设置相机分辨率和帧率：

   ```cpp
   QCamera *camera = new QCamera;
   QList<QCameraFormat> formats = camera->cameraDevice().videoFormats();
   
   // 选择合适的格式
   QCameraFormat format;
   for (const QCameraFormat &fmt : formats) {
       if (fmt.resolution().width() >= 1280 && fmt.minFrameRate() >= 30) {
           format = fmt;
           break;
       }
   }
   
   camera->setCameraFormat(format);
   ```

   ##### 5. QMediaFormat - 媒体格式配置

​       Qt 6中，设置录制编码格式的方式发生了变化，使用`QMediaFormat`代替字符串指定：

   ```cpp
   QMediaRecorder *recorder = new QMediaRecorder;
   QMediaFormat format(QMediaFormat::MP4);
   
   // 设置音频编码
   format.setAudioCodec(QMediaFormat::AAC);
   // 设置视频编码
   format.setVideoCodec(QMediaFormat::H264);
   
   recorder->setEncodingFormat(format);
   recorder->setQuality(QMediaRecorder::HighQuality);
   ```

   #### 19.5.4 元数据处理的变化

​     `QMediaMetaData`的元数据类型从基于字符串的键转向基于枚举的键，且只保留了在大多数平台上支持的键：

   **Qt 5**:
   ```cpp
   QVariant title = player->metaData("Title");
   QVariant album = player->metaData("Album");
   ```

   **Qt 6**:
   ```cpp
   QVariant title = player->metaData(QMediaMetaData::Title);
   QVariant album = player->metaData(QMediaMetaData::Album);
   ```

   #### 19.5.5 QML API的变化

   ##### 1. 移除的QML类型
   - `Audio`类型已被移除，使用`MediaPlayer`替代
   - `Camera`和`VideoOutput`用法有变化
   - `Playlist`和`PlaylistItem`类型被移除

   ##### 2. Qt 6中的新QML用法
   ```qml
   import QtQuick
   import QtMultimedia
   
   Item {
       width: 640
       height: 480
       
       MediaPlayer {
           id: mediaPlayer
           source: "audio.mp3"
           audioOutput: AudioOutput {}
       }
       
       VideoOutput {
           id: videoOutput
           anchors.fill: parent
           source: mediaPlayer
       }
       
       CaptureSession {
           camera: Camera {
               id: camera
           }
           recorder: MediaRecorder {
               id: recorder
               outputLocation: "recording.mp4"
           }
           videoOutput: videoOutput
       }
       
       Button {
           text: mediaPlayer.playbackState === MediaPlayer.PlayingState ? "Pause" : "Play"
           onClicked: {
               if (mediaPlayer.playbackState === MediaPlayer.PlayingState)
                   mediaPlayer.pause()
               else
                   mediaPlayer.play()
           }
       }
       
       Button {
           text: "Record"
           anchors.left: parent.left
           onClicked: {
               if (recorder.recorderState === MediaRecorder.RecordingState)
                   recorder.stop()
               else
                   recorder.record()
           }
       }
   }
   ```

#### 19.5.6 迁移工具和最佳实践

   1. **逐步迁移策略**：
      - 先将Qt 5.15 LTS应用升级到5.15最新版本
      - 修复所有已弃用API警告
      - 再迁移到Qt 6
   
   2. **使用Qt 6兼容性模块**：
      ```cpp
      #include <Qt5Compat/QUrlQuery>  // Qt 5兼容模块
      ```
   
   3. **多媒体功能测试矩阵**：
      | 平台    | 播放功能 | 录制功能      | 摄像头        | 音频处理      |
      | ------- | -------- | ------------- | ------------- | ------------- |
      | Windows | ✓        | ✓             | ✓             | ✓             |
      | macOS   | ✓        | ✓             | ✓             | ✓             |
      | Linux   | ✓        | 依赖gstreamer | 依赖gstreamer | 依赖gstreamer |
      | Android | ✓        | ✓             | ✓             | ✓             |
      | iOS     | ✓        | ✓             | ✓             | ✓             |
   
   4. **处理平台差异**：
      ```cpp
      #if defined(Q_OS_ANDROID)
      // Android特定代码
      #elif defined(Q_OS_IOS)
      // iOS特定代码
      #endif
      ```

   #### 19.5.7 典型迁移案例

   ##### 1. 简单媒体播放器迁移

   **Qt 5**:
   ```cpp
   #include <QMediaPlayer>
   #include <QVideoWidget>
   
   QMediaPlayer *player = new QMediaPlayer;
   QVideoWidget *videoWidget = new QVideoWidget;
   player->setVideoOutput(videoWidget);
   player->setMedia(QUrl::fromLocalFile("video.mp4"));
   videoWidget->show();
   player->play();
   ```

   **Qt 6**:
   ```cpp
   #include <QMediaPlayer>
   #include <QVideoWidget>
   
   QMediaPlayer *player = new QMediaPlayer;
   QVideoWidget *videoWidget = new QVideoWidget;
   player->setVideoOutput(videoWidget);
   player->setSource(QUrl::fromLocalFile("video.mp4"));
   videoWidget->show();
   player->play();
   ```

   ##### 2. 视频帧处理应用迁移

   **Qt 5**:
   ```cpp
   class VideoProcessor : public QObject, public QAbstractVideoSurface {
       // 实现 QAbstractVideoSurface 接口
   };
   ```

   **Qt 6**:
   ```cpp
   class VideoProcessor : public QObject {
       Q_OBJECT
   public:
       VideoProcessor(QObject *parent = nullptr) : QObject(parent) {
           m_videoSink = new QVideoSink(this);
           connect(m_videoSink, &QVideoSink::videoFrameChanged, 
                   this, &VideoProcessor::processVideoFrame);
       }
       
       void setVideoSink(QVideoSink *sink) {
           if (sink)
               sink->setVideoSink(m_videoSink);
       }
       
   private slots:
       void processVideoFrame(const QVideoFrame &frame) {
           // 处理视频帧
       }
       
   private:
       QVideoSink *m_videoSink;
   };
   ```

   #### 19.5.8 常见问题与解决方案

   1. **QML中找不到MediaPlayer类型**：
      - 确保导入了正确的模块：`import QtMultimedia`
      - 检查CMake/qmake配置中是否包含了多媒体模块
   
   2. **录制功能不工作**：
      - 确保正确设置了`QMediaCaptureSession`
      - 检查权限设置（尤其是移动平台和macOS）
   
   3. **性能问题**：
      - 降低视频分辨率和帧率
      - 使用硬件加速（Qt 6自动处理，但需确保系统支持）
      - 减少视频帧处理的复杂度
   
   4. **跨平台兼容性**：
      - 避免使用平台特定的媒体格式
      - 使用通用格式如H.264/MP4、AAC/MP3
      - 实现功能降级机制，当高级功能不可用时提供基本功能

   通过遵循这些指导原则，你可以顺利地将Qt 5的多媒体应用迁移到Qt 6，同时获得更好的性能和跨平台支持。记住，虽然迁移过程可能需要一些工作，但Qt 6的多媒体API更加现代化、高效，长期来看是值得的。
