cmake_minimum_required(VERSION 3.16)

project(Chapter16Performance VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

qt_standard_project_setup()

# 性能分析工具示例
qt_add_executable(PerformanceProfiler
    performance_profiler.cpp
    performancemonitor.h
    performancemonitor.cpp
)

qt_add_qml_module(PerformanceProfiler
    URI PerformanceProfiler
    VERSION 1.0
    QML_FILES PerformanceProfiler.qml
)

target_link_libraries(PerformanceProfiler PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 属性绑定优化示例
qt_add_executable(BindingOptimization
    binding_optimization.cpp
)

qt_add_qml_module(BindingOptimization
    URI BindingOptimization
    VERSION 1.0
    QML_FILES BindingOptimization.qml OptimizedComponent.qml UnoptimizedComponent.qml
)

target_link_libraries(BindingOptimization PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# ListView优化示例
qt_add_executable(ListViewOptimization
    listview_optimization.cpp
    optimizedmodel.h
    optimizedmodel.cpp
)

qt_add_qml_module(ListViewOptimization
    URI ListViewOptimization
    VERSION 1.0
    QML_FILES ListViewOptimization.qml OptimizedDelegate.qml
)

target_link_libraries(ListViewOptimization PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 对象池模式示例
qt_add_executable(ObjectPoolExample
    object_pool_example.cpp
    objectpool.h
    objectpool.cpp
)

qt_add_qml_module(ObjectPoolExample
    URI ObjectPoolExample
    VERSION 1.0
    QML_FILES ObjectPoolExample.qml
)

target_link_libraries(ObjectPoolExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 设置可执行文件属性
set_target_properties(PerformanceProfiler BindingOptimization ListViewOptimization ObjectPoolExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)