# 第15章：Qt Quick 场景图 (Scene Graph) 机制
cmake_minimum_required(VERSION 3.16)

project(Chapter15SceneGraph VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

qt_standard_project_setup()

# 自定义场景图节点示例
qt_add_executable(scene_graph_example
    scene_graph_example.cpp
    fastrectitem.h
    fastrectitem.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(scene_graph_example
    URI Chapter15.SceneGraph
    VERSION 1.0
    QML_FILES
        SceneGraphExample.qml
)

target_link_libraries(scene_graph_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 场景图渲染循环演示
qt_add_executable(render_loop_demo
    render_loop_demo.cpp
    customrenderitem.h
    customrenderitem.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(render_loop_demo
    URI Chapter15.RenderLoop
    VERSION 1.0
    QML_FILES
        RenderLoopDemo.qml
)

target_link_libraries(render_loop_demo PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 高性能自定义组件示例
qt_add_executable(performance_item_example
    performance_item_example.cpp
    performanceitem.h
    performanceitem.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(performance_item_example
    URI Chapter15.Performance
    VERSION 1.0
    QML_FILES
        PerformanceItemExample.qml
)

target_link_libraries(performance_item_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

qt_finalize_executable(scene_graph_example)
qt_finalize_executable(render_loop_demo)
qt_finalize_executable(performance_item_example)