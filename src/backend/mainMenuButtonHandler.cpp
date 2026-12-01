#include <QObject>
#include <QString>

#include "mainMenuButtonHandler.h"

#include <iostream>
#include <fstream>
#include <string>
#include <vector>

NewFileHandler::NewFileHandler(QObject *parent) // Construct class (inherited from QObject)
    : QObject(parent)
{
}

void NewFileHandler::makeNewFile(std::string mode) {
    std::cout << "Functionality not added\n";
    emit stringChanged(); // Temp, leave in until functionality complete
}



OpenFileHandler::OpenFileHandler(QObject *parent) // Construct object for opening files
    : QObject(parent)
{
}

QStringList OpenFileHandler::readFileData() const {
    QStringList result;

    for (const auto& item : fileData) {
        result.append(QString::fromStdString(item));
    }
    return result;
}

void OpenFileHandler::initRead(QString filename) {
    std::string stdFilename = filename.toStdString();
    std::string tempStr;
    std::ifstream openedFile(stdFilename); // Open file

    if (!openedFile.is_open()) {
        std::cout << "OpenFileHander: File not opened\n";
        return;
    }

    fileData.clear();
    while (std::getline(openedFile, tempStr)) {
        fileData.push_back(tempStr);
    }

    


    emit fileDataChanged(); // Signal to QML -- make sure it's at end of function
}