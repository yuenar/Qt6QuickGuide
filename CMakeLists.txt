cmake_minimum_required(VERSION 3.16)

project(Qt6QuickGuide VERSION 1.0.0 LANGUAGES CXX)

# 设置C++标准
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
#多核编译
if(NOT DEFINED CMAKE_BUILD_PARALLEL_LEVEL)
    include(ProcessorCount)
    ProcessorCount(N)
    if(N GREATER 0)
        set(CMAKE_BUILD_PARALLEL_LEVEL ${N})
    endif()
endif()



# 查找Qt6包
find_package(Qt6  REQUIRED COMPONENTS Core Quick QuickControls2 Widgets Qml)

# 启用Qt的自动处理
qt_standard_project_setup()


set(QT_NO_PRIVATE_MODULE_WARNING ON)
# 设置Qt Quick编译器
qt_policy(SET QTP0001 NEW)

# 设置UIC搜索路径
set(CMAKE_AUTOUIC_SEARCH_PATHS ${CMAKE_CURRENT_SOURCE_DIR})

# 设置输出目录为根目录下的bin目录
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)

#  对于多配置生成器（如Visual Studio），也设置相应的目录
foreach(OUTPUTCONFIG ${CMAKE_CONFIGURATION_TYPES})
    string(TOUPPER ${OUTPUTCONFIG} OUTPUTCONFIG)
         set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_SOURCE_DIR}/bin)
     set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_SOURCE_DIR}/bin)
     set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_SOURCE_DIR}/bin)
endforeach()

# 添加子目录 - 第3章到第18章
add_subdirectory(chapter03)
add_subdirectory(chapter04)
add_subdirectory(chapter05)
add_subdirectory(chapter06)
add_subdirectory(chapter07)
add_subdirectory(chapter08)
add_subdirectory(chapter09)
add_subdirectory(chapter10)
add_subdirectory(chapter11)
add_subdirectory(chapter12)
add_subdirectory(chapter13)
add_subdirectory(chapter14)
add_subdirectory(chapter15)
add_subdirectory(chapter16)
add_subdirectory(chapter17)
add_subdirectory(chapter18)
# if(QT_VERSION VERSION_LESS 6.9.0)
#     message("Version < Qt6.9.1 cannot find Qt6GuiPrivate!!!")
# else()
    add_subdirectory(chapter19)
# endif()


# 创建一个主程序来展示所有示例
qt_add_executable(QtQuickGuideMain
    main.cpp
    ExecutableFinder.h
    ExecutableFinder.cpp
    ChapterTreeModel.h
    ChapterTreeModel.cpp
    FileLoader.h
    FileLoader.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(QtQuickGuideMain
    URI QtQuickGuide
    VERSION 1.0
    QML_FILES
        main.qml
        MarkdownViewer.qml
)

qt_add_resources(QtQuickGuideMain "main"
    PREFIX "/"
    FILES
        chapter03/README.md
        chapter04/README.md
        chapter05/README.md
        chapter06/README.md
        chapter07/README.md
        chapter08/README.md
        chapter09/README.md
        chapter10/README.md
        chapter11/README.md
        chapter12/README.md
        chapter13/README.md
        chapter14/README.md
        chapter15/README.md
        chapter16/README.md
        chapter17/README.md
        chapter18/README.md
        chapter19/README.md
)

target_link_libraries(QtQuickGuideMain PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Qml
)

# 设置部署
qt_finalize_executable(QtQuickGuideMain)
