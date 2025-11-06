cmake_minimum_required(VERSION 3.16)

project(Chapter08States VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

qt_add_executable(Chapter08States
    main.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(Chapter08States
    URI Chapter08.States
    VERSION 1.0
    QML_FILES
        StateExample.qml
)

target_link_libraries(Chapter08States PRIVATE 
    Qt6::Core 
    Qt6::Quick
)

qt_finalize_executable(Chapter08States)