cmake_minimum_required(VERSION 3.16)

project(Chapter14Project VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick QuickControls2 Multimedia)

qt_standard_project_setup()

# Music Player 实战项目
qt_add_executable(MusicPlayer
    main.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(MusicPlayer
    URI MusicPlayer
    VERSION 1.0
    QML_FILES main.qml IconButton.qml
    SOURCES MusicApiManager.h MusicApiManager.cpp
)

target_link_libraries(MusicPlayer PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2 Qt6::Multimedia)

# 设置可执行文件属性
set_target_properties(MusicPlayer
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)
