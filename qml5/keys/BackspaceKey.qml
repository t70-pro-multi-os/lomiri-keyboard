/*
 * Copyright 2013 Canonical Ltd.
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

ActionKey {
    iconNormal: "erase";
    iconShifted: "erase";
    iconCapsLock: "erase";
    action: "backspace";

    // Pressing starts the editor's backspace (deleted on release, repeated
    // while held), as CharKey does for it; a slide to the left selects words
    // to delete instead (BackspaceSwipe).
    overridePressArea: true

    BackspaceSwipe { id: swipe }

    onPressed: {
        if (maliit_input_method.useAudioFeedback)
            audioFeedback.play();
        if (maliit_input_method.useHapticFeedback)
            pressEffect.start();
        swipe.pressed(touchX);
        event_handler.onKeyPressed("", action);
    }
    onTouchXChanged: {
        if (currentlyPressed)
            swipe.moved(touchX);
    }
    onReleased: {
        if (swipe.released())
            return;
        event_handler.onKeyReleased("", action);
    }
}
