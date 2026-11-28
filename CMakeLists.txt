cmake_minimum_required(VERSION 3.21)

project(FileAuto VERSION 1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup()

qt_add_executable(FileAuto
    src/main.cpp
)

qt_add_qml_module(FileAuto
    URI FileAuto
    VERSION 1.0

    SOURCES
        src/backend/mainMenuButtonHandler.cpp 
        src/backend/mainMenuButtonHandler.h

    QML_FILES
        src/qml/Main.qml
)

target_link_libraries(FileAuto
    PRIVATE Qt6::Quick
)

target_include_directories(FileAuto
    PRIVATE src/backend
)