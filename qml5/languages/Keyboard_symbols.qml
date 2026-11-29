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
import "../keys"
import "../keys/key_constants.js" as UI
import "../keys/locale_symbols.js" as L

// The symbols pages, as Android's keyboard (Gboard) lays them out, for every
// language that has no symbols of its own. Page 1 ("?123", label) has the
// digits and the common symbols, page 2 ("=\<", shifted) the rest; the key
// at the start of the third row turns the page, the one at the start of
// the bottom row goes back to the letters (ABC, 가나다, АБВ, ...). The
// language's currency comes first (₩, €, ₽, ...; locale_symbols.js), its
// script's punctuation in place of the Latin one (، ؟ ؛ in Arabic and
// Persian, full-width in Chinese and Japanese, । in Bengali) and its digits
// on the digits' long press. A long press gives related symbols, the first
// one in the key's corner.
KeyPad {
    anchors.fill: parent

    content: c1

    readonly property string lang: maliit_input_method.activeLanguage

    Column {
        id: c1
        anchors.fill: parent
        anchors.margins: 0;

        spacing: 0

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "1"; shifted: L.mark(lang, "~"); extended: L.digitVariants(lang, 1, ["¹", "½", "⅓", "¼", "⅛"]); extendedShifted: L.markVariants(lang, "~", ["≈"]); leftSide: true; }
            CharKey { label: "2"; shifted: L.mark(lang, "`"); extended: L.digitVariants(lang, 2, ["²", "⅔"]); extendedShifted: L.markVariants(lang, "`", []); }
            CharKey { label: "3"; shifted: L.mark(lang, "|"); extended: L.digitVariants(lang, 3, ["³", "¾", "⅜"]); extendedShifted: L.markVariants(lang, "|", ["¦"]); }
            CharKey { label: "4"; shifted: L.mark(lang, "•"); extended: L.digitVariants(lang, 4, ["⁴"]); extendedShifted: L.markVariants(lang, "•", ["·", "♪", "♥", "♠", "♦", "♣"]); }
            CharKey { label: "5"; shifted: L.mark(lang, "√"); extended: L.digitVariants(lang, 5, ["⅝"]); extendedShifted: L.markVariants(lang, "√", []); }
            CharKey { label: "6"; shifted: L.mark(lang, "π"); extended: L.digitVariants(lang, 6, []); extendedShifted: L.markVariants(lang, "π", ["Π"]); }
            CharKey { label: "7"; shifted: L.mark(lang, "÷"); extended: L.digitVariants(lang, 7, ["⅞"]); extendedShifted: L.markVariants(lang, "÷", []); }
            CharKey { label: "8"; shifted: L.mark(lang, "×"); extended: L.digitVariants(lang, 8, []); extendedShifted: L.markVariants(lang, "×", []); }
            CharKey { label: "9"; shifted: L.mark(lang, "¶"); extended: L.digitVariants(lang, 9, []); extendedShifted: L.markVariants(lang, "¶", ["§"]); }
            CharKey { label: "0"; shifted: L.mark(lang, "∆"); extended: L.digitVariants(lang, 0, ["ⁿ", "∅"]); extendedShifted: L.markVariants(lang, "∆", []); rightSide: true; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: L.mark(lang, "@"); shifted: L.mark(lang, "£"); extended: L.markVariants(lang, "@", []); extendedShifted: L.markVariants(lang, "£", []); leftSide: true; }
            CharKey { label: L.mark(lang, "#"); shifted: L.mark(lang, "¢"); extended: L.markVariants(lang, "#", ["№"]); extendedShifted: L.markVariants(lang, "¢", []); }
            CharKey { label: L.currency(lang); shifted: L.mark(lang, "€"); extended: L.otherCurrencies(lang); extendedShifted: L.markVariants(lang, "€", []); }
            CharKey { label: L.mark(lang, "_"); shifted: L.mark(lang, "¥"); extended: L.markVariants(lang, "_", []); extendedShifted: L.markVariants(lang, "¥", []); }
            CharKey { label: L.mark(lang, "&"); shifted: L.mark(lang, "^"); extended: L.markVariants(lang, "&", ["§"]); extendedShifted: L.markVariants(lang, "^", ["↑", "↓", "←", "→"]); }
            CharKey { label: L.mark(lang, "-"); shifted: L.mark(lang, "°"); extended: L.markVariants(lang, "-", ["–", "—", "·"]); extendedShifted: L.markVariants(lang, "°", ["′", "″"]); }
            CharKey { label: L.mark(lang, "+"); shifted: L.mark(lang, "="); extended: L.markVariants(lang, "+", ["±"]); extendedShifted: L.markVariants(lang, "=", ["≠", "≈", "∞"]); }
            CharKey { label: L.mark(lang, "("); shifted: L.mark(lang, "{"); extended: L.markVariants(lang, "(", ["[", "{", "<"]); extendedShifted: L.markVariants(lang, "{", []); }
            CharKey { label: L.mark(lang, ")"); shifted: L.mark(lang, "}"); extended: L.markVariants(lang, ")", ["]", "}", ">"]); extendedShifted: L.markVariants(lang, "}", []); }
            CharKey { label: L.mark(lang, "/"); shifted: L.mark(lang, "\\"); extended: L.markVariants(lang, "/", ["\\", "|"]); extendedShifted: L.markVariants(lang, "\\", []); rightSide: true; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            OneTwoKey { label: "=\\<"; shifted: "?123"; fontSize: units.gu(UI.fontSize); }
            CharKey { label: L.mark(lang, "*"); shifted: L.mark(lang, "%"); extended: L.markVariants(lang, "*", ["†", "‡", "★"]); extendedShifted: L.markVariants(lang, "%", ["‰"]); }
            CharKey { label: L.mark(lang, "\""); shifted: L.mark(lang, "©"); extended: L.markVariants(lang, "\"", ["“", "”", "„", "«", "»"]); extendedShifted: L.markVariants(lang, "©", []); }
            CharKey { label: L.mark(lang, "'"); shifted: L.mark(lang, "®"); extended: L.markVariants(lang, "'", ["‘", "’", "‚", "‹", "›"]); extendedShifted: L.markVariants(lang, "®", []); }
            CharKey { label: L.mark(lang, ":"); shifted: L.mark(lang, "™"); extended: L.markVariants(lang, ":", []); extendedShifted: L.markVariants(lang, "™", []); }
            CharKey { label: L.mark(lang, ";"); shifted: L.mark(lang, "✓"); extended: L.markVariants(lang, ";", []); extendedShifted: L.markVariants(lang, "✓", []); }
            CharKey { label: L.mark(lang, "!"); shifted: L.mark(lang, "["); extended: L.markVariants(lang, "!", ["¡"]); extendedShifted: L.markVariants(lang, "[", []); }
            CharKey { label: L.mark(lang, "?"); shifted: L.mark(lang, "]"); extended: L.markVariants(lang, "?", ["¿", "‽"]); extendedShifted: L.markVariants(lang, "]", []); }
            BackspaceKey {}
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey; label: L.lettersLabel(lang); shifted: label; anchors.left: parent.left; height: parent.height; }
            CharKey        { id: commaKey;    label: L.mark(lang, ","); shifted: label; extended: L.markVariants(lang, ",", []); extendedShifted: extended; anchors.left: symShiftKey.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                                  anchors.left: commaKey.right; anchors.right: dotKey.left; noMagnifier: true; height: parent.height }
            CharKey        { id: dotKey;      label: L.mark(lang, "."); shifted: label; extended: L.markVariants(lang, ".", ["…"]); extendedShifted: extended; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                                  anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
