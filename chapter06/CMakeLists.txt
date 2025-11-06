cmake_minimum_required(VERSION 3.16)

project(Chapter06ModelView VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# ListView 示例
qt_add_executable(ListViewExample
    listview_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ListViewExample
    URI Chapter06.ListView
    VERSION 1.0
    QML_FILES
        ListViewExample.qml
)

target_link_libraries(ListViewExample PRIVATE Qt6::Core Qt6::Quick)

# GridView 示例
qt_add_executable(GridViewExample
    gridview_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(GridViewExample
    URI Chapter06.GridView
    VERSION 1.0
    QML_FILES
        GridViewExample.qml
)

target_link_libraries(GridViewExample PRIVATE Qt6::Core Qt6::Quick)

# PathView 示例
qt_add_executable(PathViewExample
    pathview_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(PathViewExample
    URI Chapter06.PathView
    VERSION 1.0
    QML_FILES
        PathViewExample.qml
)

target_link_libraries(PathViewExample PRIVATE Qt6::Core Qt6::Quick)

# Repeater 示例
qt_add_executable(RepeaterExample
    repeater_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(RepeaterExample
    URI Chapter06.Repeater
    VERSION 1.0
    QML_FILES
        RepeaterExample.qml
)

target_link_libraries(RepeaterExample PRIVATE Qt6::Core Qt6::Quick)

# Model 示例
qt_add_executable(ModelExample
    model_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ModelExample
    URI Chapter06.Model
    VERSION 1.0
    QML_FILES
        ModelExample.qml
)

target_link_libraries(ModelExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(ListViewExample)
qt_finalize_executable(GridViewExample)
qt_finalize_executable(PathViewExample)
qt_finalize_executable(RepeaterExample)
qt_finalize_executable(ModelExample)