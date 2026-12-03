import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQml
import FileAuto


// The application window hosts everything
ApplicationWindow {

    NewFileHandler {
        id: newFileHandler
    }

    OpenFileHandler {
        id: openFileHandler
    }

    visible: true
    width: 800
    height: 600
    title: "FileAuto"

    header: ToolBar { // Header, basically title at the top of the screen
        height: 75

        Rectangle {
            anchors.fill: parent

            color: '#9683ff'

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
        color: '#443c70' // Serves as main body background
        
        RowLayout { // Main body
            width: parent.width
            height: parent.height
            anchors.centerIn: parent

            ColumnLayout { // Left menu
                Layout.preferredWidth: parent.width * 0.15
                Layout.preferredHeight: parent.height
                Layout.margins: 5

                spacing: 5

                Button {
                    id: newFileButton

                    onClicked: newFileHandler.makeNewFile()
                    

                    text: "New File"
                    font.bold: true
                    font.pixelSize: 15

                    contentItem: Text {
                        text: newFileButton.text
                        font: newFileButton.font

                        color: newFileButton.down ? "white" : "black"

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter                    
                    }

                    background: Rectangle {
                        color: newFileButton.down ? "#6458a9" : "#9683ff"
                        radius: 7
                    }
                }
                Button {
                    id: openFileButton

                    onClicked: openFileHandler.initRead("temp.txt")

                    text: "Open File"
                    font.bold: true
                    font.pixelSize: 15

                    contentItem: Text {
                        text: openFileButton.text
                        font: openFileButton.font

                        color: openFileButton.down ? "white" : "black"

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter                    
                    }

                    background: Rectangle {
                        color: openFileButton.down ? '#6458a9' : "#9683ff"
                        radius: 7
                    }
                }
                
            }

            Rectangle { // Main background for editor
                Layout.preferredHeight: parent.height
                Layout.preferredWidth: parent.width * 0.85
                Layout.alignment: Qt.AlignRight

                color: "#FFFFFF"
            }
        }
    }

    footer: Rectangle {
        implicitHeight: 50
        color: '#9683ff'

        Text {
            anchors.centerIn: parent
            text: "Made by Akram Karoune -- AKA akbanana7\nLicense: MIT (c) 2026" // Copyright notice
            color: "white"
        }
    }
}