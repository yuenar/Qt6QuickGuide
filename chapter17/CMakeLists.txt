# 第17章：高级渲染技术
cmake_minimum_required(VERSION 3.16)

project(Chapter17AdvancedRendering VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml)

qt_standard_project_setup()

# Blur Effects 实战项目
qt_add_executable(BlurEffects
    blur_effects.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(BlurEffects
    URI Chapter17.BlurEffects
    VERSION 1.0
    QML_FILES
        BlurEffect.qml
)

target_link_libraries(BlurEffects PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# ShaderEffect示例
qt_add_executable(shader_effects
    shader_effects.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(shader_effects
    URI Chapter17.Shaders
    VERSION 1.0
    QML_FILES
        ShaderEffects.qml
        WaveEffect.qml
        GlowEffect.qml
    RESOURCES
        shaders/wave.frag
        shaders/glow.frag
        shaders/noise.frag
)

target_link_libraries(shader_effects PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 粒子系统示例
qt_add_executable(particle_system
    particle_system.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(particle_system
    URI Chapter17.Particles
    VERSION 1.0
    QML_FILES
        ParticleSystem.qml
        FireEffect.qml
        SnowEffect.qml
)

target_link_libraries(particle_system PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 3D Effects 实战项目
qt_add_executable(ThreeDEffects
    three_d_effects.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(ThreeDEffects
    URI Chapter17.ThreeDEffects
    VERSION 1.0
    QML_FILES
        ThreeDEffect.qml
)

target_link_libraries(ThreeDEffects PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# 3D变换示例
qt_add_executable(transform_3d
    transform_3d.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(transform_3d
    URI Chapter17.Transform3D
    VERSION 1.0
    QML_FILES
        Transform3D.qml
        CubeExample.qml
        PerspectiveExample.qml
)

target_link_libraries(transform_3d PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# Layer Effects 实战项目
qt_add_executable(LayerEffects
    layer_effects.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(LayerEffects
    URI Chapter17.LayerEffects
    VERSION 1.0
    QML_FILES
        LayerEffect.qml
)

target_link_libraries(LayerEffects PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

# Layer和混合模式示例
qt_add_executable(layer_blending
    layer_blending.cpp
    MANUAL_FINALIZATION
)

qt_add_qml_module(layer_blending
    URI Chapter17.Layers
    VERSION 1.0
    QML_FILES
        LayerBlending.qml
        BlendModeExample.qml
)

target_link_libraries(layer_blending PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Qml
)

qt_finalize_executable(BlurEffects)
qt_finalize_executable(shader_effects)
qt_finalize_executable(particle_system)
qt_finalize_executable(ThreeDEffects)
qt_finalize_executable(transform_3d)
qt_finalize_executable(LayerEffects)
qt_finalize_executable(layer_blending)