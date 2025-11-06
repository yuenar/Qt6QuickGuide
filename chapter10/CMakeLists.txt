cmake_minimum_required(VERSION 3.16)

project(Chapter10Controls VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick QuickControls2)

qt_standard_project_setup()

# Button Controls 示例
qt_add_executable(ButtonControlsExample
    button_controls_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ButtonControlsExample
    URI Chapter10.ButtonControls
    VERSION 1.0
    QML_FILES
        ButtonControlsExample.qml
)

target_link_libraries(ButtonControlsExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# Input Controls 示例
qt_add_executable(InputControlsExample
    input_controls_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(InputControlsExample
    URI Chapter10.InputControls
    VERSION 1.0
    QML_FILES
        InputControlsExample.qml
)

target_link_libraries(InputControlsExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：Button 示例
qt_add_executable(ButtonExample
    button_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ButtonExample
    URI Chapter10.Button
    VERSION 1.0
    QML_FILES
        ButtonExample.qml
)

target_link_libraries(ButtonExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：CheckBox 示例
qt_add_executable(CheckBoxExample
    checkbox_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CheckBoxExample
    URI Chapter10.CheckBox
    VERSION 1.0
    QML_FILES
        CheckBoxExample.qml
)

target_link_libraries(CheckBoxExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：Slider 示例
qt_add_executable(SliderExample
    slider_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(SliderExample
    URI Chapter10.Slider
    VERSION 1.0
    QML_FILES
        SliderExample.qml
)

target_link_libraries(SliderExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：SpinBox 示例
qt_add_executable(SpinBoxExample
    spin_box_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(SpinBoxExample
    URI Chapter10.SpinBox
    VERSION 1.0
    QML_FILES
        SpinBoxExample.qml
)

target_link_libraries(SpinBoxExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：TextField 示例
qt_add_executable(TextFieldExample
    text_field_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(TextFieldExample
    URI Chapter10.TextField
    VERSION 1.0
    QML_FILES
        TextFieldExample.qml
)

target_link_libraries(TextFieldExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# 新增：ScrollView 示例
qt_add_executable(ScrollViewExample
    scroll_view_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ScrollViewExample
    URI Chapter10.ScrollView
    VERSION 1.0
    QML_FILES
        ScrollViewExample.qml
)

target_link_libraries(ScrollViewExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

qt_finalize_executable(ButtonControlsExample)
qt_finalize_executable(InputControlsExample)
qt_finalize_executable(ButtonExample)
qt_finalize_executable(CheckBoxExample)
qt_finalize_executable(SliderExample)
qt_finalize_executable(SpinBoxExample)
qt_finalize_executable(TextFieldExample)
qt_finalize_executable(ScrollViewExample)