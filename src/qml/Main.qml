import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "FLOWFORGE"

    Column {
        anchors.centerIn: parent
        spacing: 15

        Text {
            text: "Counter: " + counter.value
            font.pixelSize: 24
        }

        Button {
            text: "Increment"

            onClicked: {
                counter.increment()
            }
        }
    }
}