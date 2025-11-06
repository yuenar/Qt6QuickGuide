cmake_minimum_required(VERSION 3.16)

project(Chapter08States VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# States 示例
qt_add_executable(StateExample
    main.cpp
)

qt_add_qml_module(StateExample
    URI StateExample
    VERSION 1.0
    QML_FILES StateExample.qml
)

target_link_libraries(StateExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(StateExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)