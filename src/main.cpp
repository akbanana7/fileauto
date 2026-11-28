#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    qputenv("QT_QUICK_CONTROLS_STYLE", "Basic");
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // Load the QML module, which registers Counter for use in its QML files.
    engine.loadFromModule("FileAuto", "Main");

    return app.exec();
}