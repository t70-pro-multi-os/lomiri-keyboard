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

// The symbols pages in Android's keyboard arrangement for tablets
// (KeyboardContainer.tabletArrangement): Keyboard_symbols.qml's keys, with
// backspace at the end of the first row, enter at the end of the second,
// the page key at both ends of the third, and the key back to the letters
// at both ends of the bottom row before the hide-keyboard key. Split, the
// halves part after the fifth key of the first two rows.
KeyPad {
    anchors.fill: parent

    content: c1
    fitRows: true

    readonly property string lang: maliit_input_method.activeLanguage

    Column {
        id: c1
        anchors.fill: parent
        anchors.margins: 0;

        spacing: 0

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "1"; shifted: L.mark(lang, "~"); extended: L.digitVariants(lang, 1, ["¹", "½", "⅓", "¼", "⅛"]); extendedShifted: L.markVariants(lang, "~", ["≈"]); splitSide: -1; }
            CharKey { label: "2"; shifted: L.mark(lang, "`"); extended: L.digitVariants(lang, 2, ["²", "⅔"]); extendedShifted: L.markVariants(lang, "`", []); splitSide: -1; }
            CharKey { label: "3"; shifted: L.mark(lang, "|"); extended: L.digitVariants(lang, 3, ["³", "¾", "⅜"]); extendedShifted: L.markVariants(lang, "|", ["¦"]); splitSide: -1; }
            CharKey { label: "4"; shifted: L.mark(lang, "•"); extended: L.digitVariants(lang, 4, ["⁴"]); extendedShifted: L.markVariants(lang, "•", ["·", "♪", "♥", "♠", "♦", "♣"]); splitSide: -1; }
            CharKey { label: "5"; shifted: L.mark(lang, "√"); extended: L.digitVariants(lang, 5, ["⅝"]); extendedShifted: L.markVariants(lang, "√", []); splitSide: -1; }
            CharKey { label: "6"; shifted: L.mark(lang, "π"); extended: L.digitVariants(lang, 6, []); extendedShifted: L.markVariants(lang, "π", ["Π"]); splitSide: 1; }
            CharKey { label: "7"; shifted: L.mark(lang, "÷"); extended: L.digitVariants(lang, 7, ["⅞"]); extendedShifted: L.markVariants(lang, "÷", []); splitSide: 1; }
            CharKey { label: "8"; shifted: L.mark(lang, "×"); extended: L.digitVariants(lang, 8, []); extendedShifted: L.markVariants(lang, "×", []); splitSide: 1; }
            CharKey { label: "9"; shifted: L.mark(lang, "¶"); extended: L.digitVariants(lang, 9, []); extendedShifted: L.markVariants(lang, "¶", ["§"]); splitSide: 1; }
            CharKey { label: "0"; shifted: L.mark(lang, "∆"); extended: L.digitVariants(lang, 0, ["ⁿ", "∅"]); extendedShifted: L.markVariants(lang, "∆", []); splitSide: 1; }
            BackspaceKey { splitSide: 1; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: L.mark(lang, "@"); shifted: L.mark(lang, "£"); extended: L.markVariants(lang, "@", []); extendedShifted: L.markVariants(lang, "£", []); splitSide: -1; }
            CharKey { label: L.mark(lang, "#"); shifted: L.mark(lang, "¢"); extended: L.markVariants(lang, "#", ["№"]); extendedShifted: L.markVariants(lang, "¢", []); splitSide: -1; }
            CharKey { label: L.currency(lang); shifted: L.mark(lang, "€"); extended: L.otherCurrencies(lang); extendedShifted: L.markVariants(lang, "€", []); splitSide: -1; }
            CharKey { label: L.mark(lang, "_"); shifted: L.mark(lang, "¥"); extended: L.markVariants(lang, "_", []); extendedShifted: L.markVariants(lang, "¥", []); splitSide: -1; }
            CharKey { label: L.mark(lang, "&"); shifted: L.mark(lang, "^"); extended: L.markVariants(lang, "&", ["§"]); extendedShifted: L.markVariants(lang, "^", ["↑", "↓", "←", "→"]); splitSide: -1; }
            CharKey { label: L.mark(lang, "-"); shifted: L.mark(lang, "°"); extended: L.markVariants(lang, "-", ["–", "—", "·"]); extendedShifted: L.markVariants(lang, "°", ["′", "″"]); splitSide: 1; }
            CharKey { label: L.mark(lang, "+"); shifted: L.mark(lang, "="); extended: L.markVariants(lang, "+", ["±"]); extendedShifted: L.markVariants(lang, "=", ["≠", "≈", "∞"]); splitSide: 1; }
            CharKey { label: L.mark(lang, "("); shifted: L.mark(lang, "{"); extended: L.markVariants(lang, "(", ["[", "{", "<"]); extendedShifted: L.markVariants(lang, "{", []); splitSide: 1; }
            CharKey { label: L.mark(lang, ")"); shifted: L.mark(lang, "}"); extended: L.markVariants(lang, ")", ["]", "}", ">"]); extendedShifted: L.markVariants(lang, "}", []); splitSide: 1; }
            CharKey { label: L.mark(lang, "/"); shifted: L.mark(lang, "\\"); extended: L.markVariants(lang, "/", ["\\", "|"]); extendedShifted: L.markVariants(lang, "\\", []); splitSide: 1; }
            ReturnKey { splitSide: 1; }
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
            OneTwoKey { label: "=\\<"; shifted: "?123"; fontSize: units.gu(UI.fontSize); }
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey; label: L.lettersLabel(lang); shifted: label; anchors.left: parent.left; height: parent.height; }
            CharKey        { id: commaKey;    label: L.mark(lang, ","); shifted: label; extended: L.markVariants(lang, ",", []); extendedShifted: extended; anchors.left: symShiftKey.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                                  anchors.left: commaKey.right; anchors.right: dotKey.left; noMagnifier: true; height: parent.height }
            CharKey        { id: dotKey;      label: L.mark(lang, "."); shifted: label; extended: L.markVariants(lang, ".", ["…"]); extendedShifted: extended; anchors.right: symShiftKey2.left; height: parent.height; }
            SymbolShiftKey { id: symShiftKey2; label: symShiftKey.label; shifted: label; anchors.right: hideKey.left; height: parent.height; }
            HideKey        { id: hideKey;                                   anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
