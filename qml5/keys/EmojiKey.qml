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

// Opens lomiri-keyboard's emoji layout (its "emoji" language plugin): the
// bottom row's key after the language key in the tablet arrangement, when
// the plugin is installed. Not shown otherwise (no width either).
ActionKey {
    iconNormal: "ayatana-indicator-keyboard-emoji"
    iconShifted: iconNormal
    iconCapsLock: iconNormal
    action: "emoji"
    padding: 0
    visible: fullScreenItem.emojiInstalled
    width: visible ? panel.keyWidth : 0
    overridePressArea: true

    onPressed: fullScreenItem.keyFeedback()
    onReleased: {
        if (!swipedOut)
            fullScreenItem.showEmoji();
    }
}
