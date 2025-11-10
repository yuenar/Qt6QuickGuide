cmake_minimum_required(VERSION 3.16)

project(Chapter17AdvancedRendering VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick Qml ShaderTools)

qt_standard_project_setup()

# Blur Effects 示例
qt_add_executable(BlurEffects
    blur_effects.cpp
)

qt_add_qml_module(BlurEffects
    URI BlurEffects
    VERSION 1.0
    QML_FILES BlurEffect.qml
)

target_link_libraries(BlurEffects PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# ShaderEffect示例
qt_add_executable(ShaderEffects
    shader_effects.cpp
)

qt_add_qml_module(ShaderEffects
    URI ShaderEffects
    VERSION 1.0
    QML_FILES ShaderEffects.qml WaveEffect.qml GlowEffect.qml NoiseEffect.qml
)

# 添加着色器并编译为 .qsb 文件
qt_add_shaders(ShaderEffects "shaders"
    BATCHABLE
    PRECOMPILE
    OPTIMIZED
    PREFIX "/qt/qml/ShaderEffects"
    BASE shaders
    FILES
        shaders/wave.frag
        shaders/glow.frag
        shaders/noise.frag
)

target_link_libraries(ShaderEffects PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)
# 粒子系统示例
qt_add_executable(ParticleSystem
    particle_system.cpp
)

qt_add_qml_module(ParticleSystem
    URI ParticleSystem
    VERSION 1.0
    QML_FILES ParticleSystem.qml FireEffect.qml SnowEffect.qml
)

target_link_libraries(ParticleSystem PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 3D Effects 示例
qt_add_executable(ThreeDEffects
    three_d_effects.cpp
)

qt_add_qml_module(ThreeDEffects
    URI ThreeDEffects
    VERSION 1.0
    QML_FILES ThreeDEffect.qml
)

target_link_libraries(ThreeDEffects PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 3D变换示例
qt_add_executable(Transform3D
    transform_3d.cpp
)

qt_add_qml_module(Transform3D
    URI Transform3D
    VERSION 1.0
    QML_FILES Transform3D.qml CubeExample.qml
)

target_link_libraries(Transform3D PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# Layer Effects 示例
qt_add_executable(LayerEffects
    layer_effects.cpp
)

qt_add_qml_module(LayerEffects
    URI LayerEffects
    VERSION 1.0
    QML_FILES LayerEffect.qml
)

target_link_libraries(LayerEffects PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# Layer和混合模式示例
qt_add_executable(LayerBlending
    layer_blending.cpp
)

qt_add_qml_module(LayerBlending
    URI LayerBlending
    VERSION 1.0
    QML_FILES LayerBlending.qml BlendModeExample.qml
)

target_link_libraries(LayerBlending PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 透视变换示例
qt_add_executable(PerspectiveExample
    perspective_example.cpp
)

qt_add_qml_module(PerspectiveExample
    URI PerspectiveExample
    VERSION 1.0
    QML_FILES PerspectiveExample.qml
)

target_link_libraries(PerspectiveExample PRIVATE Qt6::Core Qt6::Quick Qt6::Qml)

# 设置可执行文件属性
set_target_properties(BlurEffects ShaderEffects ParticleSystem ThreeDEffects Transform3D LayerEffects LayerBlending PerspectiveExample
    PROPERTIES
        WIN32_EXECUTABLE TRUE
        MACOSX_BUNDLE TRUE
)
