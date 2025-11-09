#include "ExecutableFinder.h"
#include <QDir>
#include <QFileInfo>
#include <QCoreApplication>
#include <QProcess>
#include <QDebug>
#include <QStandardPaths>

ExecutableFinder::ExecutableFinder(QObject *parent)
    : QObject(parent)
{
    m_binDirectory = getBinDirectory();
    m_executableList = scanForExecutables();
}

QString ExecutableFinder::getBinDirectory()
{
    // 获取应用程序所在目录
    QString appDir = QCoreApplication::applicationDirPath();
    
    // 检查是否在build目录中，如果是则查找bin目录
    QDir dir(appDir);
    
    // 尝试查找bin目录
    if (dir.exists("bin")) {
        return dir.absoluteFilePath("bin");
    }
    
    // 如果在build目录中，尝试向上查找
    if (appDir.contains("build")) {
        dir.cdUp(); // 回到项目根目录
        if (dir.exists("bin")) {
            return dir.absoluteFilePath("bin");
        }
    }
    
    // 默认返回当前目录
    return appDir;
}

QStringList ExecutableFinder::scanForExecutables()
{
    QStringList executables;
    QDir binDir(m_binDirectory);
    
    if (!binDir.exists()) {
        qWarning() << "Bin directory does not exist:" << m_binDirectory;
        return executables;
    }
    
    // 获取所有可执行文件
    QStringList filters;
#ifdef Q_OS_WIN
    filters << "*.exe";
#elif defined(Q_OS_MAC)
    // 在 macOS 上，查找 .app 包
    filters << "*.app";
#else
    filters << "*";
#endif
    
#ifdef Q_OS_MAC
    // 在 macOS 上查找 .app 包
    QFileInfoList appDirs = binDir.entryInfoList(filters, QDir::Dirs | QDir::NoDotAndDotDot);
    
    for (const QFileInfo &appDir : appDirs) {
        QString appName = appDir.baseName(); // 去掉 .app 后缀
        // 排除主程序本身
        if (appName != "QtQuickGuideMain") {
            executables.append(appDir.absoluteFilePath());
            qDebug() << "Found executable:" << appDir.absoluteFilePath();
        }
    }
#else
    QFileInfoList files = binDir.entryInfoList(filters, QDir::Files | QDir::Executable);
    
    for (const QFileInfo &fileInfo : files) {
        // 排除主程序本身
        if (fileInfo.baseName() != "QtQuickGuideMain") {
            executables.append(fileInfo.absoluteFilePath());
            qDebug() << "Found executable:" << fileInfo.absoluteFilePath();
        }
    }
#endif
    
    return executables;
}

QString ExecutableFinder::mapChapterToExecutable(const QString &chapterPath)
{
    // 章节到可执行文件的映射
    QMap<QString, QStringList> chapterMapping = {
        {"chapter03", {"RectangleExample", "TextExample", "ImageExample", "ItemExample", "MouseAreaExample", "LoaderExample"}},
        {"chapter04", {"ColumnExample", "RowExample", "GridExample", "FlowExample", "AnchorExample", "LayoutExample"}},
        {"chapter05", {"MouseEventExample", "KeyboardExample", "TextInputExample", "TextEditExample", "DragDropExample"}},
        {"chapter06", {"ModelExample", "ListViewExample", "GridViewExample", "PathViewExample", "RepeaterExample","TableViewExample"}},
        {"chapter07", {"AnimationExample"}},
        {"chapter08", {"StateExample"}},
        {"chapter09", {"CustomButtonExample", "CustomCardExample", "CustomDialogExample"}},
        {"chapter10", {"ButtonExample", "CheckBoxExample", "SliderExample", "SpinBoxExample", "TextFieldExample", "ScrollViewExample", "ButtonControlsExample", "InputControlsExample"}},
        {"chapter11", {"PropertyBindingExample", "PropertyGroupExample", "PropertySople", "CustomPropertiesExample", "AttachedPropertiesExample"}},
        {"chapter12", {"JavaScriptExample", "CppIntegrationExample", "WorkerScriptExample"}},
        {"chapter13", {"CanvasDrawingExample", "CanvasAnimationExample", "CanvasAdvancedExample"}},
        {"chapter14", {"MusicPlayer"}},
        {"chapter15", {"SceneGraphExample", "PerformanceItemExample", "RenderLoopDemo"}},
        {"chapter16", {"BindingOptimization", "ListViewOptimization", "ObjectPoolExample", "PerformanceProfiler"}},
        {"chapter17", {"BlurEffects", "ShaderEffects", "ParticleSystem", "ThreeDEffects", "Transform3D", "LayerEffects", "LayerBlending"}},
        {"chapter18", {"MVVMExample", "SingletonExample", "AsyncExample", "I18nExample", "TodoApp"}},
        {"chapter19", {"rhitextureitem","Qt6MediaPlayer"}}
    };
    
    if (!chapterMapping.contains(chapterPath)) {
        return QString();
    }
    
    // 查找第一个存在的可执行文件
    QStringList possibleNames = chapterMapping[chapterPath];
    for (const QString &name : possibleNames) {
        for (const QString &execPath : m_executableList) {
            QFileInfo fileInfo(execPath);
            QString baseName = fileInfo.baseName();
            
#ifdef Q_OS_MAC
            // 在 macOS 上，去掉 .app 后缀
            if (baseName.endsWith(".app")) {
                baseName = baseName.left(baseName.length() - 4);
            }
#endif
            
            if (baseName == name) {
                return execPath;
            }
        }
    }
    
    return QString();
}

