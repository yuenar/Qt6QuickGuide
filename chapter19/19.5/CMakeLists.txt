cmake_minimum_required(VERSION 3.16)

project(Qt6MediaPlayer VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Qt 6 多媒体模块查找
# 注意：Qt 6中需要同时包含 Multimedia 和 MultimediaWidgets
find_package(Qt6 REQUIRED COMPONENTS 
    Core 
    Gui 
    Widgets 
    Multimedia 
    MultimediaWidgets
)

set(PROJECT_SOURCES
    main.cpp
    mainwindow.h
    mainwindow.cpp
    videoprocessor.h
    videoprocessor.cpp
)

add_executable(Qt6MediaPlayer
    ${PROJECT_SOURCES}
)

# Qt 6 链接库
target_link_libraries(Qt6MediaPlayer PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Widgets
    Qt6::Multimedia
    Qt6::MultimediaWidgets
)

# 设置可执行文件属性
set_target_properties(Qt6MediaPlayer PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)