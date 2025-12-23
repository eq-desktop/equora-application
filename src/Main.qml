import QtQuick
import QtQuick.Window
import QtQuick.Controls

ApplicationWindow {
    id: window
    visible: true
    width: 600
    height: 400

    Rectangle {
        id: background
        width: window.width
        height: window.height
        color: "#f00"
        Text {
            anchors.centerIn: parent
            text: "Equora App"
            color: "white"
            font.pixelSize: 20
        }
    }
}