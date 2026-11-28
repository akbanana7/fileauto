#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

class Counter : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    // Expose value to QML and notify its bindings whenever it changes.
    Q_PROPERTY(int value READ value NOTIFY valueChanged)

public:
    explicit Counter(QObject *parent = nullptr);

    int value() const;

    // Allow QML to invoke this C++ method.
    Q_INVOKABLE void increment();

signals:
    void valueChanged();

private:
    int m_value = 0;
};