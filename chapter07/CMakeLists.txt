cmake_minimum_required(VERSION 3.16)

project(Chapter07Animation VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# Animation 示例
qt_add_executable(AnimationExample
    main.cpp
)

qt_add_qml_module(AnimationExample
    URI AnimationExample
    VERSION 1.0
    QML_FILES AllAnimationExample.qml
)

target_link_libraries(AnimationExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(AnimationExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)