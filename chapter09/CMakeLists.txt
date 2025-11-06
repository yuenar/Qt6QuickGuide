cmake_minimum_required(VERSION 3.16)

project(Chapter09CustomComponents VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Quick)

qt_standard_project_setup()

# CustomButton 示例
qt_add_executable(CustomButtonExample
    custom_button_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CustomButtonExample
    URI Chapter09.CustomButton
    VERSION 1.0
    QML_FILES
        CustomButtonExample.qml
        CustomButton.qml
)

target_link_libraries(CustomButtonExample PRIVATE Qt6::Core Qt6::Quick)

# CustomCard 示例
qt_add_executable(CustomCardExample
    custom_card_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CustomCardExample
    URI Chapter09.CustomCard
    VERSION 1.0
    QML_FILES
        CustomCardExample.qml
        CustomCard.qml
)

target_link_libraries(CustomCardExample PRIVATE Qt6::Core Qt6::Quick)

# CustomDialog 示例
qt_add_executable(CustomDialogExample
    custom_dialog_example.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(CustomDialogExample
    URI Chapter09.CustomDialog
    VERSION 1.0
    QML_FILES
        CustomDialogExample.qml
        CustomDialog.qml
)

target_link_libraries(CustomDialogExample PRIVATE Qt6::Core Qt6::Quick)

qt_finalize_executable(CustomButtonExample)
qt_finalize_executable(CustomCardExample)
qt_finalize_executable(CustomDialogExample)