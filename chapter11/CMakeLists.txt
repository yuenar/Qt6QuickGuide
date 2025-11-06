cmake_minimum_required(VERSION 3.16)

project(Chapter11DataBinding VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# 属性绑定机制示例
qt_add_executable(PropertyBindingExample
    property_binding_example.cpp
)

qt_add_qml_module(PropertyBindingExample
    URI PropertyBindingExample
    VERSION 1.0
    QML_FILES PropertyBindingExample.qml
)

target_link_libraries(PropertyBindingExample PRIVATE Qt6::Core Qt6::Quick)

# 自定义属性示例
qt_add_executable(CustomPropertiesExample
    custom_properties_example.cpp
)

qt_add_qml_module(CustomPropertiesExample
    URI CustomPropertiesExample
    VERSION 1.0
    QML_FILES CustomPropertiesExample.qml
)

target_link_libraries(CustomPropertiesExample PRIVATE Qt6::Core Qt6::Quick)

# 属性分组示例
qt_add_executable(PropertyGroupExample
    property_group_example.cpp
)

qt_add_qml_module(PropertyGroupExample
    URI PropertyGroupExample
    VERSION 1.0
    QML_FILES PropertyGroupExample.qml
)

target_link_libraries(PropertyGroupExample PRIVATE Qt6::Core Qt6::Quick)

# 附加属性示例
qt_add_executable(AttachedPropertiesExample
    attached_properties_example.cpp
)

qt_add_qml_module(AttachedPropertiesExample
    URI AttachedPropertiesExample
    VERSION 1.0
    QML_FILES AttachedPropertiesExample.qml
)

target_link_libraries(AttachedPropertiesExample PRIVATE Qt6::Core Qt6::Quick)

# 属性值源示例
qt_add_executable(PropertySourceExample
    property_source_example.cpp
)

qt_add_qml_module(PropertySourceExample
    URI PropertySourceExample
    VERSION 1.0
    QML_FILES PropertySourceExample.qml
)

target_link_libraries(PropertySourceExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(PropertyBindingExample CustomPropertiesExample PropertyGroupExample AttachedPropertiesExample PropertySourceExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)