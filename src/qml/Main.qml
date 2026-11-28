import QtQuick
import QtQuick.Controls
import FlowForge

// The application window hosts the counter display and its controls.
ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "FLOWFORGE"

    // Create the registered C++ type in QML, where its id is statically visible.
    Counter {
        id: counter
    }

    // Keep the counter display and button centered as a vertical group.
    Column {
        anchors.centerIn: parent
        spacing: 15

        Text {
            // This binding reads the C++ Counter.value property.
            // Counter.valueChanged keeps the displayed text in sync.
            text: "Counter: " + counter.value
            font.pixelSize: 24
        }

        Button {
            text: "Increment"

            // Call the C++ method on the Counter instance created above.
            onClicked: {
                counter.increment()
            }
        }
    }
}