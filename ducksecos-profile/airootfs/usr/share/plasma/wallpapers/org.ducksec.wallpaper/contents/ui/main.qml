import QtQuick
import QtQuick.Controls as QQC2
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root
    // Clean background only (no duck/text baked in): QML draws them once below.
    // v0.2 bug: fallback.png already contained duck+text, so they appeared doubled.
    Image {
        anchors.fill: parent
        source: Qt.resolvedUrl("../images/background.png")
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
    }
    // Slow breathing teal glow, hue follows time of day.
    Rectangle {
        id: glow
        width: parent.width * 0.9; height: width
        x: parent.width * 0.55; y: -height * 0.55
        radius: width / 2
        color: Qt.hsla(glowHue, 0.75, 0.55, 0.16)
        property real glowHue: 0.48
        SequentialAnimation on opacity {
            loops: Animation.Infinite
            NumberAnimation { from: 0.55; to: 1.0; duration: 6000; easing.type: Easing.InOutSine }
            NumberAnimation { from: 1.0; to: 0.55; duration: 6000; easing.type: Easing.InOutSine }
        }
    }
    // Rising bubbles (lightweight, no shader, VM-safe).
    Repeater {
        model: 36
        delegate: Rectangle {
            width: 3 + (index % 5) * 2; height: width; radius: width / 2
            color: Qt.rgba(1, 1, 1, 0.20)
            x: (index * 173) % Math.max(root.width, 1)
            y: root.height
            NumberAnimation on y {
                from: root.height + 20; to: -30
                duration: 14000 + (index % 7) * 3500
                loops: Animation.Infinite
                easing.type: Easing.Linear
            }
        }
    }
    // The duck, top right, gentle bobbing.
    Image {
        id: duck
        source: Qt.resolvedUrl("../images/duck.png")
        width: Math.min(parent.width, parent.height) * 0.30
        height: width
        x: parent.width - width - parent.width * 0.045
        property real baseY: parent.height * 0.06
        y: baseY
        smooth: true
        SequentialAnimation on y {
            loops: Animation.Infinite
            NumberAnimation { from: duck.baseY; to: duck.baseY + 14; duration: 3200; easing.type: Easing.InOutSine }
            NumberAnimation { from: duck.baseY + 14; to: duck.baseY; duration: 3200; easing.type: Easing.InOutSine }
        }
    }
    Text {
        text: "DuckSecOS"
        color: "white"; font.bold: true
        font.pixelSize: Math.max(28, parent.height * 0.055)
        x: duck.x + duck.width - width
        y: duck.baseY + duck.height + 18
    }
    Text {
        text: "made by DuckSec"
        color: "#a5f3fc"
        font.pixelSize: Math.max(15, parent.height * 0.026)
        x: duck.x + duck.width - width
        y: duck.baseY + duck.height + 18 + Math.max(34, parent.height * 0.065)
    }
    Timer {
        interval: 60000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            var h = new Date().getHours();
            // night violet -> morning teal -> evening magenta tint
            glow.glowHue = (h < 6 || h >= 22) ? 0.75 : (h < 12 ? 0.48 : (h < 19 ? 0.52 : 0.85));
        }
    }
}
