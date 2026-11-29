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

            CharKey { label: "1"; shifted: "~"; extended: ["¹", "½", "⅓", "¼", "⅛"]; extendedShifted: ["≈"]; leftSide: true; }
            CharKey { label: "2"; shifted: "`"; extended: ["²", "⅔"]; }
            CharKey { label: "3"; shifted: "|"; extended: ["³", "¾", "⅜"]; extendedShifted: ["¦"]; }
            CharKey { label: "4"; shifted: "•"; extended: ["⁴"]; extendedShifted: ["·", "♪", "♥", "♠", "♦", "♣"]; }
            CharKey { label: "5"; shifted: "√"; extended: ["⅝"]; }
            CharKey { label: "6"; shifted: "π"; extendedShifted: ["Π"]; }
            CharKey { label: "7"; shifted: "÷"; extended: ["⅞"]; }
            CharKey { label: "8"; shifted: "×"; }
            CharKey { label: "9"; shifted: "¶"; extendedShifted: ["§"]; }
            CharKey { label: "0"; shifted: "∆"; extended: ["ⁿ", "∅"]; rightSide: true; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "@"; shifted: "£"; leftSide: true; }
            CharKey { label: "#"; shifted: "¢"; extended: ["№"]; }
            CharKey { label: currency; shifted: "€"; extended: otherCurrencies; }
            CharKey { label: "_"; shifted: "¥"; }
            CharKey { label: "&"; shifted: "^"; extended: ["§"]; extendedShifted: ["↑", "↓", "←", "→"]; }
            CharKey { label: "-"; shifted: "°"; extended: ["–", "—", "·"]; extendedShifted: ["′", "″"]; }
            CharKey { label: "+"; shifted: "="; extended: ["±"]; extendedShifted: ["≠", "≈", "∞"]; }
            CharKey { label: "("; shifted: "{"; extended: ["[", "{", "<"]; }
            CharKey { label: ")"; shifted: "}"; extended: ["]", "}", ">"]; }
            CharKey { label: "/"; shifted: "\\"; extended: ["\\", "|"]; rightSide: true; }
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
            BackspaceKey {}
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey; label: korean ? "가나다" : "ABC"; shifted: label; anchors.left: parent.left; height: parent.height; }
            CharKey        { id: commaKey;    label: ","; shifted: ",";     anchors.left: symShiftKey.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                                  anchors.left: commaKey.right; anchors.right: dotKey.left; noMagnifier: true; height: parent.height }
            CharKey        { id: dotKey;      label: "."; shifted: ".";     extended: ["…"]; extendedShifted: extended; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                                  anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
