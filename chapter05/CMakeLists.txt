cmake_minimum_required(VERSION 3.16)

project(Chapter05Input VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# 鼠标事件示例
qt_add_executable(MouseEventExample
    mouse_event_example.cpp
    chapter05.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(MouseEventExample PRIVATE Qt6::Core Qt6::Quick)

# 拖拽示例
qt_add_executable(DragDropExample
    drag_drop_example.cpp
    chapter05.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(DragDropExample PRIVATE Qt6::Core Qt6::Quick)

# 键盘事件示例
qt_add_executable(KeyboardExample
    keyboard_example.cpp
    chapter05.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(KeyboardExample PRIVATE Qt6::Core Qt6::Quick)

# TextInput 示例
qt_add_executable(TextInputExample
    textinput_example.cpp
    chapter05.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(TextInputExample PRIVATE Qt6::Core Qt6::Quick)

# TextEdit 示例
qt_add_executable(TextEditExample
    textedit_example.cpp
    chapter05.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(TextEditExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(MouseEventExample)
qt_finalize_executable(DragDropExample)
qt_finalize_executable(KeyboardExample)
qt_finalize_executable(TextInputExample)
qt_finalize_executable(TextEditExample)