cmake_minimum_required(VERSION 3.16)

project(Chapter09CustomComponents VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# CustomButton 示例
qt_add_executable(CustomButtonExample
    custom_button_example.cpp
)

qt_add_qml_module(CustomButtonExample
    URI CustomButtonExample
    VERSION 1.0
    QML_FILES CustomButtonExample.qml CustomButton.qml
)

target_link_libraries(CustomButtonExample PRIVATE Qt6::Core Qt6::Quick)

# CustomCard 示例
qt_add_executable(CustomCardExample
    custom_card_example.cpp
)

qt_add_qml_module(CustomCardExample
    URI CustomCardExample
    VERSION 1.0
    QML_FILES CustomCardExample.qml CustomCard.qml
)

target_link_libraries(CustomCardExample PRIVATE Qt6::Core Qt6::Quick)

# CustomDialog 示例
qt_add_executable(CustomDialogExample
    custom_dialog_example.cpp
)

qt_add_qml_module(CustomDialogExample
    URI CustomDialogExample
    VERSION 1.0
    QML_FILES CustomDialogExample.qml CustomDialog.qml
)

target_link_libraries(CustomDialogExample PRIVATE Qt6::Core Qt6::Quick)

# 设置可执行文件属性
set_target_properties(CustomButtonExample CustomCardExample CustomDialogExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)