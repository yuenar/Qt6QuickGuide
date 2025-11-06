cmake_minimum_required(VERSION 3.16)

project(Chapter13Canvas VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Canvas Drawing 示例
qt_add_executable(CanvasDrawingExample
    canvas_drawing_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CanvasDrawingExample
    URI Chapter13.CanvasDrawing
    VERSION 1.0
    QML_FILES
        CanvasDrawingExample.qml
)

target_link_libraries(CanvasDrawingExample PRIVATE Qt6::Core Qt6::Quick)

# Canvas Animation 示例
qt_add_executable(CanvasAnimationExample
    canvas_animation_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CanvasAnimationExample
    URI Chapter13.CanvasAnimation
    VERSION 1.0
    QML_FILES
        CanvasAnimationExample.qml
)

target_link_libraries(CanvasAnimationExample PRIVATE Qt6::Core Qt6::Quick)

# Canvas Advanced 示例
qt_add_executable(CanvasAdvancedExample
    canvas_advanced_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CanvasAdvancedExample
    URI Chapter13.CanvasAdvanced
    VERSION 1.0
    QML_FILES
        CanvasAdvancedExample.qml
)

target_link_libraries(CanvasAdvancedExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(CanvasDrawingExample)
qt_finalize_executable(CanvasAnimationExample)
qt_finalize_executable(CanvasAdvancedExample)