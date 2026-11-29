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

// Sliding left from the backspace key, as on Android's keyboards: once the
// finger has moved 2 grid units the key stops repeating and the word before
// the cursor is selected, then one more word for each further step; sliding
// back unselects them. Lifting the finger deletes the selection, or nothing
// when the finger came back to where it started. Setting
// backspace-swipe-delete. The backspace keys call pressed(), moved() and
// released(); released() is true when it handled the release.
QtObject {
    property bool active: false
    property real startX: 0
    property int words: 0
    readonly property real threshold: units.gu(2)
    readonly property real step: units.gu(2.5)

    function pressed(x) {
        startX = x;
        active = false;
        words = 0;
    }

    function moved(x) {
        var distance = startX - x;
        if (!active) {
            if (!maliit_input_method.backspaceSwipeDelete || distance < threshold)
                return;
            active = true;
            event_handler.onKeyExited("", "backspace");
            if (maliit_input_method.preedit !== "")
                event_handler.onKeyReleased("", "commit");
        }
        var target = distance < threshold ? 0 : 1 + Math.floor((distance - threshold) / step);
        while (words < target) {
            event_handler.onKeyReleased("SelectPreviousWord", "keysequence");
            words++;
        }
        while (words > target) {
            event_handler.onKeyReleased("SelectNextWord", "keysequence");
            words--;
        }
    }

    function released() {
        if (!active)
            return false;
        if (words > 0)
            event_handler.onKeyReleased("Backspace", "keycombo");
        active = false;
        words = 0;
        return true;
    }
}
