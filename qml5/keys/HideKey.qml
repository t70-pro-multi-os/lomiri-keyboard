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

// Hides the keyboard: the bottom row's last key in the tablet arrangement,
// as on Android's keyboards for tablets.
ActionKey {
    iconNormal: "go-down"
    iconShifted: iconNormal
    iconCapsLock: iconNormal
    action: "hide"
    padding: 0
    width: panel.keyWidth
    overridePressArea: true

    onPressed: fullScreenItem.keyFeedback()
    onReleased: {
        if (!swipedOut)
            maliit_input_method.hide();
    }
}
