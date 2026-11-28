#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // Load the QML module, which registers Counter for use in its QML files.
    engine.loadFromModule("FlowForge", "Main");

    return app.exec();
}