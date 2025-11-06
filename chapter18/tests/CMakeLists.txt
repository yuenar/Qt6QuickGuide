# C++ 单元测试
add_executable(tst_usermodel cpp/tst_usermodel.cpp src/usermodel.cpp)
add_executable(tst_viewmodel cpp/tst_viewmodel.cpp src/viewmodel.cpp src/usermodel.cpp src/asyncservice.cpp)

target_include_directories(tst_usermodel PRIVATE ../include)
target_include_directories(tst_viewmodel PRIVATE ../include)

target_link_libraries(tst_usermodel PRIVATE Qt6::Core Qt6::Test )
target_link_libraries(tst_viewmodel PRIVATE Qt6::Core Qt6::Test Qt6::Concurrent)

# QML 单元测试
qt_add_executable(tst_qml
    tst_qml_main.cpp
    MANUAL_FINALIZATION
)

target_link_libraries(tst_qml PRIVATE Qt6::Core Qt6::Test  Qt6::QuickTest)

# 添加 QML 测试文件
qt_add_qml_module(tst_qml
    URI QmlTests
    VERSION 1.0
    QML_FILES
        qml/tst_UserListView.qml
        qml/tst_UserView.qml
    RESOURCE_PREFIX /
)

# 添加测试
add_test(NAME tst_usermodel COMMAND tst_usermodel)
add_test(NAME tst_viewmodel COMMAND tst_viewmodel)
add_test(NAME tst_qml COMMAND tst_qml)

# 设置测试属性
set_tests_properties(tst_usermodel tst_viewmodel tst_qml PROPERTIES
    TIMEOUT 30
    WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
)