#pragma once

#include <string>
#include <vector>

#include <QString>
#include <QStringList>
#include <QObject>
#include <QtQml/qqmlregistration.h>

class NewFileHandler : public QObject {
    Q_OBJECT
    QML_ELEMENT

    // Q_PROPERTY(std::string test READ readStr NOTIFY stringChanged) // Exposes to QML?
    
    public:
        explicit NewFileHandler(QObject *parent = nullptr); // Import the class really

        // std::string readStr() const; // Links to line 12 as the read function

        Q_INVOKABLE void test1(); // Invokable = Can be called by QT

    signals:
        void stringChanged(); // Signal from cpp script. Links to line 12

};

class OpenFileHandler : public QObject {
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QStringList convFileData READ readFileData NOTIFY fileDataChanged)

    signals:
        void fileDataChanged();

    public:
        explicit OpenFileHandler(QObject *parent = nullptr);

        QStringList readFileData() const;

        Q_INVOKABLE void initRead(QString);

    private:
        std::vector<std::string> fileData;


};