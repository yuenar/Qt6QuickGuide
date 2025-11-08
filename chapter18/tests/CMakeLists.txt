# C++ 单元测试
add_executable(tst_usermodel 
    cpp/tst_usermodel.cpp 
    src/usermodel.cpp
    ../include/usermodel.h
)

add_executable(tst_viewmodel 
    cpp/tst_viewmodel.cpp 
    src/viewmodel.cpp 
    src/usermodel.cpp 
    src/asyncservice.cpp
    ../include/viewmodel.h
    ../include/usermodel.h
    ../include/asyncservice.h
)

target_include_directories(tst_usermodel PRIVATE ../include)
target_include_directories(tst_viewmodel PRIVATE ../include)

# 启用 MOC 自动处理
set_target_properties(tst_usermodel PROPERTIES AUTOMOC ON)
set_target_properties(tst_viewmodel PROPERTIES AUTOMOC ON)

target_link_libraries(tst_usermodel PRIVATE Qt6::Core Qt6::Test)
target_link_libraries(tst_viewmodel PRIVATE Qt6::Core Qt6::Test Qt6::Concurrent)

# QML 单元测试
qt_add_executable(tst_qml
    tst_qml_main.cpp
    MANUAL_FINALIZATION
)

# 设置 QUICK_TEST_SOURCE_DIR 宏
target_compile_definitions(tst_qml PRIVATE QUICK_TEST_SOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}")

# 启用 MOC 自动处理
set_target_properties(tst_qml PROPERTIES AUTOMOC ON)

target_link_libraries(tst_qml PRIVATE Qt6::Core Qt6::QuickTest Qt6::Qml Qt6::Concurrent)

# 添加 QML 测试文件
qt_add_qml_module(tst_qml
    URI QmlTests
    VERSION 1.0
    QML_FILES
        qml/tst_UserListView.qml
        qml/tst_UserView.qml
        qml/UserListView.qml
        qml/UserView.qml
    SOURCES
        ../viewmodel.cpp
        ../viewmodel.h
        ../usermodel.cpp
        ../usermodel.h
        src/asyncservice.cpp
        ../include/asyncservice.h
    RESOURCE_PREFIX /
)

# 包含头文件目录
target_include_directories(tst_qml PRIVATE ../include ..)

# 添加测试
add_test(NAME tst_usermodel COMMAND tst_usermodel)
add_test(NAME tst_viewmodel COMMAND tst_viewmodel)
add_test(NAME tst_qml COMMAND tst_qml)

# 设置测试属性
set_tests_properties(tst_usermodel tst_viewmodel tst_qml PROPERTIES
    TIMEOUT 30
    WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
)

qt_finalize_executable(tst_qml)