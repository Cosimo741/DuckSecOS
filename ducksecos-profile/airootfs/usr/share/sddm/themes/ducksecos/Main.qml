import QtQuick
import QtQuick.Controls
import SddmComponents 2.0

Rectangle {
    width: 1920; height: 1080
    color: "#0a1620"
    Image {
        anchors.fill: parent
        source: config.background
        fillMode: Image.PreserveAspectCrop
    }
    Column {
        anchors.centerIn: parent
        spacing: 18
        Image {
            source: "duck.png"; width: 220; height: 220
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: "DuckSecOS"; color: "white"; font.bold: true; font.pixelSize: 44
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: "made by DuckSec"; color: "#a5f3fc"; font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }
        TextField {
            id: userField; width: 320; placeholderText: "User"
            text: userModel.lastUser
            anchors.horizontalCenter: parent.horizontalCenter
        }
        TextField {
            id: passField; width: 320; placeholderText: "Password"
            echoMode: TextInput.Password
            anchors.horizontalCenter: parent.horizontalCenter
            onAccepted: sddm.login(userField.text, passField.text, sessionModel.lastIndex)
        }
        Button {
            text: "Login"; width: 320
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: sddm.login(userField.text, passField.text, sessionModel.lastIndex)
        }
        Text {
            id: errorLabel; color: "#fda4af"; font.pixelSize: 16
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
    Connections {
        target: sddm
        function onLoginFailed() { errorLabel.text = "Login failed"; passField.text = ""; }
    }
    Component.onCompleted: passField.forceActiveFocus()
}
