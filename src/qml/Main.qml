import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQml
import FileAuto

// The application window hosts the counter display and its controls.
ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "FileAuto"

    header: ToolBar { // Header, basically title at the top of the screen
        height: 75

        Rectangle {
            anchors.fill: parent

            color: "#1A535C"

            Column {
                anchors.centerIn: parent // Center reference is parent
                spacing: 15 // Gap between elements
                

                Text {
                    text: "File Auto"
                    font.bold: true
                    font.pixelSize: 36
                    color: "white"
                }
            }
        }
    }

    // Main body
    Rectangle {
        anchors.fill: parent
        anchors.centerIn: parent
        color: "#4ECDC4"
        
        ColumnLayout {
            width: parent.width
            height: implicitHeight
            anchors.centerIn: parent

            RowLayout {
                Layout.alignment: Qt.AlignCenter
                Layout.preferredWidth: parent.width * 0.6
                Layout.preferredHeight: 50
                spacing: 2

                Button {
                    id: newFileButton

                    text: "New File"
                    font.bold: true
                    font.pixelSize: 20

                    contentItem: Text {
                        text: newFileButton.text
                        font: newFileButton.font

                        color: newFileButton.down ? "white" : "black"

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter                    
                    }

                    background: Rectangle {
                        color: newFileButton.down ? "#555555" : "#F7FFF7"
                        radius: 7
                    }
                }
                Button {
                    id: openFileButton

                    text: "Open File"
                    font.bold: true
                    font.pixelSize: 20

                    contentItem: Text {
                        text: openFileButton.text
                        font: openFileButton.font

                        color: openFileButton.down ? "white" : "black"

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter                    
                    }

                    background: Rectangle {
                        color: openFileButton.down ? "#555555" : "#F7FFF7"
                        radius: 7
                    }
                }
                
            }
            RowLayout { // 2nd Row
                Layout.alignment: Qt.AlignCenter
                Layout.preferredWidth: parent.width * 0.6
                Layout.preferredHeight: 50
                spacing: 5

                Button {
                    id: tempAutoButton
                    text: "Temporary Automation"
                    font.bold: true
                    font.pixelSize: 20

                    contentItem: Text {
                        text: tempAutoButton.text
                        font: tempAutoButton.font

                        color: tempAutoButton.down ? "white" : "black"

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter                    
                    }

                    background: Rectangle {
                        color: tempAutoButton.down ? "#555555" : "#F7FFF7"
                        radius: 7
                    }
                }
            }
        }
    }

    footer: Rectangle {
        implicitHeight: 50
        color: '#007dd0'

        Text {
            anchors.centerIn: parent
            text: "Made by Akram Karoune -- AKA akbanana7\nLicense: MIT (c) 2026" // Copyright notice
            color: "white"
        }
    }


    // // Create the registered C++ type in QML, where its id is statically visible.
    // Counter {
    //     id: counter
    // }

    // Keep the counter display and button centered as a vertical group.
    // Column {
    //     anchors.centerIn: parent
    //     spacing: 15

    //     Text {
    //         // This binding reads the C++ Counter.value property.
    //         // Counter.valueChanged keeps the displayed text in sync.
    //         text: "Counter: " + counter.value
    //         font.pixelSize: 24
    //     }

    //     Button {
    //         text: "Increment"

    //         // Call the C++ method on the Counter instance created above.
    //         onClicked: {
    //             counter.increment()
    //         }
    //     }
    // }
}