# Copyright (C) 2023 The Qt Company Ltd.
# SPDX-License-Identifier: LicenseRef-Qt-Commercial OR BSD-3-Clause

cmake_minimum_required(VERSION 3.16)
project(rhitextureitem LANGUAGES CXX)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick ShaderTools GuiPrivate)

qt_standard_project_setup(REQUIRES 6.9)

set(APP_RESOURCES)
# 查找资源文件
  file(GLOB APP_QRC_FILES "${APP_SRC_DIR}/*.qrc")
  list(APPEND APP_RESOURCES ${APP_QRC_FILES})

qt_add_executable(rhitextureitem WIN32 MACOSX_BUNDLE
    rhitextureitem.cpp rhitextureitem.h
    main.cpp
    ${APP_RESOURCES}
)




target_include_directories(rhitextureitem PUBLIC
    ../shared
)

target_link_libraries(rhitextureitem PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::GuiPrivate
    Qt6::Qml
    Qt6::Quick
)

qt_add_qml_module(rhitextureitem
    URI
        SceneGraphRendering
    QML_FILES
        main.qml
        SettingsDrawer.qml
    RESOURCE_PREFIX
        /
    RESOURCES
        icon_settings.png
        icon_settings@2x.png
        icon_settings@3x.png
        icon_settings@4x.png
        shaders/blend.vert
        shaders/blend.vert.qsb
        shaders/color.frag
        shaders/color.frag.qsb
        shaders/color.vert
        shaders/color.vert.qsb
        shaders/blend.frag
        shaders/blend.frag.qsb
    NO_RESOURCE_TARGET_PATH)


add_subdirectory(19.5)

install(TARGETS rhitextureitem
    BUNDLE  DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

qt_generate_deploy_qml_app_script(
    TARGET rhitextureitem
    OUTPUT_SCRIPT deploy_script
    MACOS_BUNDLE_POST_BUILD
    NO_UNSUPPORTED_PLATFORM_ERROR
    DEPLOY_USER_QML_MODULES_ON_UNSUPPORTED_PLATFORM
)
install(SCRIPT ${deploy_script})
