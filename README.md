# Qt6 Quick  学习指南

> 基于Qt 6的完整Qt6 Quick开发教程与实践项目

## 项目概述

本项目是一个系统性的Qt6 Quick学习资源，包含从基础语法到高级渲染技术的完整教程。每个章节都配有可运行的示例代码，帮助开发者快速掌握Qt6 Quick开发技能。

## 目录结构

```
QtQuick6Guide/
├── docs/                           # 完整教程文档
│   ├── Qt6Quick完整编程指南.pdf      # 详细教程(15000+行)
│   └── QtQuick编码规范.pdf          # 编码规范与最佳实践
├── chapter03/                      # 基础可视元素
├── chapter04/                      # 定位器和布局
├── chapter05/                      # 用户输入处理
├── chapter06/                      # 模型视图与委托
├── chapter07/                      # 动画系统
├── chapter08/                      # 状态和转换
├── chapter09/                      # 自定义组件
├── chapter10/                      # Qt Quick Controls
├── chapter11/                      # 数据绑定与属性
├── chapter12/                      # JavaScript集成
├── chapter13/                      # Canvas画布
├── chapter14/                      # 实战项目(音乐播放器)
├── chapter15/                      # 场景图机制
├── chapter16/                      # 性能优化
├── chapter17/                      # 高级渲染技术
├── chapter18/                      # 架构设计与工程实践
└── chapter19/                      # RHI渲染与Qt6多媒体
```
## 运行画面

![alt text](image.png)

 - 左侧是章节导航，右侧是章节内容概要展示各章节专门的README含截图，详细教程参考《Qt6Quick完整编程指南.pdf》。

## 核心特性

### 📚 系统性学习路径
- **基础入门**: 从QML语法到基本组件使用
- **进阶技能**: 动画、状态管理、自定义组件
- **高级技术**: 场景图、RHI渲染、性能优化
- **工程实践**: 架构设计、编码规范、项目实战

### 🛠 实用示例代码
- 每章节包含多个可运行示例
- 涵盖常见开发场景和最佳实践
- 提供完整的CMake构建配置
- 支持Qt 6.9.1及以上版本(Qt6.8版本还不支持rhitextureitem项目)

### 📖 详细文档说明
- 15000+行详细教程文档
- 完整的编码规范指南
- 每个技术点都有代码示例
- 包含性能优化和调试技巧

## 技术栈

- **Qt版本**: Qt 6.9.1
- **语言**: QML + JavaScript + C++
- **构建系统**: CMake
- **渲染技术**: Scene Graph + RHI
- **架构模式**: MVVM

## 快速开始

### 环境要求
- Qt 6.9.1或更高版本
- CMake 3.16+
- C++17编译器

### 构建运行
```bash
# 克隆项目
git clone https://github.com/yuenar/Qt6QuickGuide.git
cd Qt6QuickGuide

# 构建项目
mkdir build && cd build
cmake ..
cmake --build .

# 运行示例
./QtQuickGuideMain
```

### 学习建议
1. **按章节顺序学习**: 从chapter03开始，逐步深入
2. **动手实践**: 运行每个示例，修改参数观察效果
3. **参考文档**: 结合docs目录下的详细教程
4. **编码规范**: 遵循QtQuick编码规范.md中的最佳实践

## 章节重点

| 章节 | 核心内容 | 适用场景 |
|------|----------|----------|
| 03-06 | 基础组件与布局 | UI界面开发基础 |
| 07-08 | 动画与状态 | 交互效果实现 |
| 09-10 | 组件与控件 | 可复用组件开发 |
| 11-12 | 数据绑定与JS | 业务逻辑处理 |
| 13 | Canvas绘图 | 自定义图形绘制 |
| 14 | 实战项目 | 完整应用开发 |
| 15-16 | 性能优化 | 高性能应用 |
| 17-19 | 高级渲染、单元测试 | 复杂视觉效果 |

## 编码规范

项目严格遵循Qt官方编码规范，包括：
- **文件组织**: 模块化目录结构
- **命名规范**: camelCase属性，PascalCase组件
- **代码风格**: 4空格缩进，K&R大括号风格
- **性能优化**: 绑定优化、ListView虚拟化
- **最佳实践**: 组件封装、错误处理、内存管理

## 项目目标

本项目致力于提升中国开发者学习Qt6 Quick的能力，通过系统性的教程和丰富的实践案例，帮助开发者快速掌握现代Qt6 Quick开发技能。

## 贡献指南

欢迎提交Issue和Pull Request来改进项目：
- 报告Bug或提出改进建议
- 补充示例代码或文档
- 分享使用经验和最佳实践

## 维护者

- **维护者**: yuenar2@gmail.com
- **项目地址**: https://github.com/yuenar/Qt6QuickGuide

## 许可证

本项目采用BSD 3-Clause许可证，详见[LICENSE](LICENSE)文件。

## 相关资源

- [Qt官方文档](https://doc.qt.io/qt-6/)
- [QML语言参考](https://doc.qt.io/qt-6/qmlreference.html)
- [Qt Quick Controls](https://doc.qt.io/qt-6/qtquickcontrols-index.html)

---

**开始你的Qt Quick 6学习之旅吧！** 🚀
