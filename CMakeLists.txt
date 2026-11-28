cmake_minimum_required(VERSION 3.21)

project(FlowForge VERSION 1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup()

qt_add_executable(FlowForge
    src/main.cpp
    src/backend/Counter.h
    src/backend/Counter.cpp
)

qt_add_qml_module(FlowForge
    URI FlowForge
    VERSION 1.0

    QML_FILES
        src/ui/Main.qml
)

target_link_libraries(FlowForge
    PRIVATE Qt6::Quick
)