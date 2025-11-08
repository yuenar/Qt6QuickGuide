cmake_minimum_required(VERSION 3.16)

project(Chapter18Architecture VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml QuickControls2 Test QuickTest)

qt_standard_project_setup()

# MVVM架构示例
qt_add_executable(MVVMExample
    mvvm_example.cpp
    viewmodel.h
    viewmodel.cpp
    usermodel.h
    usermodel.cpp
)

qt_add_qml_module(MVVMExample
    URI MVVMExample
    VERSION 1.0
    QML_FILES MVVMExample.qml UserView.qml UserListView.qml
)

target_link_libraries(MVVMExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 单例模式示例
qt_add_executable(SingletonExample
    singleton_example.cpp
)

qt_add_qml_module(SingletonExample
    URI SingletonExample
    VERSION 1.0
    QML_FILES SingletonExample.qml
)

target_link_libraries(SingletonExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 异步编程示例
qt_add_executable(AsyncExample
    async_example.cpp
)

qt_add_qml_module(AsyncExample
    URI AsyncExample
    VERSION 1.0
    QML_FILES AsyncExample.qml TaskView.qml
)

target_link_libraries(AsyncExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 国际化示例
qt_add_executable(I18nExample
    i18n_example.cpp
)

qt_add_qml_module(I18nExample
    URI I18nExample
    VERSION 1.0
    QML_FILES I18nExample.qml
    RESOURCES translations/app_zh_CN.qm translations/app_en_US.qm
)

target_link_libraries(I18nExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

add_subdirectory(ToDoApp)
add_subdirectory(tests)

# 设置可执行文件属性
set_target_properties(MVVMExample SingletonExample AsyncExample I18nExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)
