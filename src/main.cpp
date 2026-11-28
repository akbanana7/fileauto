#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "backend/Counter.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    Counter counter;

    engine.rootContext()->setContextProperty(
        "counter",
        &counter
    );

    engine.loadFromModule("FlowForge", "Main");

    return app.exec();
}