QString ExecutableFinder::findExecutableForChapter(const QString &chapterPath)
{
    QString execPath = mapChapterToExecutable(chapterPath);
    if (!execPath.isEmpty()) {
        qDebug() << "Found executable for" << chapterPath << ":" << execPath;
    } else {
        qDebug() << "No executable found for" << chapterPath;
    }
    return execPath;
}

QStringList ExecutableFinder::getAllExecutables()
{
    return m_executableList;
}

QStringList ExecutableFinder::getExecutablesForChapter(const QString &chapterPath)
{
    QStringList chapterExecutables;
    
    // 章节到可执行文件的映射
    QMap<QString, QStringList> chapterMapping = {
        {"chapter03", {"RectangleExample", "TextExample", "ImageExample", "ItemExample", "MouseAreaExample", "LoaderExample"}},
        {"chapter04", {"ColumnExample", "RowExample", "GridExample", "FlowExample", "AnchorExample", "LayoutExample"}},
        {"chapter05", {"MouseEventExample", "KeyboardExample", "TextInputExample", "TextEditExample", "DragDropExample"}},
        {"chapter06", {"ModelExample", "ListViewExample", "GridViewExample", "PathViewExample", "RepeaterExample","TableViewExample"}},
        {"chapter07", {"AnimationExample"}},
        {"chapter08", {"StateExample"}},
        {"chapter09", {"CustomButtonExample", "CustomCardExample", "CustomDialogExample"}},
        {"chapter10", {"ButtonExample", "CheckBoxExample", "SliderExample", "SpinBoxExample", "TextFieldExample", "ScrollViewExample", "ButtonControlsExample", "InputControlsExample"}},
        {"chapter11", {"PropertyBindingExample", "PropertyGroupExample", "PropertySourceExample", "CustomPropertiesExample", "AttachedPropertiesExample"}},
        {"chapter12", {"JavaScriptExample", "CppIntegrationExample", "WorkerScriptExample"}},
        {"chapter13", {"CanvasDrawingExample", "CanvasAnimationExample", "CanvasAdvancedExample"}},
        {"chapter14", {"MusicPlayer"}},
        {"chapter15", {"SceneGraphExample", "PerformanceItemExample", "RenderLoopDemo"}},
        {"chapter16", {"BindingOptimization", "ListViewOptimization", "ObjectPoolExample", "PerformanceProfiler"}},
        {"chapter17", {"BlurEffects", "ShaderEffects", "ParticleSystem", "ThreeDEffects", "Transform3D", "LayerEffects", "LayerBlending"}},
        {"chapter18", {"MVVMExample", "SingletonExample", "AsyncExample", "I18nExample", "TodoApp"}},
        {"chapter19", {"rhitextureitem","Qt6MediaPlayer"}}
    };
    
    if (!chapterMapping.contains(chapterPath)) {
        return chapterExecutables;
    }
    
    // 查找所有存在的可执行文件
    QStringList possibleNames = chapterMapping[chapterPath];
    for (const QString &name : possibleNames) {
        for (const QString &execPath : m_executableList) {
            QFileInfo fileInfo(execPath);
            QString baseName = fileInfo.baseName();
            
#ifdef Q_OS_MAC
            // 在 macOS 上，去掉 .app 后缀
            if (baseName.endsWith(".app")) {
                baseName = baseName.left(baseName.length() - 4);
            }
#endif
            
            if (baseName == name) {
                chapterExecutables.append(execPath);
                break;
            }
        }
    }
    
    qDebug() << "Found" << chapterExecutables.size() << "executables for" << chapterPath << ":" << chapterExecutables;
    return chapterExecutables;
}

