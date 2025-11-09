cmake_minimum_required(VERSION 3.16)

project(Chapter06ModelView VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 寻找 Qt 模块，增加了 QuickControls2 和 Sql
find_package(Qt6 REQUIRED COMPONENTS 
    Core 
    Quick 
    QuickControls2  # TableView 需要
    Sql             # TreeView 的 C++ SQL 示例需要
)

qt_standard_project_setup()

# ListView 示例
qt_add_executable(ListViewExample
    listview_example.cpp
)
qt_add_qml_module(ListViewExample
    URI ListViewExample
    VERSION 1.0
    QML_FILES ListViewExample.qml
)
target_link_libraries(ListViewExample PRIVATE Qt6::Core Qt6::Quick)

# GridView 示例
qt_add_executable(GridViewExample
    gridview_example.cpp
)
qt_add_qml_module(GridViewExample
    URI GridViewExample
    VERSION 1.0
    QML_FILES GridViewExample.qml
)
target_link_libraries(GridViewExample PRIVATE Qt6::Core Qt6::Quick)

# PathView 示例
qt_add_executable(PathViewExample
    pathview_example.cpp
)
qt_add_qml_module(PathViewExample
    URI PathViewExample
    VERSION 1.0
    QML_FILES PathViewExample.qml
)
target_link_libraries(PathViewExample PRIVATE Qt6::Core Qt6::Quick)

# Repeater 示例
qt_add_executable(RepeaterExample
    repeater_example.cpp
)
qt_add_qml_module(RepeaterExample
    URI RepeaterExample
    VERSION 1.0
    QML_FILES RepeaterExample.qml
)
target_link_libraries(RepeaterExample PRIVATE Qt6::Core Qt6::Quick)

# Model 示例
qt_add_executable(ModelExample
    model_example.cpp
)
qt_add_qml_module(ModelExample
    URI ModelExample
    VERSION 1.0
    QML_FILES ModelExample.qml
)
target_link_libraries(ModelExample PRIVATE Qt6::Core Qt6::Quick)

# TableView 示例
qt_add_executable(TableViewExample
    tableview_example.cpp
    ProjectTableModel.h
    ProjectTableModel.cpp
)
qt_add_qml_module(TableViewExample
    URI TableViewExample
    VERSION 1.0
    QML_FILES TableViewExample.qml
)
# TableView 需要 QtQuickControls2
target_link_libraries(TableViewExample PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

# -------------------------

# 设置可执行文件属性
set_target_properties(ListViewExample GridViewExample PathViewExample RepeaterExample ModelExample TableViewExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)