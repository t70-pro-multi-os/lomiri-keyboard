/*
 * Copyright 2026 lexia lim
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU Lesser General Public License as published by
 * the Free Software Foundation; version 3.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

import QtQuick 2.4
import "keys/"

// The toolbar in the word suggestions strip when there are no suggestions,
// as Android's keyboards have it (setting toolbar): emoji, keyboard
// settings, paste, the cursor and selection pad, the split layout (tablet,
// landscape) and hiding the keyboard. Each button does what the keyboard
// already does elsewhere: the emoji layout (a language plugin), the
// language menu's Settings, the cursor pad's Paste, holding the space bar,
// the split-keyboard setting, swiping the keyboard down.
Item {
    id: toolbar
    objectName: "keyboardToolbar"

    readonly property bool greeterActive: typeof greeter_status !== "undefined" && greeter_status.greeterActive

    Rectangle {
        anchors.fill: parent
        color: fullScreenItem.theme.backgroundColor
    }

    Row {
        anchors.left: parent.left
        anchors.leftMargin: units.gu(1)
        height: parent.height

        ToolbarButton {
            objectName: "toolbarEmoji"
            height: parent.height
            iconName: "ayatana-indicator-keyboard-emoji"
            visible: fullScreenItem.emojiInstalled
            onClicked: fullScreenItem.showEmoji()
        }
        ToolbarButton {
            objectName: "toolbarSettings"
            height: parent.height
            iconName: "settings"
            visible: !toolbar.greeterActive
            onClicked: {
                Qt.openUrlExternally("settings:///system/language");
                maliit_input_method.hide();
            }
        }
        ToolbarButton {
            objectName: "toolbarPaste"
            height: parent.height
            iconName: "edit-paste"
            onClicked: fullScreenItem.paste()
        }
        ToolbarButton {
            objectName: "toolbarCursor"
            height: parent.height
            iconName: "edit-select-all"
            onClicked: {
                fullScreenItem.cursorSwipe = true;
                fullScreenItem.timerSwipe.restart();
            }
        }
    }

    Row {
        anchors.right: parent.right
        anchors.rightMargin: units.gu(1)
        height: parent.height

        ToolbarButton {
            objectName: "toolbarSplit"
            height: parent.height
            splitIcon: true
            checked: maliit_input_method.splitKeyboard
            visible: fullScreenItem.landscape && fullScreenItem.tablet
            onClicked: maliit_input_method.splitKeyboard = !maliit_input_method.splitKeyboard
        }
        ToolbarButton {
            objectName: "toolbarHide"
            height: parent.height
            iconName: "go-down"
            onClicked: maliit_input_method.hide()
        }
    }
}
