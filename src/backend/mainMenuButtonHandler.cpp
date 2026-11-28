#include <QObject>

#include "mainMenuButtonHandler.h"

#include <iostream>
#include <fstream>
#include <string>

NewFileHandler::NewFileHandler(QObject *parent)
    : QObject(parent)
{
}

void NewFileHandler::test1() {
    std::cout << "yo";
    emit stringChanged();
}

std::string NewFileHandler::readStr() const{
    return "Hello";
}