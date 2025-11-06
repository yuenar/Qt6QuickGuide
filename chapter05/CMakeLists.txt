cmake_minimum_required(VERSION 3.16)

project(Chapter05Input VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# 鼠标事件示例
qt_add_executable(MouseEventExample
    mouse_event_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(MouseEventExample
    URI Chapter05.MouseEvent
    VERSION 1.0
    QML_FILES
        MouseEventExample.qml
)

target_link_libraries(MouseEventExample PRIVATE Qt6::Core Qt6::Quick)

# 拖拽示例
qt_add_executable(DragDropExample
    drag_drop_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(DragDropExample
    URI Chapter05.DragDrop
    VERSION 1.0
    QML_FILES
        DragDropExample.qml
)

target_link_libraries(DragDropExample PRIVATE Qt6::Core Qt6::Quick)

# 键盘事件示例
qt_add_executable(KeyboardExample
    keyboard_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(KeyboardExample
    URI Chapter05.Keyboard
    VERSION 1.0
    QML_FILES
        KeyboardExample.qml
)

target_link_libraries(KeyboardExample PRIVATE Qt6::Core Qt6::Quick)

# TextInput 示例
qt_add_executable(TextInputExample
    textinput_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(TextInputExample
    URI Chapter05.TextInput
    VERSION 1.0
    QML_FILES
        TextInputExample.qml
)

target_link_libraries(TextInputExample PRIVATE Qt6::Core Qt6::Quick)

# TextEdit 示例
qt_add_executable(TextEditExample
    textedit_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(TextEditExample
    URI Chapter05.TextEdit
    VERSION 1.0
    QML_FILES
        TextEditExample.qml
)

target_link_libraries(TextEditExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(MouseEventExample)
qt_finalize_executable(DragDropExample)
qt_finalize_executable(KeyboardExample)
qt_finalize_executable(TextInputExample)
qt_finalize_executable(TextEditExample)