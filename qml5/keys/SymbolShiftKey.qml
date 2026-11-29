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

import "key_constants.js" as UI

ActionKey {
    label: "?123";
    shifted: "?123";
    action: "symbols";

    overridePressArea: true;

    onPressed: {
        if (maliit_input_method.useAudioFeedback)
            audioFeedback.play();

        if (maliit_input_method.useHapticFeedback)
            pressEffect.start();
    }

    // The page switches when the finger lifts: switched on the press, the
    // key's page went away under the finger, and the key, still holding
    // that touch, took no tap the next time its page came back (?123 then
    // ABC then ?123 again did nothing).
    onReleased: {
        if (swipedOut)
            return;
        if (panel.state == "CHARACTERS")
            panel.state = "SYMBOLS";
        else
            panel.state = "CHARACTERS";
    }
}
