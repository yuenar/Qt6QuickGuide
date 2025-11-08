cmake_minimum_required(VERSION 3.16)

project(Chapter15SceneGraph VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

qt_standard_project_setup()

# 自定义场景图节点示例
qt_add_executable(SceneGraphExample
    scene_graph_example.cpp
    fastrectitem.h
    fastrectitem.cpp
)

qt_add_qml_module(SceneGraphExample
    URI SceneGraphExample
    VERSION 1.0
    QML_FILES SceneGraphExample.qml
)

target_link_libraries(SceneGraphExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 场景图渲染循环演示
qt_add_executable(RenderLoopDemo
    render_loop_demo.cpp
    customrenderitem.h
    customrenderitem.cpp
)

qt_add_qml_module(RenderLoopDemo
    URI RenderLoopDemo
    VERSION 1.0
    QML_FILES RenderLoopDemo.qml
)

target_link_libraries(RenderLoopDemo PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 高性能自定义组件示例
qt_add_executable(PerformanceItemExample
    performance_item_example.cpp
    performanceitem.h
    performanceitem.cpp
)

qt_add_qml_module(PerformanceItemExample
    URI PerformanceItemExample
    VERSION 1.0
    QML_FILES PerformanceItemExample.qml
)

target_link_libraries(PerformanceItemExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 设置可执行文件属性
set_target_properties(SceneGraphExample RenderLoopDemo PerformanceItemExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)