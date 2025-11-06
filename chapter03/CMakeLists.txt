cmake_minimum_required(VERSION 3.16)

project(Chapter03BasicVisual VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Item 示例
qt_add_executable(ItemExample
    item_example.cpp
)

qt_add_qml_module(ItemExample
    URI ItemExample
    VERSION 1.0
    QML_FILES ItemExample.qml Component1.qml Component2.qml
)

target_link_libraries(ItemExample PRIVATE Qt6::Core Qt6::Quick)

# Rectangle 示例
qt_add_executable(RectangleExample
    rectangle_example.cpp
)

qt_add_qml_module(RectangleExample
    URI RectangleExample
    VERSION 1.0
    QML_FILES RectangleExample.qml
)

target_link_libraries(RectangleExample PRIVATE Qt6::Core Qt6::Quick)

# Text 示例
qt_add_executable(TextExample
    text_example.cpp
)

qt_add_qml_module(TextExample
    URI TextExample
    VERSION 1.0
    QML_FILES TextExample.qml
)

target_link_libraries(TextExample PRIVATE Qt6::Core Qt6::Quick)

# Image 示例
qt_add_executable(ImageExample
    image_example.cpp
)

qt_add_qml_module(ImageExample
    URI ImageExample
    VERSION 1.0
    QML_FILES ImageExample.qml
)

target_link_libraries(ImageExample PRIVATE Qt6::Core Qt6::Quick)

# MouseArea 示例
qt_add_executable(MouseAreaExample
    mousearea_example.cpp
)

qt_add_qml_module(MouseAreaExample
    URI MouseAreaExample
    VERSION 1.0
    QML_FILES MouseAreaExample.qml
)

target_link_libraries(MouseAreaExample PRIVATE Qt6::Core Qt6::Quick)

# Loader 示例
qt_add_executable(LoaderExample
    loader_example.cpp
)

qt_add_qml_module(LoaderExample
    URI LoaderExample
    VERSION 1.0
    QML_FILES LoaderExample.qml Component1.qml Component2.qml
)

target_link_libraries(LoaderExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(ItemExample RectangleExample TextExample ImageExample MouseAreaExample LoaderExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)