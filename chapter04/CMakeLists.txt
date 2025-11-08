cmake_minimum_required(VERSION 3.16)

project(Chapter04Layouts VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Row 布局示例
qt_add_executable(RowExample
    row_example.cpp
)

qt_add_qml_module(RowExample
    URI RowExample
    VERSION 1.0
    QML_FILES RowExample.qml
)

target_link_libraries(RowExample PRIVATE Qt6::Core Qt6::Quick)

# Column 布局示例
qt_add_executable(ColumnExample
    column_example.cpp
)

qt_add_qml_module(ColumnExample
    URI ColumnExample
    VERSION 1.0
    QML_FILES ColumnExample.qml
)

target_link_libraries(ColumnExample PRIVATE Qt6::Core Qt6::Quick)

# Grid 布局示例
qt_add_executable(GridExample
    grid_example.cpp
)

qt_add_qml_module(GridExample
    URI GridExample
    VERSION 1.0
    QML_FILES GridExample.qml
)

target_link_libraries(GridExample PRIVATE Qt6::Core Qt6::Quick)

# Flow 布局示例
qt_add_executable(FlowExample
    flow_example.cpp
)

qt_add_qml_module(FlowExample
    URI FlowExample
    VERSION 1.0
    QML_FILES FlowExample.qml
)

target_link_libraries(FlowExample PRIVATE Qt6::Core Qt6::Quick)

# Anchor 锚点示例
qt_add_executable(AnchorExample
    anchor_example.cpp
)

qt_add_qml_module(AnchorExample
    URI AnchorExample
    VERSION 1.0
    QML_FILES AnchorExample.qml
)

target_link_libraries(AnchorExample PRIVATE Qt6::Core Qt6::Quick)

# Layout 布局管理器示例
qt_add_executable(LayoutExample
    layout_example.cpp
)

qt_add_qml_module(LayoutExample
    URI LayoutExample
    VERSION 1.0
    QML_FILES LayoutExample.qml
)

target_link_libraries(LayoutExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(RowExample ColumnExample GridExample FlowExample AnchorExample LayoutExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)
