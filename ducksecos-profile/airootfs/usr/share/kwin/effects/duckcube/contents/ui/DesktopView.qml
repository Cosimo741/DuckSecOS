/*
    SPDX-FileCopyrightText: 2022 Vlad Zahorodnii <vlad.zahorodnii@kde.org>

    SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
*/

import QtQuick
import org.kde.kwin as KWinComponents

Item {
    id: desktopView

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: {
            const n = desktopView.desktop.x11DesktopNumber;
            return n <= 1 ? "file:///usr/share/backgrounds/ducksecos/ducksecos-wallpaper.png"
                          : "file:///usr/share/backgrounds/ducksecos/ducksecos-wallpaper-" + n + ".png";
        }
    }

    required property QtObject desktop

    Repeater {
        model: KWinComponents.WindowFilterModel {
            activity: KWinComponents.Workspace.currentActivity
            desktop: desktopView.desktop
            screenName: targetScreen.name
            windowModel: KWinComponents.WindowModel {}
        }

        KWinComponents.WindowThumbnail {
            wId: model.window.internalId
            x: model.window.x - targetScreen.geometry.x
            y: model.window.y - targetScreen.geometry.y
            z: model.window.stackingOrder
            visible: !model.window.minimized
        }
    }
}
