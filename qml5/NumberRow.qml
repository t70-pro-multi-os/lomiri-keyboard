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

// The digits 1 to 0 above the letters (setting number-row), as Android's
// keyboards have them; a long press gives the symbol of the digit's key
// with Shift on a PC keyboard first (1 !, 2 @, 3 #, ...), shown in the
// key's corner. Keys of the layout's width, split like the layout's rows.
Row {
    id: numberRow

    // A digit ends what is being composed: a Korean syllable or a word
    // goes out with the digit after it, as the Korean layout's own
    // punctuation keys do (HCharKey).
    QtObject {
        id: digitHandler
        function onKeyReleased(keyString, action) {
            maliit_input_method.preedit = maliit_input_method.preedit + keyString;
            event_handler.onKeyReleased("", "commit");
        }
    }

    CharKey { label: "1"; shifted: "1"; extended: ["!", "¹", "½", "⅓", "¼", "⅛"]; extendedShifted: extended; leftSide: true; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "2"; shifted: "2"; extended: ["@", "²", "⅔"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "3"; shifted: "3"; extended: ["#", "³", "¾", "⅜"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "4"; shifted: "4"; extended: ["$", "⁴", "₩", "€", "£", "¥"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "5"; shifted: "5"; extended: ["%", "⅝", "‰"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "6"; shifted: "6"; extended: ["^"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "7"; shifted: "7"; extended: ["&", "⅞"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "8"; shifted: "8"; extended: ["*", "∞"]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "9"; shifted: "9"; extended: ["("]; extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "0"; shifted: "0"; extended: [")", "ⁿ", "∅"]; extendedShifted: extended; rightSide: true; allowPreeditHandler: true; preeditHandler: digitHandler }
}