QString ExecutableFinder::getExecutableDisplayName(const QString &executablePath)
{
    if (executablePath.isEmpty()) {
        return QString();
    }
    
    QFileInfo fileInfo(executablePath);
    QString baseName = fileInfo.baseName();
    
#ifdef Q_OS_MAC
    // 在 macOS 上，去掉 .app 后缀
    if (baseName.endsWith(".app")) {
        baseName = baseName.left(baseName.length() - 4);
    }
#endif
    
    // 将驼峰命名转换为更友好的显示名称
    QString displayName = baseName;
    
    // 在大写字母前添加空格
    for (int i = 1; i < displayName.length(); ++i) {
        if (displayName[i].isUpper() && displayName[i-1].isLower()) {
            displayName.insert(i, ' ');
            ++i; // 跳过刚插入的空格
        }
    }
    
    // 特殊名称映射
    QMap<QString, QString> nameMapping = {
        {"RectangleExample", "矩形示例"},
        {"TextExample", "文本示例"},
        {"ImageExample", "图像示例"},
        {"ItemExample", "基础项示例"},
        {"MouseAreaExample", "鼠标区域示例"},
        {"LoaderExample", "加载器示例"},
        {"ColumnExample", "列布局示例"},
        {"RowExample", "行布局示例"},
        {"GridExample", "网格布局示例"},
        {"FlowExample", "流式布局示例"},
        {"AnchorExample", "锚点布局示例"},
        {"LayoutExample", "综合布局示例"},
        {"MouseEventExample", "鼠标事件示例"},
        {"KeyboardExample", "键盘事件示例"},
        {"TextInputExample", "文本输入示例"},
        {"TextEditExample", "文本编辑示例"},
        {"DragDropExample", "拖拽示例"},
        {"ModelExample", "模型示例"},
        {"ListViewExample", "列表视图示例"},
        {"GridViewExample", "网格视图示例"},
        {"PathViewExample", "路径视图示例"},
        {"RepeaterExample", "重复器示例"},
        {"TableViewExample", "表格示例"},
        {"AnimationExample", "动画系统示例"},
        {"StateExample", "状态转换示例"},
        {"CustomButtonExample", "自定义按钮示例"},
        {"CustomCardExample", "自定义卡片示例"},
        {"CustomDialogExample", "自定义对话框示例"},
        {"ButtonExample", "按钮示例"},
        {"CheckBoxExample", "复选框示例"},
        {"SliderExample", "滑块示例"},
        {"SpinBoxExample", "数字框示例"},
        {"TextFieldExample", "文本字段示例"},
        {"ScrollViewExample", "滚动视图示例"},
        {"ButtonControlsExample", "按钮控件示例"},
        {"InputControlsExample", "输入控件示例"},
        {"PropertyBindingExample", "属性绑定示例"},
        {"PropertyGroupExample", "属性组示例"},
        {"PropertySourceExample", "属性源示例"},
        {"CustomPropertiesExample", "自定义属性示例"},
        {"AttachedPropertiesExample", "附加属性示例"},
        {"JavaScriptExample", "JavaScript示例"},
        {"CppIntegrationExample", "C++集成示例"},
        {"WorkerScriptExample", "工作脚本示例"},
        {"CanvasDrawingExample", "Canvas绘图示例"},
        {"CanvasAnimationExample", "Canvas动画示例"},
        {"CanvasAdvancedExample", "Canvas高级示例"},
        {"MusicPlayer", "音乐播放器示例"},
        {"SceneGraphExample", "场景图示例"},
        {"PerformanceItemExample", "性能项示例"},
        {"RenderLoopDemo", "渲染循环演示"},
        {"BindingOptimization", "绑定优化示例"},
        {"ListViewOptimization", "列表视图优化示例"},
        {"ObjectPoolExample", "对象池示例"},
        {"PerformanceProfiler", "性能分析器"},
        {"AdvancedRenderingExample", "高级渲染示例"},
        {"MVVMExample", "MVVM架构示例"},
        {"SingletonExample", "单例模式示例"},
        {"AsyncExample", "异步编程示例"},
        {"I18nExample", "国际化示例"},
        {"TodoApp", "待办事项示例"},
        {"Qt6MediaPlayer", "Qt6播放器示例"},
        {"rhitextureitem", "RHI纹理渲染示例"}
    };
    
    if (nameMapping.contains(baseName)) {
        return nameMapping[baseName];
    }
    
    return displayName;
}

bool ExecutableFinder::launchExecutable(const QString &executablePath)
{
    if (executablePath.isEmpty()) {
        qWarning() << "Empty executable path";
        return false;
    }
    
    QFileInfo fileInfo(executablePath);
    if (!fileInfo.exists()) {
        qWarning() << "Executable does not exist:" << executablePath;
        return false;
    }
    
    qDebug() << "Launching executable:" << executablePath;
    
#ifdef Q_OS_MAC
    // 在 macOS 上，使用 open 命令启动 .app 包
    if (executablePath.endsWith(".app")) {
        QStringList arguments;
        arguments << executablePath;
        bool success = QProcess::startDetached("open", arguments);
        
        if (success) {
            qDebug() << "Successfully launched:" << executablePath;
        } else {
            qWarning() << "Failed to launch:" << executablePath;
        }
        
        return success;
    }
#endif
    
    // 对于其他平台或非 .app 文件，使用原来的方法
    if (!fileInfo.isExecutable()) {
        qWarning() << "File is not executable:" << executablePath;
        return false;
    }
    
    // 使用QProcess::startDetached启动独立进程
    bool success = QProcess::startDetached(executablePath, QStringList(), fileInfo.absolutePath());
    
    if (success) {
        qDebug() << "Successfully launched:" << executablePath;
    } else {
        qWarning() << "Failed to launch:" << executablePath;
    }
    
    return success;
}
