cmake_minimum_required(VERSION 3.16)

project(Chapter04Layouts VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Row 布局示例
qt_add_executable(RowExample
    row_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(RowExample
    URI Chapter04.Row
    VERSION 1.0
    QML_FILES
        RowExample.qml
)

target_link_libraries(RowExample PRIVATE Qt6::Core Qt6::Quick)

# Column 布局示例
qt_add_executable(ColumnExample
    column_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ColumnExample
    URI Chapter04.Column
    VERSION 1.0
    QML_FILES
        ColumnExample.qml
)

target_link_libraries(ColumnExample PRIVATE Qt6::Core Qt6::Quick)

# Grid 布局示例
qt_add_executable(GridExample
    grid_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(GridExample
    URI Chapter04.Grid
    VERSION 1.0
    QML_FILES
        GridExample.qml
)

target_link_libraries(GridExample PRIVATE Qt6::Core Qt6::Quick)

# Flow 布局示例
qt_add_executable(FlowExample
    flow_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(FlowExample
    URI Chapter04.Flow
    VERSION 1.0
    QML_FILES
        FlowExample.qml
)

target_link_libraries(FlowExample PRIVATE Qt6::Core Qt6::Quick)

# Anchor 锚点示例
qt_add_executable(AnchorExample
    anchor_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(AnchorExample
    URI Chapter04.Anchor
    VERSION 1.0
    QML_FILES
        AnchorExample.qml
)

target_link_libraries(AnchorExample PRIVATE Qt6::Core Qt6::Quick)

# Layout 布局管理器示例
qt_add_executable(LayoutExample
    layout_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(LayoutExample
    URI Chapter04.Layout
    VERSION 1.0
    QML_FILES
        LayoutExample.qml
)

target_link_libraries(LayoutExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(RowExample)
qt_finalize_executable(ColumnExample)
qt_finalize_executable(GridExample)
qt_finalize_executable(FlowExample)
qt_finalize_executable(AnchorExample)
qt_finalize_executable(LayoutExample)