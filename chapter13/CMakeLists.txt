cmake_minimum_required(VERSION 3.16)

project(Chapter13Canvas VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Canvas Drawing 示例
qt_add_executable(CanvasDrawingExample
    canvas_drawing_example.cpp
)

qt_add_qml_module(CanvasDrawingExample
    URI CanvasDrawingExample
    VERSION 1.0
    QML_FILES CanvasDrawingExample.qml
    ShapesDrawingPage.qml
    EffectsDrawingPage.qml
    BasicDrawingPage.qml
)

target_link_libraries(CanvasDrawingExample PRIVATE Qt6::Core Qt6::Quick)

# Canvas Animation 示例
qt_add_executable(CanvasAnimationExample
    canvas_animation_example.cpp
)

qt_add_qml_module(CanvasAnimationExample
    URI CanvasAnimationExample
    VERSION 1.0
    QML_FILES CanvasAnimationExample.qml
)

target_link_libraries(CanvasAnimationExample PRIVATE Qt6::Core Qt6::Quick)

# Canvas Advanced 示例
qt_add_executable(CanvasAdvancedExample
    canvas_advanced_example.cpp
)

qt_add_qml_module(CanvasAdvancedExample
    URI CanvasAdvancedExample
    VERSION 1.0
    QML_FILES CanvasAdvancedExample.qml
)

target_link_libraries(CanvasAdvancedExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(CanvasDrawingExample CanvasAnimationExample CanvasAdvancedExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)
