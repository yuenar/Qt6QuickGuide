cmake_minimum_required(VERSION 3.16)

project(Chapter06ModelView VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# ListView 示例
qt_add_executable(ListViewExample
    listview_example.cpp
    chapter06.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(ListViewExample PRIVATE Qt6::Core Qt6::Quick)

# GridView 示例
qt_add_executable(GridViewExample
    gridview_example.cpp
    chapter06.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(GridViewExample PRIVATE Qt6::Core Qt6::Quick)

# PathView 示例
qt_add_executable(PathViewExample
    pathview_example.cpp
    chapter06.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(PathViewExample PRIVATE Qt6::Core Qt6::Quick)

# Repeater 示例
qt_add_executable(RepeaterExample
    repeater_example.cpp
    chapter06.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(RepeaterExample PRIVATE Qt6::Core Qt6::Quick)

# Model 示例
qt_add_executable(ModelExample
    model_example.cpp
    chapter06.qrc
    MANUAL_FINALIZATION
)

target_link_libraries(ModelExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(ListViewExample)
qt_finalize_executable(GridViewExample)
qt_finalize_executable(PathViewExample)
qt_finalize_executable(RepeaterExample)
qt_finalize_executable(ModelExample)