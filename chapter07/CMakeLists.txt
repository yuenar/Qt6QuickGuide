cmake_minimum_required(VERSION 3.16)

project(Chapter07Animation VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(Chapter07Animation
    main.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(Chapter07Animation
    URI Chapter07.Animation
    VERSION 1.0
    QML_FILES
        AllAnimationExample.qml
)

target_link_libraries(Chapter07Animation PRIVATE 
    Qt6::Core 
    Qt6::Quick
)

set_target_properties(Chapter07Animation PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

qt_finalize_executable(Chapter07Animation)