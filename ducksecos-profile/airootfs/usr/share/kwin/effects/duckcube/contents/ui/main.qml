/*
    SPDX-FileCopyrightText: 2022 Vlad Zahorodnii <vlad.zahorodnii@kde.org>

    SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
*/

import QtQuick
import org.kde.kirigami as Kirigami
import org.kde.kwin as KWinComponents

KWinComponents.SceneEffect {
    id: effect

    property bool activated: false
    readonly property int animationDuration: 750

    // stored as a property to keep the component alive and cleanup afterwards
    property var mainDelegate: KWinComponents.Workspace.desktops.length < 3 ? Qt.createComponent("PlaceholderView.qml") : Qt.createComponent("ScreenView.qml")
    delegate: mainDelegate
    Instantiator {
        model: effect.configuration.BorderActivate
        KWinComponents.ScreenEdgeHandler {
            mode: KWinComponents.ScreenEdgeHandler.Pointer
            edge: modelData
            onActivated: toggle();
        }
    }

    Instantiator {
        model: effect.configuration.TouchBorderActivate
        KWinComponents.ScreenEdgeHandler {
            mode: KWinComponents.ScreenEdgeHandler.Touch
            edge: modelData
            onActivated: toggle();
        }
    }

    KWinComponents.ShortcutHandler {
        name: "DuckCube"
        text: "Toggle DuckSec Cube"
        sequence: "Meta+C"
        onActivated: toggle();
    }
    KWinComponents.ShortcutHandler {
        name: "DuckCubeRight"
        text: "Rotate DuckSec Cube Right"
        sequence: "Ctrl+Alt+Right"
        onActivated: rotateAndSwitch(1);
    }
    KWinComponents.ShortcutHandler {
        name: "DuckCubeLeft"
        text: "Rotate DuckSec Cube Left"
        sequence: "Ctrl+Alt+Left"
        onActivated: rotateAndSwitch(-1);
    }
    property int pendingDirection: 0
    property int switchRequest: 0
    function rotateAndSwitch(direction) {
        pendingDirection = direction;
        if (!activated) activate();
        switchRequest++;
    }

    Timer {
        id: deactivateTimer
        interval: effect.animationDuration
        onTriggered: effect.visible = false
    }

    function toggle() {
        if (activated) {
            deactivate();
        } else {
            activate();
        }
    }

    function activate() {
        if (activated || deactivateTimer.running) {
            return;
        }
        visible = true;
        activated = true;
    }

    function deactivate() {
        if (!activated) {
            return;
        }
        activated = false;
        deactivateTimer.start();
    }
}
