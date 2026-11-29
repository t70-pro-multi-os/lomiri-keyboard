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
import "keys/key_constants.js" as UI

// A row of PC keys above the keys, for terminals and desktop programs:
// Esc, Tab, Ctrl, Alt, Fn, Home, End, Page Up, Page Down and the arrows.
// Fn turns the row into F1 to F12. Ctrl and Alt hold for the next key
// (tap) or until tapped again (double tap); a character key typed while
// they are held goes out as the key with its modifiers (Ctrl+C, Alt+F, ...)
// through fullScreenItem.sendCommandKey().
Item {
    id: row

    property bool fnShown: false

    readonly property var mainKeys: [
        { label: "Esc", key: "Esc" },
        { label: "Tab", key: "Tab" },
        { label: "Ctrl", modifier: "ctrl" },
        { label: "Alt", modifier: "alt" },
        { label: "Fn", fn: true },
        { label: "Home", key: "Home" },
        { label: "End", key: "End" },
        { label: "PgUp", key: "PgUp" },
        { label: "PgDn", key: "PgDown" },
        { label: "←", key: "Left" },
        { label: "↓", key: "Down" },
        { label: "↑", key: "Up" },
        { label: "→", key: "Right" }
    ]
    readonly property var fnKeys: {
        var keys = [{ label: "Fn", fn: true }];
        for (var i = 1; i <= 12; i++)
            keys.push({ label: "F" + i, key: "F" + i });
        return keys;
    }
    readonly property var keys: fnShown ? fnKeys : mainKeys

    Rectangle {
        anchors.fill: parent
        color: fullScreenItem.theme.backgroundColor
    }

    Row {
        anchors.fill: parent

        Repeater {
            model: row.keys

            delegate: Item {
                id: cell

                readonly property var spec: modelData
                readonly property int state_: spec.modifier === "ctrl" ? fullScreenItem.ctrlModifier
                                            : spec.modifier === "alt" ? fullScreenItem.altModifier
                                            : spec.fn ? (row.fnShown ? 1 : 0) : 0

                width: row.width / row.keys.length
                height: row.height

                Rectangle {
                    anchors.fill: parent
                    anchors.margins: units.dp(2)
                    radius: units.dp(4)
                    color: mouse.pressed || cell.state_ === 2 ? fullScreenItem.theme.actionKeyPressedColor
                         : cell.state_ === 1 ? fullScreenItem.theme.selectionColor
                         : fullScreenItem.theme.actionKeyColor
                    border.width: fullScreenItem.theme.keyBorderEnabled ? units.dp(1) : 0
                    border.color: fullScreenItem.theme.actionKeyBorderColor

                    // The label grows with the row's height (the keyboard
                    // height setting); a longer one (Home, PgUp) shrinks
                    // only as far as it must to fit the key's width.
                    Text {
                        objectName: "commandKeyLabel"
                        anchors.fill: parent
                        anchors.leftMargin: units.dp(3)
                        anchors.rightMargin: units.dp(3)
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        text: cell.spec.label
                        color: fullScreenItem.theme.fontColor
                        font.family: UI.fontFamily
                        font.pixelSize: parent.height * 0.45
                        fontSizeMode: Text.HorizontalFit
                        minimumPixelSize: units.dp(8)
                        font.weight: Font.Light
                    }
                    // A held modifier is underlined, a locked one boxed.
                    Rectangle {
                        visible: cell.state_ === 2
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: units.dp(3)
                        width: parent.width * 0.5
                        height: units.dp(2)
                        color: fullScreenItem.theme.fontColor
                    }
                }

                MouseArea {
                    id: mouse
                    anchors.fill: parent

                    property double lastTap: 0

                    onPressed: fullScreenItem.keyFeedback()
                    onClicked: {
                        var spec = cell.spec;
                        if (spec.fn) {
                            row.fnShown = !row.fnShown;
                        } else if (spec.modifier) {
                            var now = Date.now();
                            var doubleTap = now - lastTap < 400;
                            lastTap = now;
                            var current = spec.modifier === "ctrl" ? fullScreenItem.ctrlModifier
                                                                   : fullScreenItem.altModifier;
                            // off -> held for one key -> locked (double tap) -> off
                            var next = current === 0 ? 1 : (current === 1 && doubleTap ? 2 : 0);
                            if (spec.modifier === "ctrl")
                                fullScreenItem.ctrlModifier = next;
                            else
                                fullScreenItem.altModifier = next;
                        } else {
                            fullScreenItem.sendCommandKey(spec.key);
                        }
                    }
                    // Arrows, Page Up/Down and Esc repeat while held.
                    onPressAndHold: {
                        if (cell.spec.key) {
                            fullScreenItem.sendCommandKey(cell.spec.key);
                            repeat.start();
                        }
                    }
                    onReleased: repeat.stop()
                    onCanceled: repeat.stop()

                    Timer {
                        id: repeat
                        interval: 80
                        repeat: true
                        onTriggered: fullScreenItem.sendCommandKey(cell.spec.key)
                    }
                }
            }
        }
    }
}
