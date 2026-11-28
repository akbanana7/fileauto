cmake_minimum_required(VERSION 3.21)

project(FlowForge VERSION 1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup()

qt_add_executable(FlowForge
    src/main.cpp
)

qt_add_qml_module(FlowForge
    URI FlowForge
    VERSION 1.0

    SOURCES
        src/backend/counter.h
        src/backend/counter.cpp

    QML_FILES
        src/qml/Main.qml
)

target_link_libraries(FlowForge
    PRIVATE Qt6::Quick
)

target_include_directories(FlowForge
    PRIVATE src/backend
)