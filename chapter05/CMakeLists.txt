cmake_minimum_required(VERSION 3.16)

project(Chapter05Input VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# 鼠标事件示例
qt_add_executable(MouseEventExample
    mouse_event_example.cpp
)

qt_add_qml_module(MouseEventExample
    URI MouseEventExample
    VERSION 1.0
    QML_FILES MouseEventExample.qml
)

target_link_libraries(MouseEventExample PRIVATE Qt6::Core Qt6::Quick)

# 拖拽示例
qt_add_executable(DragDropExample
    drag_drop_example.cpp
)

qt_add_qml_module(DragDropExample
    URI DragDropExample
    VERSION 1.0
    QML_FILES DragDropExample.qml
)

target_link_libraries(DragDropExample PRIVATE Qt6::Core Qt6::Quick)

# 键盘事件示例
qt_add_executable(KeyboardExample
    keyboard_example.cpp
)

qt_add_qml_module(KeyboardExample
    URI KeyboardExample
    VERSION 1.0
    QML_FILES KeyboardExample.qml
)

target_link_libraries(KeyboardExample PRIVATE Qt6::Core Qt6::Quick)

# TextInput 示例
qt_add_executable(TextInputExample
    textinput_example.cpp
)

qt_add_qml_module(TextInputExample
    URI TextInputExample
    VERSION 1.0
    QML_FILES TextInputExample.qml
)

target_link_libraries(TextInputExample PRIVATE Qt6::Core Qt6::Quick)

# TextEdit 示例
qt_add_executable(TextEditExample
    textedit_example.cpp
)

qt_add_qml_module(TextEditExample
    URI TextEditExample
    VERSION 1.0
    QML_FILES TextEditExample.qml
)

target_link_libraries(TextEditExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(MouseEventExample DragDropExample KeyboardExample TextInputExample TextEditExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)