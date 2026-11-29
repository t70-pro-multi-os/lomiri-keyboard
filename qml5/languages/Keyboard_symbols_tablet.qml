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

// The symbols pages in Android's keyboard arrangement for tablets
// (KeyboardContainer.tabletArrangement): Keyboard_symbols.qml's keys, with
// backspace at the end of the first row, enter at the end of the second,
// the page key at both ends of the third, and ABC at both ends of the
// bottom row before the hide-keyboard key. Split, the halves part after
// the fifth key of the first two rows.
//
// The symbols pages, as Android's keyboard (Gboard) lays them out. Page 1
// ("?123", label) has the digits and the common symbols, the local
// currency (₩ with the Korean layout, $ otherwise) among them; page 2
// ("=\<", shifted) the rest. The key at the start of the third row turns
// the page, "ABC" (가나다 with Korean) goes back to the letters. A long press
// gives related symbols (- – — ·, ( [ { <, ...), the first one shown in the
// key's corner.
KeyPad {
    anchors.fill: parent

    content: c1
    fitRows: true

    readonly property bool korean: maliit_input_method.activeLanguage === "ko"
    readonly property string currency: korean ? "₩" : "$"
    readonly property var otherCurrencies: korean ? ["$", "€", "£", "¥", "¢", "₹"] : ["€", "£", "¥", "₩", "¢", "₹"]

    Column {
        id: c1
        anchors.fill: parent
        anchors.margins: 0;

        spacing: 0

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "1"; shifted: "~"; extended: ["¹", "½", "⅓", "¼", "⅛"]; extendedShifted: ["≈"]; splitSide: -1; }
            CharKey { label: "2"; shifted: "`"; extended: ["²", "⅔"]; splitSide: -1; }
            CharKey { label: "3"; shifted: "|"; extended: ["³", "¾", "⅜"]; extendedShifted: ["¦"]; splitSide: -1; }
            CharKey { label: "4"; shifted: "•"; extended: ["⁴"]; extendedShifted: ["·", "♪", "♥", "♠", "♦", "♣"]; splitSide: -1; }
            CharKey { label: "5"; shifted: "√"; extended: ["⅝"]; splitSide: -1; }
            CharKey { label: "6"; shifted: "π"; extendedShifted: ["Π"]; splitSide: 1; }
            CharKey { label: "7"; shifted: "÷"; extended: ["⅞"]; splitSide: 1; }
            CharKey { label: "8"; shifted: "×"; splitSide: 1; }
            CharKey { label: "9"; shifted: "¶"; extendedShifted: ["§"]; splitSide: 1; }
            CharKey { label: "0"; shifted: "∆"; extended: ["ⁿ", "∅"]; splitSide: 1; }
            BackspaceKey { splitSide: 1; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "@"; shifted: "£"; splitSide: -1; }
            CharKey { label: "#"; shifted: "¢"; extended: ["№"]; splitSide: -1; }
            CharKey { label: currency; shifted: "€"; extended: otherCurrencies; splitSide: -1; }
            CharKey { label: "_"; shifted: "¥"; splitSide: -1; }
            CharKey { label: "&"; shifted: "^"; extended: ["§"]; extendedShifted: ["↑", "↓", "←", "→"]; splitSide: -1; }
            CharKey { label: "-"; shifted: "°"; extended: ["–", "—", "·"]; extendedShifted: ["′", "″"]; splitSide: 1; }
            CharKey { label: "+"; shifted: "="; extended: ["±"]; extendedShifted: ["≠", "≈", "∞"]; splitSide: 1; }
            CharKey { label: "("; shifted: "{"; extended: ["[", "{", "<"]; splitSide: 1; }
            CharKey { label: ")"; shifted: "}"; extended: ["]", "}", ">"]; splitSide: 1; }
            CharKey { label: "/"; shifted: "\\"; extended: ["\\", "|"]; splitSide: 1; }
            ReturnKey { splitSide: 1; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            OneTwoKey { label: "=\\<"; shifted: "?123"; fontSize: units.gu(UI.fontSize); }
            CharKey { label: "*"; shifted: "%"; extended: ["†", "‡", "★"]; extendedShifted: ["‰"]; }
            CharKey { label: "\""; shifted: "©"; extended: ["“", "”", "„", "«", "»"]; }
            CharKey { label: "'"; shifted: "®"; extended: ["‘", "’", "‚", "‹", "›"]; }
            CharKey { label: ":"; shifted: "™"; }
            CharKey { label: ";"; shifted: "✓"; }
            CharKey { label: "!"; shifted: "["; extended: ["¡"]; }
            CharKey { label: "?"; shifted: "]"; extended: ["¿", "‽"]; }
            OneTwoKey { label: "=\\<"; shifted: "?123"; fontSize: units.gu(UI.fontSize); }
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey; label: korean ? "가나다" : "ABC"; shifted: label; anchors.left: parent.left; height: parent.height; }
            CharKey        { id: commaKey;    label: ","; shifted: ",";     anchors.left: symShiftKey.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                                  anchors.left: commaKey.right; anchors.right: dotKey.left; noMagnifier: true; height: parent.height }
            CharKey        { id: dotKey;      label: "."; shifted: ".";     extended: ["…"]; extendedShifted: extended; anchors.right: symShiftKey2.left; height: parent.height; }
            SymbolShiftKey { id: symShiftKey2; label: symShiftKey.label; shifted: label; anchors.right: hideKey.left; height: parent.height; }
            HideKey        { id: hideKey;                                   anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
