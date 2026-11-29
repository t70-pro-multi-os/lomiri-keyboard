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
import "keys/locale_symbols.js" as L

// The digits 1 to 0 above the letters (setting number-row), as Android's
// keyboards have them; a long press gives the symbol of the digit's key
// with Shift on a PC keyboard first (1 !, 2 @, 3 #, ...), shown in the
// key's corner, or the script's own digit first where it has one (Arabic,
// Persian, Bengali, Thai; locale_symbols.js). Keys of the layout's width,
// split like the layout's rows.
Row {
    id: numberRow

    readonly property string lang: maliit_input_method.activeLanguage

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

    CharKey { label: "1"; shifted: "1"; extended: L.digitVariants(numberRow.lang, 1, ["!", "¹", "½", "⅓", "¼", "⅛"]); extendedShifted: extended; leftSide: true; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "2"; shifted: "2"; extended: L.digitVariants(numberRow.lang, 2, ["@", "²", "⅔"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "3"; shifted: "3"; extended: L.digitVariants(numberRow.lang, 3, ["#", "³", "¾", "⅜"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "4"; shifted: "4"; extended: L.digitVariants(numberRow.lang, 4, ["$", "⁴", "₩", "€", "£", "¥"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "5"; shifted: "5"; extended: L.digitVariants(numberRow.lang, 5, ["%", "⅝", "‰"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "6"; shifted: "6"; extended: L.digitVariants(numberRow.lang, 6, ["^"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "7"; shifted: "7"; extended: L.digitVariants(numberRow.lang, 7, ["&", "⅞"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "8"; shifted: "8"; extended: L.digitVariants(numberRow.lang, 8, ["*", "∞"]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "9"; shifted: "9"; extended: L.digitVariants(numberRow.lang, 9, ["("]); extendedShifted: extended; allowPreeditHandler: true; preeditHandler: digitHandler }
    CharKey { label: "0"; shifted: "0"; extended: L.digitVariants(numberRow.lang, 0, [")", "ⁿ", "∅"]); extendedShifted: extended; rightSide: true; allowPreeditHandler: true; preeditHandler: digitHandler }
}
