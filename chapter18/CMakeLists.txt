# 第18章：架构设计与工程实践
cmake_minimum_required(VERSION 3.16)

project(Chapter18Architecture VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml QuickControls2 Test QuickTest)

qt_standard_project_setup()

# 设置Qt策略以消除QML模块警告
qt_policy(SET QTP0004 NEW)

# MVVM架构示例
qt_add_executable(mvvm_example
    mvvm_example.cpp
    viewmodel.h
    viewmodel.cpp
    usermodel.h
    usermodel.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(mvvm_example
    URI Chapter18.MVVM
    VERSION 1.0
    QML_FILES
        MVVMExample.qml
        UserView.qml
        UserListView.qml
    RESOURCE_PREFIX /
)

target_link_libraries(mvvm_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml

)

# 单例模式示例
qt_add_executable(singleton_example
    singleton_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(singleton_example
    URI Chapter18.Singleton
    VERSION 1.0
    QML_FILES
        SingletonExample.qml
    RESOURCE_PREFIX /
)

target_link_libraries(singleton_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 异步编程示例
qt_add_executable(async_example
    async_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(async_example
    URI Chapter18.Async
    VERSION 1.0
    QML_FILES
    AsyncExample.qml
    TaskView.qml
    RESOURCE_PREFIX /
)

target_link_libraries(async_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

add_subdirectory(tests)

# 国际化示例
qt_add_executable(i18n_example
    i18n_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(i18n_example
    URI Chapter18.I18n
    VERSION 1.0
    QML_FILES
        I18nExample.qml
    RESOURCES
        translations/app_zh_CN.qm
        translations/app_en_US.qm
    RESOURCE_PREFIX /
)

target_link_libraries(i18n_example PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

qt_finalize_executable(mvvm_example)
qt_finalize_executable(singleton_example)
qt_finalize_executable(async_example)
qt_finalize_executable(i18n_example)
