cmake_minimum_required(VERSION 3.16)

project(Chapter14Project VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick QuickControls2)

qt_standard_project_setup()

# Music Player 实战项目
qt_add_executable(MusicPlayer
    main.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(MusicPlayer
    URI Chapter14.MusicPlayer
    VERSION 1.0
    QML_FILES
        main.qml
        IconButton.qml
)

target_link_libraries(MusicPlayer PRIVATE Qt6::Core Qt6::Quick Qt6::QuickControls2)

qt_finalize_executable(MusicPlayer)