cmake_minimum_required(VERSION 3.16)

project(TodoApp VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# 查找 Qt6 组件
find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml QuickControls2)

# 确保使用标准项目设置
qt_standard_project_setup(REQUIRES 6.5)

# 添加可执行文件和 QML 模块（合并方式）
qt_add_executable(TodoApp
    main.cpp
    todomodel.h
    todomodel.cpp
    todoviewmodel.h
    todoviewmodel.cpp
    todos.qrc
)

# 添加 QML 模块
qt_add_qml_module(TodoApp
    URI TodoApp
    VERSION 1.0
    QML_FILES
        main.qml
    # NO_RESOURCE_TARGET_PATH # 移除此行
)

# 链接 Qt 库
target_link_libraries(TodoApp PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
    Qt6::QuickControls2
)

# 设置可执行文件属性
set_target_properties(TodoApp PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

# 安装规则（可选）
install(TARGETS TodoApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
