cmake_minimum_required(VERSION 3.16)

project(Chapter03BasicVisual VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Item 示例
qt_add_executable(ItemExample
    item_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ItemExample
    URI Chapter03.Item
    VERSION 1.0
    QML_FILES
        ItemExample.qml
)

target_link_libraries(ItemExample PRIVATE Qt6::Core Qt6::Quick)

# Rectangle 示例
qt_add_executable(RectangleExample
    rectangle_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(RectangleExample
    URI Chapter03.Rectangle
    VERSION 1.0
    QML_FILES
        RectangleExample.qml
)

target_link_libraries(RectangleExample PRIVATE Qt6::Core Qt6::Quick)

# Text 示例
qt_add_executable(TextExample
    text_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(TextExample
    URI Chapter03.Text
    VERSION 1.0
    QML_FILES
        TextExample.qml
)

target_link_libraries(TextExample PRIVATE Qt6::Core Qt6::Quick)

# Image 示例
qt_add_executable(ImageExample
    image_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ImageExample
    URI Chapter03.Image
    VERSION 1.0
    QML_FILES
        ImageExample.qml
)

target_link_libraries(ImageExample PRIVATE Qt6::Core Qt6::Quick)

# MouseArea 示例
qt_add_executable(MouseAreaExample
    mousearea_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(MouseAreaExample
    URI Chapter03.MouseArea
    VERSION 1.0
    QML_FILES
        MouseAreaExample.qml
)

target_link_libraries(MouseAreaExample PRIVATE Qt6::Core Qt6::Quick)

# Loader 示例
qt_add_executable(LoaderExample
    loader_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(LoaderExample
    URI Chapter03.Loader
    VERSION 1.0
    QML_FILES
        LoaderExample.qml
        Component1.qml
        Component2.qml
)

target_link_libraries(LoaderExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(ItemExample)
qt_finalize_executable(RectangleExample)
qt_finalize_executable(TextExample)
qt_finalize_executable(ImageExample)
qt_finalize_executable(MouseAreaExample)
qt_finalize_executable(LoaderExample)