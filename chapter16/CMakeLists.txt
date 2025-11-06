# 第16章：性能优化与最佳实践
cmake_minimum_required(VERSION 3.16)

project(Chapter16Performance VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

qt_standard_project_setup()

# 性能分析工具示例
qt_add_executable(performance_profiler
    performance_profiler.cpp
    performancemonitor.h
    performancemonitor.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(performance_profiler
    URI Chapter16.Profiler
    VERSION 1.0
    QML_FILES
        PerformanceProfiler.qml
)

target_link_libraries(performance_profiler PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 属性绑定优化示例
qt_add_executable(binding_optimization
    binding_optimization.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(binding_optimization
    URI Chapter16.Binding
    VERSION 1.0
    QML_FILES
        BindingOptimization.qml
        OptimizedComponent.qml
        UnoptimizedComponent.qml
)

target_link_libraries(binding_optimization PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# ListView优化示例
qt_add_executable(listview_optimization
    listview_optimization.cpp
    optimizedmodel.h
    optimizedmodel.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(listview_optimization
    URI Chapter16.ListView
    VERSION 1.0
    QML_FILES
        ListViewOptimization.qml
        OptimizedDelegate.qml
)

target_link_libraries(listview_optimization PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 对象池模式示例
qt_add_executable(object_pool_example
    object_pool_example.cpp
    objectpool.h
    objectpool.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(object_pool_example
    URI Chapter16.ObjectPool
    VERSION 1.0
    QML_FILES
        ObjectPoolExample.qml
)

target_link_libraries(object_pool_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

qt_finalize_executable(performance_profiler)
qt_finalize_executable(binding_optimization)
qt_finalize_executable(listview_optimization)
qt_finalize_executable(object_pool_example)