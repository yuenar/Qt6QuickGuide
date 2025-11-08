# Qt Quick 编码规范

> 整理者：张宇
> 版本：2.2  
> 适用版本：Qt 6.8.3  
> 更新日期：2025-11-04

## 目录

1. [文件组织](#文件组织)
2. [命名规范](#命名规范)
3. [QML代码风格](#qml代码风格)
4. [组件设计原则](#组件设计原则)
5. [属性定义](#属性定义)
6. [信号与槽](#信号与槽)
7. [JavaScript代码规范](#javascript代码规范)
8. [性能优化](#性能优化)
9. [C++与QML交互](#c与qml交互)
10. [注释规范](#注释规范)
11. [qmlformat工具使用](#qmlformat工具使用)
12. [常见反模式与陷阱](#常见反模式与陷阱)
13. [编码建议与最佳实践](#编码建议与最佳实践)
14. [代码审查清单](#代码审查清单)

---

## 一、文件组织

### 1.1 目录结构

```
project/
├── qml/
│   ├── components/          # 可复用组件
│   ├── pages/              # 页面级组件
│   ├── dialogs/            # 对话框
│   ├── delegates/          # 列表项委托
│   ├── styles/             # 样式和主题
│   └── utils/              # 工具函数
├── resources/
│   ├── images/
│   ├── fonts/
│   └── icons/
├── src/                    # C++源码
└── qml.qrc                # 资源文件
```

### 1.2 文件命名

- **QML文件**: 使用 PascalCase（大驼峰命名）
  - ✅ `UserProfile.qml`
  - ✅ `NavigationBar.qml`
  - ❌ `userprofile.qml`
  - ❌ `navigation_bar.qml`

- **JavaScript文件**: 使用小写字母加下划线或 camelCase
  - ✅ `utils.js`
  - ✅ `dataProcessor.js`
  - ✅ `data_processor.js`

- **单例**: 以 Singleton 后缀或使用描述性名称
  - ✅ `AppConfig.qml` (配合 pragma Singleton)
  - ✅ `ThemeManager.qml`(管理员单例)
  - ✅ `ConfigSingleton.qml`

### 1.3 文件大小

- 单个QML文件不超过 **500行**
- 超过则拆分为多个子组件
- 复杂逻辑抽取到JavaScript文件或C++

---

## 二、命名规范

### 2.1 ID命名

- 使用 camelCase（小驼峰命名）
- 具有描述性
- 避免使用缩写

```qml
// ✅ 推荐
Rectangle {
    id: rootContainer
    
    Button {
        id: submitButton
    }
    
    ListView {
        id: userListView
    }
}

// ❌ 不推荐
Rectangle {
    id: rect1
    
    Button {
        id: btn
    }
    
    ListView {
        id: lv
    }
}
```

### 2.2 属性命名

- **自定义属性**: camelCase
- **信号**: 以 `on` 开头的动词 + 名词
- **信号处理器**: `on` + 信号名（首字母大写）

```qml
Item {
    // ✅ 自定义属性
    property string userName: ""
    property int maxItemCount: 100
    property bool isLoading: false
    
    // ✅ 信号
    signal userClicked(string userId)
    signal dataLoaded()
    signal errorOccurred(string message)
    
    // ✅ 信号处理器
    onUserClicked: (userId) => {
        console.log("User clicked:", userId)
    }
}
```

### 2.3 函数命名

- 使用 camelCase
- 动词开头，表明动作
- 避免使用 `get/set` 前缀（使用属性替代）

```qml
// ✅ 推荐
function calculateTotal(items) { }
function validateInput(text) { }
function updateUserStatus() { }

// ❌ 不推荐
function getUserName() { }  // 使用属性
function calc() { }         // 不明确
function DoSomething() { }  // 应该是camelCase
```

---

## 三、QML代码风格

### 3.1 缩进与空格

- 使用 **4个空格** 缩进（不使用Tab）
- 属性赋值 `=` 两边加空格
- 大括号风格：K&R风格（左大括号不换行）

```qml
// ✅ 推荐
Rectangle {
    width: 200
    height: 100
    color: "lightblue"
    
    Text {
        anchors.centerIn: parent
        text: "Hello World"
    }
}
```

### 3.2 属性顺序（Qt官方推荐）

按照以下顺序组织属性：

1. `id`
2. 属性声明（property）
3. 信号声明（signal）
4. JavaScript函数
5. 对象属性（按字母顺序或逻辑分组）
6. 子对象
7. 状态（States）
8. 过渡（Transitions）

```qml
Rectangle {
    // 1. ID
    id: rootItem
    
    // 2. 属性声明
    property string title: ""
    property int itemCount: 0
    
    // 3. 信号声明
    signal itemSelected(int index)
    
    // 4. JavaScript函数
    function handleClick() {
        itemSelected(0)
    }
    
    // 5. 对象属性（建议分组）
    // 尺寸相关
    width: 300
    height: 200
    
    // 外观相关
    color: "#FFFFFF"
    radius: 8
    
    // 布局相关
    anchors.fill: parent
    
    // 6. 子对象
    Text {
        id: titleText
        text: rootItem.title
    }
    
    // 7. 状态
    states: [
        State {
            name: "expanded"
            PropertyChanges { target: rootItem; height: 400 }
        }
    ]
    
    // 8. 过渡
    transitions: [
        Transition {
            NumberAnimation { properties: "height"; duration: 200 }
        }
    ]
}
```

### 3.3 属性分组

使用 **group notation** 提高可读性：

```qml
// ✅ 推荐 - 使用分组
anchors {
    left: parent.left
    right: parent.right
    top: parent.top
    margins: 10
}

font {
    family: "Arial"
    pixelSize: 14
    bold: true
}

// ❌ 不推荐 - 分散写法
anchors.left: parent.left
anchors.right: parent.right
anchors.top: parent.top
anchors.margins: 10
```

### 3.4 行长度

- 每行不超过 **120字符**（可配置为80-120）
- 过长的表达式换行，保持缩进

```qml
// ✅ 推荐
Text {
    text: "This is a very long text that needs to be wrapped " +
          "to maintain readability and follow the coding standard"
}

// 复杂条件换行
visible: model.isEnabled 
         && user.hasPermission 
         && !isLoading
```

### 3.5 分号使用规范

**关键原则：JavaScript代码块内必须使用分号，QML属性绑定不使用分号**

```qml
Item {
    // ✅ QML属性绑定 - 不使用分号
    width: 200
    height: 100
    color: "blue"
    
    // ✅ JavaScript函数内 - 必须使用分号
    function processData(data) {
        var result = [];
        for (var i = 0; i < data.length; i++) {
            result.push(data[i] * 2);
        }
        return result;
    }
    
    // ✅ 信号处理器内 - 使用分号
    onClicked: {
        console.log("Clicked");
        updateUI();
    }
    
    // ❌ 错误 - QML属性后不应有分号
    visible: true;  // 多余的分号
}
```

### 3.6 Import语句规范

- import语句按类型分组，组间空行分隔
- 顺序：Qt模块 → 第三方库 → 自定义模块

```qml
// ✅ 推荐
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import CustomModule 1.0

import "components"
import "utils.js" as Utils

// ❌ 不推荐 - 混乱的顺序
import "utils.js" as Utils
import QtQuick
import CustomModule 1.0
import QtQuick.Controls
```

---

## 四、组件设计原则

### 4.1 单一职责原则

每个组件应该只负责一个功能：

```qml
// ✅ 推荐 - 单一职责
// UserAvatar.qml -- “用户头像”
Item {
    property string avatarUrl: ""
    property int size: 48
    
    Image {
        source: avatarUrl
        width: size
        height: size
    }
}

// UserInfo.qml
Item {
    property string name: ""
    property string email: ""
    
    Column {
        Text { text: name }
        Text { text: email }
    }
}
```

### 4.2 组件封装

- 使用 `QtObject` 封装私有属性
- 暴露最小必要的API

```qml
// ✅ 推荐
Item {
    id: root
    
    // 公共API，默认都是外部可见属于类的 public属性
    property string title: ""
    signal clicked()
    
    // 私有属性
    QtObject {
        id: internal
        property int privateCounter: 0
        property bool isAnimating: false
    }
    
    function publicMethod() {
        internal.privateCounter++
    }
}
```

### 4.3 使用 required 属性 (Qt 6.0+)

```qml
// CustomButton.qml
Button {
    id: root
    
    // 使用 required 关键字来声明一个属性是必需的。 这意味着在创建该对象时，必须为该属性赋值，否则会导致运行时错误。
    required property string buttonText
    required property var onButtonClicked
    
    text: buttonText
    onClicked: onButtonClicked()
}
```

### 4.4 避免深度嵌套

- 最大嵌套层级不超过 **5层**
- 使用 Loader 延迟加载

```qml
// ❌ 不推荐 - 过深嵌套
Item {
    Item {
        Item {
            Item {
                Item {
                    Item {
                        // 太深了！
                    }
                }
            }
        }
    }
}

// ✅ 推荐 - 拆分组件
Item {
    UserSection { }
    ContentSection { }
    FooterSection { }
}
```

### 4.5 合理使用组件组合与继承

```qml
// ✅ 推荐 - 组合优于继承
Item {
    id: root
    
    // 使用组合
    UserAvatar {
        id: avatar
    }
    
    UserInfo {
        id: info
    }
}

// ⚠️ 谨慎使用 - 继承链不要太长
Button {
    // 扩展Button的功能
}
```

---

## 五、属性定义

### 5.1 属性类型

- 明确指定类型，避免使用 `var`（除非必要）
- 提供默认值

```qml
// ✅ 推荐
property string userName: ""
property int age: 0
property real progress: 0.0
property bool isActive: false
property color backgroundColor: "#FFFFFF"
property url imageSource: ""
property list<Item> items: []

// ❌ 不推荐
property var userName           // 类型不明确
property someValue: null        // 没有类型声明
```

### 5.2 只读属性

使用 `readonly` 关键字：相当于C++的const 修饰符的成员变量

```qml
Item {
    property int count: 0
    readonly property int doubleCount: count * 2
    readonly property bool isValid: count > 0 && count < 100
}
```

### 5.3 属性别名

合理使用 `alias` 暴露内部组件属性：

```qml
// CustomTextField.qml
FocusScope {
    id: root
    
    // 暴露TextField的属性
    property alias text: textField.text
    property alias placeholderText: textField.placeholderText
    property alias validator: textField.validator
    
    TextField {
        id: textField
        anchors.fill: parent
    }
}
```

### 5.4 属性绑定

- 优先使用属性绑定而非命令式赋值
- 避免循环绑定

```qml
// ✅ 推荐 - 声明式绑定
Rectangle {
    width: parent.width * 0.8
    height: width / 2
    visible: model.count > 0
}

// ❌ 不推荐 - 命令式赋值 “=”
Rectangle {
    Component.onCompleted: {
        width = parent.width * 0.8
        height = width / 2
    }
}
```

---

## 六、信号与槽

### 6.1 信号命名

- 使用过去式或完成时态 "-ed"
- 描述已发生的事件

```qml
// ✅ 推荐
signal clicked()
signal dataLoaded(var data)
signal userAuthenticated(string token)
signal errorOccurred(string message)
signal itemAdded(int index)

// ❌ 不推荐
signal click()          // 应该是 clicked
signal load()           // 不明确
signal doSomething()    // 太模糊
```

### 6.2 信号参数

- 参数命名清晰
- 使用具体类型（Qt 6.2+）

```qml
// ✅ 推荐（Qt 6.2+）
signal userSelected(int userId, string userName)
signal fileOpened(url filePath, bool success)

// 旧式写法（兼容性）
signal itemChanged(var itemId, var itemData)
```

### 6.3 信号连接

- 优先使用内联信号处理器
- 复杂逻辑使用 Connections 对象

```qml
// ✅ 简单逻辑 - 内联处理
Button {
    text: "Submit"
    onClicked: submitForm()
}

// ✅ 复杂逻辑 - Connections
Item {
    Connections {
        target: dataModel
        
        function onDataLoaded(data) {
            processData(data);
            updateUI();
            notifyUser();
        }
        
        function onErrorOccurred(error) {
            handleError(error);
        }
    }
}
```

### 6.4 避免信号循环

```qml
// ❌ 危险 - 可能导致信号循环
Item {
    property int value: 0
    
    onValueChanged: {
        value = value + 1;  // 无限循环！
    }
}

// ✅ 正确做法
Item {
    property int value: 0
    property int processedValue: 0
    
    onValueChanged: {
        processedValue = value + 1;
    }
}
```

---

## 七、JavaScript代码规范

### 7.1 内联JavaScript

- 简单逻辑可以内联（≤5行）
- 复杂逻辑抽取到函数或.js文件

```qml
// ✅ 简单逻辑内联
Text {
    text: model.count > 0 ? `${model.count} items` : "No items"
}

// ✅ 复杂逻辑抽取
import "utils.js" as Utils

Item {
    function processData(data) {
        return Utils.formatData(data);
    }
}
```

### 7.2 JavaScript函数

```qml
Item {
    // ✅ 推荐 - 箭头函数（Qt 5.12+）
    property var calculate: (a, b) => a + b
    
    // ✅ 传统函数声明
    function validateEmail(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    }
    
    // ✅ 多行函数使用大括号
    function processItems(items) {
        if (!items || items.length === 0) {
            return [];
        }
        
        return items.filter(item => item.isValid)
                   .map(item => item.name);
    }
}
```

### 7.3 避免JavaScript的陷阱

```qml
// ❌ 避免JavaScript的真值表陷阱
if (value == "0") { }  // 危险的比较

// ✅ 使用严格相等
if (value === "0") { }
if (value === 0) { }

// ❌ 避免类型转换的陷阱
var result = "5" + 3;  // "53"

// ✅ 显式类型转换
var result = parseInt("5") + 3;  // 8
```

### 7.4 导入JavaScript文件

```qml
// ✅ 使用命名空间
import "utils.js" as Utils
import "validators.js" as Validators

Item {
    function submit() {
        if (Validators.isValid(input.text)) {
            Utils.sendData(input.text);
        }
    }
}
```

### 7.5 使用 WorkerScript 处理重计算

​	**WorkerScript** 是 Qt Quick 应用中用于在新线程中执行操作的工具。这对于在后台运行操作非常有用，从而避免阻塞主 GUI 线程。通过 WorkerScript，可以在新线程和父线程之间传递消息。

```qml
import QtQml.WorkerScript

// 主线程
Item {
    WorkerScript {
        id: worker
        source: "worker.js"
        
        onMessage: (messageObject) => {
            console.log("Result:", messageObject.result);
        }
    }
    
    function processLargeData(data) {
        worker.sendMessage({ data: data });
    }
}
```

---

## 八、性能优化

### 8.1 使用 Loader 延迟加载组件

​	**Loader** 是一个用于动态加载 QML 组件的类型。它可以加载 QML 文件（使用 *source* 属性）或组件对象（使用 *sourceComponent* 属性）。这在需要按需创建组件或为了性能原因不必要地创建组件时非常有用。

```qml
// ✅ 推荐 - 延迟加载
Loader {
    id: detailsLoader
    active: false
    asynchronous: true
    source: "ComplexDetails.qml"
}

Button {
    text: "Show Details"
    onClicked: detailsLoader.active = true
}
```

### 8.2 ListView 优化

```qml
ListView {
    id: listView
    model: dataModel
    
    // ✅ 启用缓存
    cacheBuffer: 1000
    
    // ✅ 使用组件而非内联定义
    delegate: UserDelegate { }
    
    // ✅ 使用 section（分组）
    section.property: "category"
    section.delegate: SectionHeader { }
    
    // ✅ 启用重用
    reuseItems: true
}

// 委托定义在单独文件
// UserDelegate.qml
Item {
    required property string name
    required property string email
    
    // 简洁的委托实现
}
```

### 8.3 避免不必要的绑定

```qml
// ❌ 不推荐 - 绑定到函数调用
Rectangle {
    width: calculateWidth()  // 每帧都会调用！
}

// ✅ 推荐 - 使用属性
Rectangle {
    readonly property int calculatedWidth: parent.width * 0.5
    width: calculatedWidth
}
```

### 8.4 图片优化

```qml
Image {
    source: "large_image.png"
    
    // ✅ 启用异步加载
    asynchronous: true
    
    // ✅ 使用缓存
    cache: true
    
    // ✅ 指定 sourceSize 减少内存
    sourceSize.width: 200
    sourceSize.height: 200
    
    // ✅ 平滑缩放
    smooth: true
    mipmap: true
}
```

### 8.5 使用 Behavior 和 Transition 优化动画

```qml
// ✅ 使用Behavior简化动画，Behavior 定义了每当特定属性值更改时要应用的默认动画。
Rectangle {
    width: 100
    
    Behavior on width {
        NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }
    }
}

// ✅ 使用 Transition 处理状态切换，Transition 定义了当 State 发生变化时要应用的动画。
Rectangle {
    id: rect
    width: 100
    height: 100
    
    states: [
        State {
            name: "expanded"
            PropertyChanges { target: rect; width: 200; height: 200 }
        }
    ]
    
    transitions: [
        Transition {
            NumberAnimation { 
                properties: "width,height"
                duration: 300
                easing.type: Easing.InOutQuad
            }
        }
    ]
}
```

---

## 九、C++与QML交互

### 9.1 暴露C++类到QML (Qt 6+)

​	**QML_ELEMENT** 是 Qt 提供的一个宏，用于将 C++ 类注册为 QML 类型，使其能够在 QML 中直接使用。通过这个宏，开发者可以将 C++ 类暴露给 QML，从而在 QML 文件中像使用内置元素一样使用这些类。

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

### 9.2 单例模式

​	如果需要将类注册为单例，可以结合 *QML_SINGLETON* 宏和静态工厂方法

```cpp
// C++ 端
class AppSettings : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON  // 声明为单例
    
public:
    static AppSettings *create(QQmlEngine *engine, QJSEngine *scriptEngine)
    {
        static AppSettings instance;
        return &instance;
    }
    
    Q_INVOKABLE QString getSetting(const QString &key);
};

在 main.cpp 中通过 qmlRegisterSingletonType 注册：

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "AppSettings.h"

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    qmlRegisterSingletonType<Foo>("MyApp", 1, 0, "AppSettings", &AppSettings::create);

    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
    return app.exec();
}

```



```qml
// QML 端
import MyApp 1.0

Item {
    Component.onCompleted: {
        var theme = AppSettings.getSetting("theme");
    }
}
```

### 9.3 最小化C++/QML边界传输

```qml
// ❌ 不推荐 - 频繁跨边界调用
Timer {
    interval: 16
    repeat: true
    onTriggered: {
        //60FPS，但每帧都调用C++方法
        var data = CppObject.getData();
    }
}

// ✅ 推荐 - 使用属性绑定
Item {
    // C++端更新属性，QML自动响应
    property var data: CppObject.data
}
```

---

## 十、注释规范

### 10.1 文件头注释

```qml
/**************************************************************************
 * Copyright(C),2025,BNE
 * 模块名称:   用户资料页面组件
 * 文件名:     UserProfile.qml
 * 模块功能:  
 * 			- 显示用户基本信息
 * 			- 支持头像上传
 * 			- 编辑个人资料
 * 创建者:     zhangyu
 * 创建日期:   2025-11-04
 * 版本号:     V1.0.0
 * 说明:      其他说明
 * 历史记录:
 * 1、修改者:   zhangyu
 *    修改日期: 2025-11-04
 *    修改内容: 初版，创建文件
 * 2、修改者:   zhangyu
 *    修改日期: 2025-11-08
 *    修改内容: 添加新的修改记录
 ***************************************************************************/
```

### 10.2 代码注释

```qml
Item {
    // 单行注释 - 解释"为什么"而不是"是什么"
    property int maxRetries: 3  // 最大重试次数，防止无限循环
    
    /*
     * 多行注释
     * 用于复杂逻辑的说明
     */
    function complexCalculation(data) {
        // 第一步：数据验证
        if (!validateData(data)) {
            return null;
        }
        
        // 第二步：转换格式
        const transformed = transformData(data);
        
        // 第三步：返回结果
        return transformed;
    }
}
```

### 10.3 TODO 和 FIXME

```qml
Item {
    // TODO: 添加错误处理逻辑
    // FIXME: 修复当用户快速点击时的崩溃问题
    // NOTE: 这个属性在下个版本会被废弃
    // HACK: 临时解决方案，需要重构
}
```

---

## 十一、qmlformat工具使用

### 11.1 qmlformat简介

qmlformat是Qt官方提供的QML代码格式化工具（Qt 5.15+），可以自动格式化QML文件使其符合编码规范。

### 11.2 基本用法

```bash
# 格式化单个文件（输出到标准输出）
qmlformat Main.qml

# 就地格式化文件
qmlformat -i Main.qml

# 格式化并规范化（重组属性顺序）
qmlformat -n -i Main.qml

# 格式化整个目录
qmlformat -i *.qml
```

### 11.3 配置文件 .qmlformat.ini

创建 `.qmlformat.ini` 文件配置格式化选项：

```ini
[General]
# 缩进宽度
IndentWidth=4

# 是否规范化（重组顺序）
Normalize=true

# 对象之间添加空行
ObjectsSpacing=true

# 函数之间添加空行
FunctionsSpacing=true

# 数组元素换行
NewlineArray=true

# 最大行长度（Qt 6.9+）
LineLength=120
```

生成默认配置：

```bash
qmlformat --write-defaults
```

### 11.4 Qt Creator集成

**Qt Creator 17+ 内置qmlformat支持**

1. **设置格式化工具**
   - 打开 `Preferences` → `Qt Quick` → `Code Style`
   - 选择 `qmlformat` 作为格式化工具
   - Qt Creator会自动检测最新版本的qmlformat

2. **自动格式化**
   - `Preferences` → `Qt Quick` → `QML/JS Editing`
   - 勾选 `Enable auto format on file save`
   - 可选：`Restrict to files contained in the current project`
   - ![image-20251104134045511](C:\Users\zhangyu1\AppData\Roaming\Typora\typora-user-images\image-20251104134045511.png)
   
3. **手动格式化**
   - 快捷键：`Ctrl+Shift+;` (Windows/Linux) 或 `Cmd+Shift+;` (macOS)
   - 菜单：`Tools` → `QML/JS` → `Reformat Document`
   - ![image-20251104134441228](C:\Users\zhangyu1\AppData\Roaming\Typora\typora-user-images\image-20251104134441228.png)

### 11.5 qmlformat新特性 (Qt 6.9+)

**自动换行**
```qml
// 超过LineLength自动换行
Rectangle {
    // 长行会被智能换行
    text: "This is a very long text that will be automatically wrapped"
}
```

**自动排序import语句**
```qml
// qmlformat会自动排序import
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import CustomModule 1.0
```

### 11.6 CI/CD集成

**Git钩子示例**

创建 `.git/hooks/pre-commit`：

```bash
#!/bin/bash
# 格式化所有QML文件

files=$(git diff --cached --name-only --diff-filter=ACM | grep '\.qml$')

if [ -n "$files" ]; then
    for file in $files; do
        qmlformat -i "$file"
        git add "$file"
    done
fi
```

**GitHub Actions示例**

```yaml
name: QML Format Check

on: [push, pull_request]

jobs:
  format-check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Install Qt
        run: sudo apt-get install qt6-base-dev
      - name: Check QML format
        run: |
          find . -name "*.qml" -exec qmlformat --check {} \;
```

---

## 十二、常见反模式与陷阱

### 12.1 上帝对象 (God Object)

**问题描述**: 单个QML组件承担过多职责

```qml
// ❌ 反模式 - 上帝对象
Item {
    // 处理网络请求
    function fetchData() { }
    
    // 处理数据库
    function saveToDatabase() { }
    
    // 处理UI逻辑
    function updateUI() { }
    
    // 处理动画
    function animate() { }
    
    // 处理用户输入
    function handleInput() { }
}

// ✅ 解决方案 - 职责分离
// NetworkManager.qml
QtObject {
    signal dataFetched(var data)
    function fetchData() { }
}

// DatabaseManager.qml
QtObject {
    function saveToDatabase(data) { }
}

// MainView.qml
Item {
    NetworkManager { id: network }
    DatabaseManager { id: database }
    
    function handleData(data) {
        updateUI(data)
        database.saveToDatabase(data)
    }
}
```

### 12.2 过度使用 `Component.onCompleted`

**问题描述**: 将初始化逻辑堆积在 `Component.onCompleted` 中

```qml
// ❌ 反模式 - 命令式初始化
Rectangle {
    id: root
    
    Component.onCompleted: {
        width = parent.width * 0.8
        height = parent.height * 0.5
        color = Qt.darker("blue", 1.2)
        visible = model.count > 0
        opacity = 0.8
    }
}

// ✅ 解决方案 - 声明式属性绑定
Rectangle {
    id: root
    
    width: parent.width * 0.8
    height: parent.height * 0.5
    color: Qt.darker("blue", 1.2)
    visible: model.count > 0
    opacity: 0.8
}
```

### 12.3 ID污染全局命名空间

**问题描述**: 过度使用id导致命名冲突

```qml
// ❌ 反模式 - ID泛滥
Item {
    Rectangle { id: rect1 }
    Rectangle { id: rect2 }
    Rectangle { id: rect3 }
    Text { id: text1 }
    Text { id: text2 }
    Button { id: button1 }
    Button { id: button2 }
}

// ✅ 解决方案 - 仅为需要引用的对象添加ID
Item {
    id: root
    
    // 只有需要被其他对象引用的才添加id
    Rectangle { id: mainContainer }
    
    Rectangle { }  // 不需要id
    Rectangle { }  // 不需要id
    
    Text { }
    Text { }
    
    Button { 
        id: submitButton  // 需要在其他地方引用
    }
    Button { }
}
```

### 12.4 循环依赖

**问题描述**: 属性之间形成循环依赖

```qml
// ❌ 反模式 - 循环依赖
Item {
    property int propA: propB + 1
    property int propB: propA - 1  // 循环！
}

// ✅ 解决方案 - 引入中间变量
Item {
    property int baseValue: 10
    property int propA: baseValue + 1
    property int propB: baseValue
}
```

### 12.5 忘记清理连接

**问题描述**: 动态创建对象后未断开信号连接

```qml
// ❌ 反模式 - 内存泄漏风险
Item {
    function createDynamicItem() {
        var component = Qt.createComponent("DynamicItem.qml")
        var item = component.createObject(parent)
        item.clicked.connect(handleClick)
        // 销毁item时，信号连接可能未清理
    }
}

// ✅ 解决方案 - 显式断开连接
Item {
    function createDynamicItem() {
        var component = Qt.createComponent("DynamicItem.qml")
        var item = component.createObject(parent)
        
        function handleClick() {
            console.log("Clicked")
        }
        
        item.clicked.connect(handleClick)
        
        item.Component.onDestruction.connect(function() {
            item.clicked.disconnect(handleClick)
        })
    }
}

// ✅ 更好的方案 - 使用Connections
Item {
    Loader {
        id: loader
        source: "DynamicItem.qml"
    }
    
    Connections {
        target: loader.item
        function onClicked() {
            console.log("Clicked")
        }
    }
}
```

### 12.6 在循环中创建绑定

**问题描述**: 使用JavaScript循环创建绑定导致性能问题

```qml
// ❌ 反模式 - 循环中创建绑定
Item {
    Component.onCompleted: {
        for (var i = 0; i < 100; i++) {
            var item = component.createObject(parent)
            item.width = Qt.binding(function() { return parent.width / 2 })
        }
    }
}

// ✅ 解决方案 - 使用Repeater或Loader
Item {
    Repeater {
        model: 100
        delegate: Item {
            width: parent.width / 2
        }
    }
}
```

### 12.7 直接访问ListView的currentItem

**问题描述**: 不安全地访问ListView的currentItem可能导致崩溃

```qml
// ❌ 反模式 - 不安全的访问
ListView {
    id: listView
    
    Button {
        text: "Process"
        onClicked: {
            // 如果currentItem为null会崩溃
            processItem(listView.currentItem.modelData)
        }
    }
}

// ✅ 解决方案 - 检查有效性
ListView {
    id: listView
    
    Button {
        text: "Process"
        enabled: listView.currentItem !== null
        onClicked: {
            if (listView.currentItem) {
                processItem(listView.currentItem.modelData)
            }
        }
    }
}
```

### 12.8 硬编码尺寸和颜色

**问题描述**: 硬编码导致难以维护和主题切换

```qml
// ❌ 反模式 - 硬编码
Rectangle {
    width: 200
    height: 100
    color: "#3498db"
    
    Text {
        font.pixelSize: 14
        color: "#2c3e50"
    }
}

// ✅ 解决方案 - 使用主题系统
// Theme.qml (Singleton)
pragma Singleton
import QtQuick

QtObject {
    readonly property int defaultWidth: 200
    readonly property int defaultHeight: 100
    readonly property color primaryColor: "#3498db"
    readonly property color textColor: "#2c3e50"
    readonly property int fontSize: 14
}

// 使用
Rectangle {
    width: Theme.defaultWidth
    height: Theme.defaultHeight
    color: Theme.primaryColor
    
    Text {
        font.pixelSize: Theme.fontSize
        color: Theme.textColor
    }
}
```

### 12.9 未处理异步操作

**问题描述**: 未考虑异步加载的时序问题

```qml
// ❌ 反模式 - 未处理加载状态
Image {
    id: avatar
    source: userAvatarUrl
}

Text {
    // 图片可能还未加载
    text: avatar.sourceSize.width + "x" + avatar.sourceSize.height
}

// ✅ 解决方案 - 处理加载状态
Image {
    id: avatar
    source: userAvatarUrl
    asynchronous: true
    
    onStatusChanged: {
        if (status === Image.Ready) {
            console.log("Image loaded:", sourceSize.width, sourceSize.height)
        }
    }
}

Text {
    text: avatar.status === Image.Ready 
          ? avatar.sourceSize.width + "x" + avatar.sourceSize.height
          : "Loading..."
}
```

### 12.10 过度使用Repeater

**问题描述**: 对大量数据使用Repeater导致性能问题

```qml
// ❌ 反模式 - 大数据集使用Repeater
Column {
    Repeater {
        model: 10000  // 会创建10000个对象！
        delegate: Text { text: modelData }
    }
}

// ✅ 解决方案 - 使用ListView（虚拟化）
ListView {
    model: 10000
    delegate: Text { text: modelData }
    // ListView只创建可见区域的对象
}
```

### 12.11 不当使用Qt.include

**问题描述**: 使用已废弃的Qt.include

```qml
// ❌ 反模式 - 使用Qt.include（已废弃）
Item {
    Component.onCompleted: {
        Qt.include("utils.js")
    }
}

// ✅ 解决方案 - 使用import
import "utils.js" as Utils

Item {
    Component.onCompleted: {
        Utils.someFunction()
    }
}
```

### 12.12 魔法数字

**问题描述**: 代码中充斥未命名的常量

```qml
// ❌ 反模式 - 魔法数字
Rectangle {
    width: 280
    height: 150
    
    Rectangle {
        width: 32
        height: 32
        radius: 16
    }
    
    Timer {
        interval: 300
    }
}

// ✅ 解决方案 - 使用命名常量
Rectangle {
    id: root
    
    readonly property int defaultWidth: 280
    readonly property int defaultHeight: 150
    readonly property int iconSize: 32
    readonly property int iconRadius: iconSize / 2
    readonly property int animationDuration: 300
    
    width: defaultWidth
    height: defaultHeight
    
    Rectangle {
        width: root.iconSize
        height: root.iconSize
        radius: root.iconRadius
    }
    
    Timer {
        interval: root.animationDuration
    }
}
```

### 12.13 过度使用parent引用

**问题描述**: 过度依赖parent导致组件不可复用

```qml
// ❌ 反模式 - 强依赖parent
Rectangle {
    width: parent.width * 0.8
    height: parent.height * 0.5
    x: parent.width / 2 - width / 2
    y: parent.height / 2 - height / 2
    
    // 组件高度依赖特定的parent结构
}

// ✅ 解决方案 - 使用anchors或属性
Rectangle {
    anchors.centerIn: parent
    width: parent.width * 0.8
    height: parent.height * 0.5
}

// ✅ 更好的方案 - 暴露属性接口
Rectangle {
    property int preferredWidth: 200
    property int preferredHeight: 100
    
    width: preferredWidth
    height: preferredHeight
    
    // 使用时
    // MyComponent {
    //     preferredWidth: parent.width * 0.8
    // }
}
```

### 12.14 忘记处理边界情况

**问题描述**: 未考虑空值、零值等边界情况

```qml
// ❌ 反模式 - 未处理边界情况
Text {
    text: "Average: " + (total / count)  // count可能为0
}

ListView {
    model: dataModel
    delegate: Item {
        // 未检查modelData是否存在
        Text { text: modelData.name }
    }
}

// ✅ 解决方案 - 防御性编程
Text {
    text: count > 0 ? "Average: " + (total / count) : "No data"
}

ListView {
    model: dataModel
    delegate: Item {
        Text { 
            text: modelData && modelData.name ? modelData.name : "Unknown"
        }
    }
}
```

### 12.15 不必要的动态对象创建

**问题描述**: 频繁创建销毁对象导致性能问题

```qml
// ❌ 反模式 - 频繁创建销毁
Button {
    onClicked: {
        var component = Qt.createComponent("Dialog.qml")
        var dialog = component.createObject(parent) 
        dialog.open()
    }
}

// ✅ 解决方案 - 使用Loader复用
Loader {
    id: dialogLoader
    active: false
    sourceComponent: Dialog { }
}

Button {
    onClicked: {
        dialogLoader.active = true
        dialogLoader.item.open()
    }
}
```

---

## 十三、编码建议与最佳实践

### 13.1 性能相关建议

#### 13.1.1 时间考虑 - 保持60fps

**核心原则**: 努力维持60fps的刷新率，即每帧16ms的处理时间。

```qml
// ✅ 推荐 - 异步操作
Image {
    source: "large_image.jpg"
    asynchronous: true  // 避免阻塞主线程
}

Loader {
    asynchronous: true
    source: "ComplexComponent.qml"
}

// ❌ 避免 - 阻塞主线程
Component.onCompleted: {
    // 耗时操作会导致掉帧
    for (var i = 0; i < 100000; i++) {
        heavyCalculation()
    }
}

// ✅ 推荐 - 使用WorkerScript
WorkerScript {
    id: worker
    source: "heavyCalculation.js"
}
```

#### 13.1.2 使用事件驱动而非轮询

```qml
// ❌ 反模式 - 定时轮询
Timer {
    interval: 100
    repeat: true
    onTriggered: {
        // 每100ms检查状态
        if (dataModel.hasNewData()) {
            updateUI()
        }
    }
}

// ✅ 推荐 - 事件驱动
Connections {
    target: dataModel
    function onDataChanged() {
        updateUI()
    }
}
```

#### 13.1.3 避免CPU密集型渲染

某些QML元素会使用CPU渲染，应尽量避免：

```qml
// ⚠️ CPU密集型元素
Canvas {
    // Canvas使用CPU渲染，大量使用会影响性能
}

ShaderEffect {
    // 复杂的shader也可能影响性能
}

// ✅ 优先使用GPU加速的元素
Rectangle { }  // GPU渲染
Image { }      // GPU渲染
```

#### 13.1.4 合理使用多线程

```qml
// ✅ C++后端处理重计算
// C++ 端
class DataProcessor : public QObject {
    Q_OBJECT
public:
    Q_INVOKABLE void processDataAsync(const QVariantList &data) {
        QtConcurrent::run([this, data]() {
            auto result = heavyProcessing(data);
            emit processingComplete(result);
        });
    }
    
signals:
    void processingComplete(const QVariant &result);
};

// QML 端
Button {
    text: "Process"
    onClicked: {
        processor.processDataAsync(largeDataSet)
    }
}

Connections {
    target: processor
    function onProcessingComplete(result) {
        displayResult(result)
    }
}

// ✅ QML WorkerScript
WorkerScript {
    id: worker
    source: "calculator.js"
    
    onMessage: (messageObject) => {
        console.log("Result:", messageObject.result)
    }
}

Button {
    onClicked: worker.sendMessage({ data: inputData })
}
```

### 13.2 内存管理建议

#### 13.2.1 理解对象生命周期

```qml
Item {
    // ✅ 使用Component延迟创建
    Component {
        id: dialogComponent
        Dialog {
            // 对话框定义
        }
    }
    
    property var currentDialog: null
    
    function showDialog() {
        if (currentDialog) {
            currentDialog.destroy()  // 清理旧对象
        }
        currentDialog = dialogComponent.createObject(root)
        currentDialog.open()
    }
    
    // ✅ 确保销毁时清理
    Component.onDestruction: {
        if (currentDialog) {
            currentDialog.destroy()
        }
    }
}
```

#### 13.2.2 避免循环引用

```qml
// ❌ 危险 - 循环引用
Item {
    id: itemA
    property var reference: itemB
}

Item {
    id: itemB
    property var reference: itemA  // 循环引用！
}

// ✅ 推荐 - 单向引用或使用信号
Item {
    id: itemA
    signal dataChanged(var data)
}

Item {
    id: itemB
    Connections {
        target: itemA
        function onDataChanged(data) {
            // 处理数据
        }
    }
}
```

#### 13.2.3 及时释放资源

```qml
ListView {
    model: largeDataModel
    
    // ✅ 设置合理的缓存
    cacheBuffer: 500  // 不要设置过大
    
    delegate: Item {
        // ✅ 使用Loader按需加载
        Loader {
            active: model.needsComplexView
            sourceComponent: ComplexView { }
        }
        
        // ✅ 及时断开信号
        Component.onDestruction: {
            // 清理信号连接
        }
    }
}
```

### 13.3 数据绑定优化

#### 13.3.1 避免复杂表达式

```qml
// ❌ 不推荐 - 复杂绑定表达式
Rectangle {
    width: Math.max(
        parent.width * 0.8,
        calculateMinWidth() + getMargins() * 2
    ) + (isExpanded ? 100 : 0)
}

// ✅ 推荐 - 分解为多个属性
Rectangle {
    readonly property int baseWidth: parent.width * 0.8
    readonly property int minWidth: calculateMinWidth() + getMargins() * 2
    readonly property int expandedOffset: isExpanded ? 100 : 0
    
    width: Math.max(baseWidth, minWidth) + expandedOffset
}
```

#### 13.3.2 使用Binding对象控制绑定

​	有时我们需要绑定一个不是 QML 直接实例化的组件的属性，通常是一个 C++ 扩展的属性。在这种情况下，普通的绑定可能无法工作，而 QML 的 *Binding* 类型允许我们绑定任何值到任何属性上。

#####  绑定到无法访问的属性
​	一个 C++ 应用程序映射了一个叫 cppClass.enteredText 的属性到 QML，我们可以用 Binding 属性来更新 app.enteredText：

```qml
TextEdit {
   id: myTextField
   text: "Please type here..."
}
Binding {
   target: cppClass
   property: "enteredText"
   value: myTextField.text
}
```
当QML环境中TextEdit 被更新时，C++ 属性也将更新。

```qml
Rectangle {
    id: rect
    property bool useBinding: true
    
    // ✅ 可控的绑定
    Binding {
        target: rect
        property: "width"
        value: parent.width * 0.8
        when: rect.useBinding  // 条件控制绑定
    }
    
    function setCustomWidth(w) {
        useBinding = false
        width = w
    }
}
```

#### 13.3.3 避免绑定循环

```qml
// ❌ 危险 - 绑定循环
Item {
    width: height * 2
    height: width / 2  // 循环绑定！互相绑定会循环崩溃
}

// ✅ 正确 - 明确的数据流
Item {
    property int baseSize: 100
    width: baseSize * 2
    height: baseSize
}
```

### 13.4 列表和模型优化

#### 13.4.1 虚拟化大列表

```qml
// ✅ 使用ListView而非Repeater
ListView {
    model: 10000  // 大数据集
    
    // 只创建可见项
    delegate: ItemDelegate {
        required property int index
        required property var modelData
        
        text: modelData
        
        // ✅ 简单的委托设计
        width: ListView.view.width
        height: 40
    }
    
    // ✅ 重用项目
    reuseItems: true
    
    // ✅ 合理的缓存
    cacheBuffer: 200
}

// ❌ 避免 - 大数据集使用Repeater
Column {
    Repeater {
        model: 10000  // 会创建10000个对象！
        delegate: Text { text: modelData }
    }
}
```

#### 13.4.2 优化模型更新

```qml
// C++ 模型优化
class MyModel : public QAbstractListModel {
public:
    // ✅ 批量更新
    void updateMultipleItems(const QVector<int> &indices) {
        if (indices.isEmpty()) return;
        
        int minIndex = *std::min_element(indices.begin(), indices.end());
        int maxIndex = *std::max_element(indices.begin(), indices.end());
        
        emit dataChanged(index(minIndex), index(maxIndex));
    }
    
    // ❌ 避免 - 逐个更新
    void updateItemsOneByOne(const QVector<int> &indices) {
        for (int i : indices) {
            emit dataChanged(index(i), index(i));  // 多次信号
        }
    }
};
```

#### 13.4.3 使用Section优化分组列表

```qml
ListView {
    model: contactsModel
    
    // ✅ 使用section分组
    section.property: "firstLetter"
    section.criteria: ViewSection.FullString
    section.delegate: Component {
        Rectangle {
            width: ListView.view.width
            height: 30
            color: "#f0f0f0"
            
            Text {
                text: section
                font.bold: true
                anchors.centerIn: parent
            }
        }
    }
    
    delegate: ItemDelegate {
        text: model.name
    }
}
```

### 13.5 图像和资源优化

#### 13.5.1 图像加载策略

```qml
Image {
    source: "large_photo.jpg"
    
    // ✅ 异步加载
    asynchronous: true
    
    // ✅ 指定源尺寸减少内存
    sourceSize.width: 400
    sourceSize.height: 300
    
    // ✅ 平滑缩放
    smooth: true
    mipmap: true
    
    // ✅ 显示加载状态
    BusyIndicator {
        anchors.centerIn: parent
        running: parent.status === Image.Loading
    }
}

// ✅ 使用图像缓存
Image {
    source: "avatar.png"
    cache: true  // 启用缓存
}
```

#### 13.5.2 资源文件优化

```qml
// ✅ 使用qrc资源系统
Image {
    source: "qrc:/images/icon.png"  // 编译到可执行文件
}

// ✅ SVG图标
Image {
    source: "qrc:/icons/menu.svg"
    sourceSize.width: 24
    sourceSize.height: 24
}

// ⚠️ 注意资源文件大小
// qml.qrc
<RCC>
    <qresource prefix="/">
        <!-- 压缩图片 -->
        <file>images/icon_optimized.png</file>
        
        <!-- 使用webp格式 -->
        <file>images/photo.webp</file>
    </qresource>
</RCC>
```

### 13.6 状态和动画优化

#### 13.6.1 使用Behavior简化动画

```qml
Rectangle {
    id: box
    width: 100
    height: 100
    color: "blue"
    
    // ✅ 使用Behavior自动处理动画
    Behavior on width {
        NumberAnimation {
            duration: 300
            easing.type: Easing.InOutQuad
        }
    }
    
    Behavior on color {
        ColorAnimation { duration: 200 }
    }
    
    MouseArea {
        anchors.fill: parent
        onClicked: {
            // 简单赋值即可触发动画
            parent.width = 200
            parent.color = "red"
        }
    }
}
```

#### 13.6.2 避免过度动画

```qml
// ❌ 避免 - 过多并发动画
Item {
    // 50个元素同时动画可能导致性能问题
    Repeater {
        model: 50
        delegate: Rectangle {
            NumberAnimation on x { }
            NumberAnimation on y { }
            NumberAnimation on opacity { }
        }
    }
}

// ✅ 推荐 - 分批或简化动画
Item {
    SequentialAnimation {
        running: true
        
        // 分批动画
        ParallelAnimation {
            // 第一批10个
        }
        PauseAnimation { duration: 50 }
        ParallelAnimation {
            // 第二批10个
        }
    }
}
```

### 13.7 设计与逻辑分离

#### 13.7.1 使用.ui.qml文件

```qml
// MainForm.ui.qml - 纯UI定义
import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    width: 400
    height: 300
    
    // 暴露给逻辑层的接口
    property alias submitButton: submitBtn
    property alias inputField: input
    
    Column {
        spacing: 10
        anchors.centerIn: parent
        
        TextField {
            id: input
            placeholderText: "Enter text"
        }
        
        Button {
            id: submitBtn
            text: "Submit"
        }
    }
}

// Main.qml - 逻辑实现
import QtQuick

MainForm {
    submitButton.onClicked: {
        console.log("Input:", inputField.text)
        // 业务逻辑
    }
}
```

#### 13.7.2 使用ViewModel模式

```qml
// UserViewModel.qml
QtObject {
    id: viewModel
    
    // 数据
    property string userName: ""
    property bool isLoading: false
    property var userList: []
    
    // 业务逻辑
    signal loginRequested()
    signal userSelected(int userId)
    
    function login(username, password) {
        isLoading = true
        // 调用C++后端
        authManager.login(username, password)
    }
    
    function loadUsers() {
        userDataSource.fetchUsers()
    }
}

// UserView.qml
Item {
    UserViewModel {
        id: viewModel
    }
    
    Column {
        BusyIndicator {
            running: viewModel.isLoading
        }
        
        ListView {
            model: viewModel.userList
            delegate: UserDelegate {
                onClicked: viewModel.userSelected(model.id)
            }
        }
    }
}
```

### 13.8 跨平台开发建议

#### 13.8.1 处理不同DPI

```qml
// ✅ 使用相对单位
Rectangle {
    // 不要硬编码像素值
    width: Screen.width * 0.8
    height: Screen.height * 0.6
}

// ✅ 使用Qt.application.font，可以使用外挂的自定义字体
Text {
    font.pixelSize: Qt.application.font.pixelSize * 1.2
}

// ✅ 创建DPI感知的单元
// Units.qml (Singleton)
pragma Singleton
import QtQuick

QtObject {
    readonly property real dp: Screen.pixelDensity * 25.4 / 160
    
    function dpToPx(dp) {
        return dp * Screen.pixelDensity * 25.4 / 160
    }
}

// 使用
Rectangle {
    width: Units.dpToPx(200)
    height: Units.dpToPx(100)
}
```

#### 13.8.2 平台特定代码

```qml
import QtQuick

Rectangle {
    width: 400
    height: 300
    
    // ✅ 根据平台调整
    color: {
        if (Qt.platform.os === "android" || Qt.platform.os === "ios") {
            return "#FFFFFF"  // 移动端
        } else if (Qt.platform.os === "osx") {
            return "#F5F5F5"  // macOS
        } else {
            return "#E0E0E0"  // Windows/Linux
        }
    }
    
    // ✅ 平台特定行为
    MouseArea {
        anchors.fill: parent
        
        onClicked: {
            if (Qt.platform.os === "android") {
                // Android特定代码
                vibrate()
            }
        }
        
        // 桌面端支持右键
        acceptedButtons: Qt.platform.os === "android" 
                        ? Qt.LeftButton 
                        : Qt.LeftButton | Qt.RightButton
    }
}
```

### 13.9 调试和测试建议

#### 13.9.1 使用console调试

```qml
Item {
    Component.onCompleted: {
        // ✅ 结构化日志
        console.log("Component created:", objectName)
        console.debug("Debug info:", someValue)
        console.warn("Warning:", potentialIssue)
        console.error("Error:", errorMessage)
        
        // ✅ 打印对象信息
        console.log(JSON.stringify(dataObject, null, 2))
    }
    
    // ⚠️ 生产环境移除console
    // 使用条件编译或配置
    readonly property bool debugMode: false
    
    function log(message) {
        if (debugMode) {
            console.log(message)
        }
    }
}
```

#### 13.9.2 性能分析

```bash
# 启动QML Profiler
QML_PROFILER=1 ./myapp

# 使用qmlprofiler工具
qmlprofiler myapp

# 环境变量调试
export QT_LOGGING_RULES="qt.qml.binding.removal.info=true"
export QSG_RENDER_TIMING=1  # 显示渲染时间
```

#### 13.9.3 单元测试

```qml
// tst_MyComponent.qml
import QtQuick
import QtTest

TestCase {
    name: "MyComponentTests"
    
    function initTestCase() {
        // 测试初始化
    }
    
    function test_initialization() {
        var component = Qt.createComponent("MyComponent.qml")
        verify(component.status === Component.Ready)
        
        var object = component.createObject(null, {
            "width": 100,
            "height": 100
        })
        
        verify(object !== null)
        compare(object.width, 100)
        compare(object.height, 100)
        
        object.destroy()
    }
    
    function test_signal() {
        var component = Qt.createComponent("MyComponent.qml")
        var object = component.createObject(null)
        
        var spy = createTemporaryQmlObject(
            'import QtTest; SignalSpy {}',
            testCase
        )
        spy.target = object
        spy.signalName = "clicked"
        
        object.click()
        compare(spy.count, 1)
        
        object.destroy()
    }
}
```

### 13.10 代码组织建议

#### 13.10.1 组件化思维

```
// ✅ 推荐的组件结构
app/
├── qml/
│   ├── components/      # 通用组件
│   │   ├── buttons/
│   │   │   ├── PrimaryButton.qml
│   │   │   ├── SecondaryButton.qml
│   │   │   └── IconButton.qml
│   │   ├── cards/
│   │   └── inputs/
│   ├── pages/          # 页面组件
│   │   ├── HomePage.qml
│   │   └── SettingsPage.qml
│   ├── features/       # 功能模块
│   │   └── user/
│   │       ├── UserProfile.qml
│   │       └── UserViewModel.qml
│   └── Main.qml
```

#### 13.10.2 使用qmldir管理模块

```qml
// qmldir
module MyComponents

# 组件注册
Button 1.0 Button.qml
Card 1.0 Card.qml
TextField 1.0 TextField.qml

# 单例
singleton Theme 1.0 Theme.qml
singleton Config 1.0 Config.qml

# 内部组件
internal InternalHelper 1.0 InternalHelper.qml
```

```qml
// 使用模块
import MyComponents 1.0

Item {
    Button {
        text: "Click me"
        color: Theme.primaryColor
    }
    
    Card {
        // 使用自定义组件
    }
}
```

### 13.11 实战技巧总结

#### 📌 性能优化核心要点

1. **保持60fps**: 异步加载、避免阻塞主线程
2. **虚拟化列表**: 大数据用ListView，启用reuseItems
3. **延迟加载**: Loader + asynchronous
4. **避免CPU渲染**: 少用Canvas和复杂ShaderEffect
5. **事件驱动**: 信号槽代替定时轮询

#### 📌 内存管理要点

1. **及时销毁**: Component.onDestruction清理
2. **避免循环**: 单向引用或信号通信
3. **合理缓存**: ListView.cacheBuffer适度
4. **资源优化**: 图片压缩、指定sourceSize

#### 📌 代码质量要点

1. **职责分离**: UI (.ui.qml) + 逻辑 (.qml)
2. **组件化**: 小而专注的可复用组件
3. **类型安全**: 明确property类型，使用required
4. **防御编程**: 检查null、边界条件

#### 📌 开发效率要点

1. **使用工具**: qmlformat、qmllint、qmlprofiler
2. **单元测试**: TestCase覆盖关键逻辑
3. **文档化**: 注释清晰，API明确
4. **版本控制**: Git + 合理的.gitignore



---

## 十四、代码审查清单

### 14.1 结构与组织

#### ✅ 文件组织
- [ ] 文件命名符合PascalCase规范
- [ ] 目录结构清晰（components/pages/dialogs分离）
- [ ] 单个QML文件不超过500行
- [ ] 复杂组件已拆分为子组件
- [ ] import语句按类型分组排序

#### ✅ 代码结构
- [ ] 属性按照标准顺序排列（id → property → signal → function → 对象属性 → 子对象 → states → transitions）
- [ ] 使用属性分组（anchors/font等）
- [ ] 没有过深的嵌套（≤5层）
- [ ] 组件职责单一明确

### 14.2 命名规范

#### ✅ 标识符命名
- [ ] ID使用camelCase
- [ ] 属性使用camelCase
- [ ] 信号使用过去式（clicked, loaded, errorOccurred）
- [ ] 函数使用动词开头的camelCase
- [ ] 避免使用缩写和不明确的名称

#### ✅ 类型声明
- [ ] 所有property都明确指定类型
- [ ] 避免过度使用var类型
- [ ] required属性已标记
- [ ] readonly属性正确使用

### 14.3 性能优化

#### ✅ 列表优化
- [ ] 大数据集（>20项）使用ListView而非Repeater
- [ ] ListView启用了cacheBuffer
- [ ] ListView使用reuseItems（Qt 6.0+）
- [ ] 委托设计简洁高效
- [ ] 使用section优化分组列表

#### ✅ 加载优化
- [ ] 使用Loader延迟加载复杂组件
- [ ] Loader启用asynchronous
- [ ] Image启用asynchronous
- [ ] Image指定了sourceSize
- [ ] 合理使用缓存（cache属性）

#### ✅ 绑定优化
- [ ] 避免绑定到函数调用
- [ ] 复杂表达式分解为多个属性
- [ ] 没有循环绑定
- [ ] 使用事件驱动而非定时轮询

### 14.4 代码质量

#### ✅ 错误处理
- [ ] 所有异步操作都有错误处理
- [ ] 网络请求有超时和错误回调
- [ ] Image加载错误有fallback
- [ ] Loader加载失败有提示
- [ ] 输入验证完整

#### ✅ 内存管理
- [ ] 动态创建的对象有销毁机制
- [ ] 信号连接在不需要时断开
- [ ] 没有明显的循环引用
- [ ] Component.onDestruction清理资源

#### ✅ 可维护性
- [ ] 代码注释清晰（解释"为什么"）
- [ ] 文件头注释完整
- [ ] 复杂逻辑有注释说明
- [ ] 魔法数字用命名常量替代
- [ ] 硬编码值抽取到主题系统

### 14.5 安全性

#### ✅ 数据安全
- [ ] 敏感数据不在QML中明文存储
- [ ] 输入验证防止注入
- [ ] 网络请求使用HTTPS
- [ ] SSL错误不被忽略
- [ ] 权限检查完整

#### ✅ 用户输入
- [ ] TextField有适当的validator
- [ ] 输入长度有限制
- [ ] 特殊字符正确转义
- [ ] 文件路径验证安全

### 14.6 国际化

#### ✅ 翻译支持
- [ ] 所有用户可见文本使用qsTr()
- [ ] 带参数的文本使用.arg()
- [ ] 复数形式正确处理
- [ ] 日期时间使用本地化格式
- [ ] 数字使用本地化格式

#### ✅ 布局适配
- [ ] 支持RTL语言（LayoutMirroring）
- [ ] 文本容器有足够空间
- [ ] 不同语言下UI不会错乱

### 14.7 测试

#### ✅ 功能测试
- [ ] 关键功能有单元测试
- [ ] 边界条件已测试
- [ ] 异常情况已测试
- [ ] 不同平台已测试

#### ✅ 性能测试
- [ ] 使用qmlprofiler分析过性能
- [ ] 帧率保持60fps
- [ ] 内存使用合理
- [ ] 启动时间可接受

### 14.8 工具检查

#### ✅ 静态分析
- [ ] 通过qmllint检查（无警告）
- [ ] 使用qmlformat格式化
- [ ] C++代码通过编译器警告检查
- [ ] 没有console.log残留（生产环境）

#### ✅ 文档
- [ ] API文档完整
- [ ] 使用示例清晰
- [ ] README更新
- [ ] CHANGELOG记录

---

## 快速参考卡片

### 🎯 性能优化速查

| 场景 | 推荐做法 | 避免 |
|------|---------|------|
| 大列表 | ListView + reuseItems | Repeater |
| 复杂组件 | Loader + asynchronous | 直接嵌套 |
| 图片加载 | asynchronous + sourceSize | 同步加载大图 |
| 数据绑定 | 简单表达式 | 绑定到函数 |
| 定时任务 | 信号/事件驱动 | Timer轮询 |
| 重计算 | WorkerScript/C++ | 主线程阻塞 |

### 🔧 常用属性速查

```qml
// 布局
anchors.fill: parent
anchors.centerIn: parent
anchors { left: parent.left; right: parent.right; margins: 10 }

// 尺寸
implicitWidth: 200
implicitHeight: 100

// 外观
color: Theme.primaryColor
radius: Theme.borderRadius
opacity: 0.8

// 字体
font { family: Theme.fontFamily; pixelSize: 14; bold: true }

// 动画
Behavior on width { NumberAnimation { duration: 300 } }
```

### 📝 命名速查

```qml
// ID
id: submitButton        // camelCase
id: userListView

// 属性
property string userName    // camelCase
property bool isLoading
readonly property int count

// 信号
signal clicked()           // 过去式
signal dataLoaded()
signal errorOccurred(string message)

// 函数
function calculateTotal()  // 动词开头
function updateUI()
```

### 🚨 常见错误速查

| 错误类型 | 症状 | 解决方案 |
|---------|------|---------|
| 内存泄漏 | 内存持续增长 | 检查对象销毁、断开信号 |
| 性能低下 | 掉帧、卡顿 | 使用Profiler、优化绑定 |
| 循环依赖 | 属性值异常 | 重构数据流 |
| 布局错误 | UI显示异常 | 检查anchors/Layout |
| 加载失败 | 组件不显示 | 检查status、添加错误处理 |

---

## 推荐学习资源

### 官方资源
- **Qt 6.8文档**: https://doc.qt.io/qt-6/
- **QML Best Practices**: https://doc.qt.io/qt-6/qtquick-bestpractices.html
- **Qt Quick Examples**: https://doc.qt.io/qt-6/qtquick-codesamples.html
- **Qt Blog**: https://www.qt.io/blog

### 社区资源
- **KDAB博客**: https://www.kdab.com/category/blogs/
- **Qt Forum**: https://forum.qt.io/
- **Qt Wiki**: https://wiki.qt.io/

### 书籍推荐
- *Mastering Qt 6* - Guillaume Lazar - https://github.com/PacktPublishing/Mastering-Qt-6-Third-Edition
- *Qt 6 C++ GUI Programming Cookbook* - Lee Zhi Eng -https://github.com/PacktPublishing/QT6-C-GUI-Programming-Cookbook---Third-Edition-
- *QML Book* - https://qmlbook.github.io/

### 视频教程
- Qt官方YouTube频道 - https://www.youtube.com/@QtStudios/videos
- KDAB YouTube频道 - https://www.youtube.com/@KDABtv/videos

---

- ## 附录

  ### A. Qt 6.8.3 新特性应用

  #### A.1 QML类型系统改进

  ```cpp
  // 使用QML_ELEMENT简化注册
  class MyClass : public QObject {
      Q_OBJECT
      QML_ELEMENT
      QML_ADDED_IN_VERSION(1, 0)
      
  public:
      // ...
  };
  ```

  #### A.2 改进的属性绑定性能

  Qt 6.8优化了属性绑定引擎，减少了不必要的重新求值：

  ```qml
  Rectangle {
      // 绑定优化会自动检测依赖
      width: parent.width * 0.8
      height: width / 2  // 只在width变化时重新计算
  }
  ```

  #### A.3 QML Lint增强

  ```bash
  # Qt 6.8的qmllint提供更多检查
  qmllint --check-warnings Main.qml
  
  # 启用所有警告
  qmllint --Werror Main.qml
  ```

  ### B. 推荐工具

  #### B.1 代码质量工具

  - **qmllint**: 静态分析工具
    ```bash
    qmllint --check-warnings *.qml
    ```

  - **qmlformat**: 代码格式化
    ```bash
    qmlformat -i -n *.qml
    ```

  - **qmlprofiler**: 性能分析
    ```bash
    qmlprofiler --record output.qtd
    ```

  #### B.2 IDE推荐

  - **Qt Creator 14.0+**: 官方IDE，完整支持
  - **VS Code**: 使用Qt for Python扩展
  - **CLion**: 使用Qt插件

  #### B.3 版本控制

  **.gitignore示例**
  ```gitignore
  # Qt
  *.pro.user
  *.qmlc
  *.jsc
  .qmake.stash
  
  # Build
  build/
  debug/
  release/
  
  # IDE
  .vscode/
  .idea/
  ```

  ### C. 检查清单

  #### C.1 代码提交前

  - [ ] 所有QML文件通过 `qmllint --check-warnings` 检查
  - [ ] 使用 `qmlformat -i -n` 格式化代码
  - [ ] 组件命名符合PascalCase规范
  - [ ] 没有console.log残留（生产环境）
  - [ ] 性能关键路径已优化（使用Loader、ListView等）
  - [ ] 复杂组件已拆分（单文件不超过500行）
  - [ ] 添加了必要的注释（文件头、复杂逻辑）
  - [ ] 信号和属性命名清晰（camelCase）
  - [ ] 无循环依赖和内存泄漏
  - [ ] 处理了异步操作和边界情况

  #### C.2 性能检查

  - [ ] 列表使用ListView而非Repeater（数据量>20）
  - [ ] 图片启用异步加载
  - [ ] 复杂组件使用Loader延迟加载
  - [ ] 避免在绑定中调用函数
  - [ ] 使用缓存（cacheBuffer）优化ListView
  - [ ] 避免深度嵌套（≤5层）

  #### C.3 可维护性检查

  - [ ] 组件符合单一职责原则
  - [ ] 无硬编码尺寸和颜色（使用主题）
  - [ ] 属性有明确类型和默认值
  - [ ] 使用required标记必需属性
  - [ ] 代码可复用性好

  ### D. 常见问题FAQ

  #### Q1: 何时使用Item vs Rectangle?

  **A**: 当不需要绘制背景时使用Item，需要背景色/边框时使用Rectangle。Item更轻量。

  #### Q2: ListView vs Repeater如何选择?

  **A**: 
  - 数据量<20: 可用Repeater
  - 数据量>20: 必须用ListView（虚拟化）
  - 需要滚动: 必须用ListView

  #### Q3: 如何调试QML性能问题?

  **A**:
  ```bash
  # 启用QML性能日志
  export QML_PROFILER=1
  
  # 使用qmlprofiler
  qmlprofiler app
  ```

  #### Q4: Component.onCompleted vs Binding?

  **A**: 优先使用声明式Binding，onCompleted仅用于无法用绑定表达的逻辑（如调用API）。

  #### Q5: 如何避免import循环?

  **A**: 
  - 使用单例管理共享状态
  - 重构公共部分到独立模块
  - 使用Loader延迟加载

  ### E. 性能基准

  #### E.1 组件创建时间

  | 组件类型 | 创建时间 | 建议用法 |
  |---------|---------|---------|
  | Item | ~0.1ms | 轻量容器 |
  | Rectangle | ~0.2ms | 需要背景时 |
  | Image | ~2-10ms | 使用异步加载 |
  | ListView | ~0.5ms | 大列表必用 |
  | Loader | ~0.1ms | 延迟加载 |

  #### E.2 属性绑定性能

  ```qml
  // 快速（直接绑定）
  width: parent.width * 0.8
  
  // 慢（函数调用）
  width: calculateWidth()
  
  // 最慢（复杂表达式）
  width: someObject.prop1 + someObject.prop2 + calculateWidth()
  ```

  ---

  ## 参考资源

  ### 官方文档
  - [Qt 6.8 官方文档](https://doc.qt.io/qt-6/)
  - [QML编码约定](https://doc.qt.io/qt-6/qml-codingconventions.html)
  - [Qt Quick最佳实践](https://doc.qt.io/qt-6/qtquick-bestpractices.html)
  - [qmlformat工具文档](https://doc.qt.io/qt-6/qtqml-tool-qmlformat.html)

  ### 社区资源
  - [Qt Blog - QML Formatting](https://www.qt.io/blog/tag/qml)
  - [KDAB - QML性能技巧](https://www.kdab.com/category/blogs/)
  - [Qt Forum](https://forum.qt.io/)

  ### 编码规范参考
  - [Google C++ Style Guide](https://google.github.io/styleguide/cppguide.html)
  - [KDAB QML Coding Conventions](https://github.com/KDAB/kdabtv)

  ---

---

## 版本历史

- **v2.2** (2025-11-04): 
  - **新增第14章：代码审查清单**
    - 8大类检查项（结构/命名/性能/质量/安全/国际化/测试/工具）
    - 快速参考卡片
    - 常见错误速查表
  - 新增推荐学习资源

- **v2.1** (2025-11-04): 
  - **新增第13章：编码建议与最佳实践**（11个主题）
    - 性能相关建议（60fps、事件驱动、多线程）
    - 内存管理建议（生命周期、循环引用）
    - 数据绑定优化
    - 列表和模型优化
    - 图像和资源优化
    - 状态和动画优化
    - 设计与逻辑分离
    - 跨平台开发建议
    - 调试和测试建议
    - 代码组织建议
    - 实战技巧总结
  - 补充了60+实用代码示例
  - 增加了性能基准和优化要点
  
- **v2.0** (2025-11-04): 
  - 增加qmlformat工具使用指南
  - 新增常见反模式与陷阱章节（15个典型案例）
  - 完善性能优化建议
  - 增加分号使用规范
  - 补充CI/CD集成示例
  - 新增检查清单和FAQ
  
- **v1.0** (2025-11-04): 初始版本，基于Qt 6.8.3
