cmake_minimum_required(VERSION 3.16)

project(Chapter10Controls VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick QuickControls2)

qt_standard_project_setup()

# Button Controls 示例
qt_add_executable(ButtonControlsExample
    button_controls_example.cpp
)

qt_add_qml_module(ButtonControlsExample
    URI ButtonControlsExample
    VERSION 1.0
    QML_FILES ButtonControlsExample.qml
)

target_link_libraries(ButtonControlsExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# Input Controls 示例
qt_add_executable(InputControlsExample
    input_controls_example.cpp
)

qt_add_qml_module(InputControlsExample
    URI InputControlsExample
    VERSION 1.0
    QML_FILES InputControlsExample.qml
)

target_link_libraries(InputControlsExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# Button 示例
qt_add_executable(ButtonExample
    button_example.cpp
)

qt_add_qml_module(ButtonExample
    URI ButtonExample
    VERSION 1.0
    QML_FILES ButtonExample.qml
)

target_link_libraries(ButtonExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# CheckBox 示例
qt_add_executable(CheckBoxExample
    checkbox_example.cpp
)

qt_add_qml_module(CheckBoxExample
    URI CheckBoxExample
    VERSION 1.0
    QML_FILES CheckBoxExample.qml
)

target_link_libraries(CheckBoxExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# Slider 示例
qt_add_executable(SliderExample
    slider_example.cpp
)

qt_add_qml_module(SliderExample
    URI SliderExample
    VERSION 1.0
    QML_FILES SliderExample.qml
)

target_link_libraries(SliderExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# SpinBox 示例
qt_add_executable(SpinBoxExample
    spin_box_example.cpp
)

qt_add_qml_module(SpinBoxExample
    URI SpinBoxExample
    VERSION 1.0
    QML_FILES SpinBoxExample.qml
)

target_link_libraries(SpinBoxExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# TextField 示例
qt_add_executable(TextFieldExample
    text_field_example.cpp
)

qt_add_qml_module(TextFieldExample
    URI TextFieldExample
    VERSION 1.0
    QML_FILES TextFieldExample.qml
)

target_link_libraries(TextFieldExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# ScrollView 示例
qt_add_executable(ScrollViewExample
    scroll_view_example.cpp
)

qt_add_qml_module(ScrollViewExample
    URI ScrollViewExample
    VERSION 1.0
    QML_FILES ScrollViewExample.qml
)

target_link_libraries(ScrollViewExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 设置可执行文件属性
set_target_properties(ButtonControlsExample InputControlsExample ButtonExample CheckBoxExample SliderExample SpinBoxExample TextFieldExample ScrollViewExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)