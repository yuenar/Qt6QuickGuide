cmake_minimum_required(VERSION 3.16)

project(Chapter12JavaScript VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# JavaScript Integration 示例
qt_add_executable(JavaScriptExample
    javascript_example.cpp
)

qt_add_qml_module(JavaScriptExample
    URI JavaScriptExample
    VERSION 1.0
    QML_FILES JavaScriptExample.qml utils.js
)

target_link_libraries(JavaScriptExample PRIVATE Qt6::Core Qt6::Quick)

# WorkerScript 示例
qt_add_executable(WorkerScriptExample
    worker_script_example.cpp
)

qt_add_qml_module(WorkerScriptExample
    URI WorkerScriptExample
    VERSION 1.0
    QML_FILES WorkerScriptExample.qml worker.js
)

target_link_libraries(WorkerScriptExample PRIVATE Qt6::Core Qt6::Quick)

# C++ Integration 示例
qt_add_executable(CppIntegrationExample
    cpp_integration_example.cpp
    backend.cpp
)

qt_add_qml_module(CppIntegrationExample
    URI CppIntegrationExample
    VERSION 1.0
    QML_FILES CppIntegrationExample.qml
)

target_link_libraries(CppIntegrationExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(JavaScriptExample WorkerScriptExample CppIntegrationExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)