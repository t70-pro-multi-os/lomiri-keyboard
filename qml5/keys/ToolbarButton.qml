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
import Lomiri.Components 1.3

// A button of the keyboard's toolbar (KeyboardToolbar): a theme icon, or
// the split keyboard's two halves drawn when splitIcon is set.
Item {
    id: button

    property string iconName: ""
    property bool splitIcon: false
    property bool checked: false
    signal clicked()

    width: height * 1.3

    Rectangle {
        anchors.fill: parent
        anchors.margins: units.dp(3)
        radius: units.dp(4)
        color: mouse.pressed ? fullScreenItem.theme.charKeyPressedColor
             : button.checked ? fullScreenItem.theme.actionKeyColor : "transparent"
    }

    Icon {
        visible: !button.splitIcon
        anchors.centerIn: parent
        width: units.gu(2.5)
        height: width
        name: button.iconName
        color: fullScreenItem.theme.fontColor
    }

    Row {
        visible: button.splitIcon
        anchors.centerIn: parent
        spacing: units.gu(0.6)
        Repeater {
            model: 2
            Rectangle {
                width: units.gu(1.1)
                height: units.gu(1.8)
                radius: units.dp(2)
                color: "transparent"
                border.width: units.dp(1.5)
                border.color: fullScreenItem.theme.fontColor
            }
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        onPressed: fullScreenItem.keyFeedback()
        onClicked: button.clicked()
    }
}
