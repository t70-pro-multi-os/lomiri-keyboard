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
import keys 1.0

KeyPad {
    anchors.fill: parent

    content: c1
    symbols: "languages/Keyboard_symbols.qml"

    Column {
        id: c1
        anchors.fill: parent

        spacing: 0

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "q"; shifted: "Q"; extended: ["1"]; extendedShifted: ["1"]; leftSide: true; }
            CharKey { label: "w"; shifted: "W"; extended: ["2"]; extendedShifted: ["2"] }
            CharKey { label: "f"; shifted: "F"; extended: ["3"]; extendedShifted: ["3"] }
            CharKey { label: "p"; shifted: "P"; extended: ["4"]; extendedShifted: ["4"] }
            CharKey { label: "g"; shifted: "G"; extended: ["5"]; extendedShifted: ["5"] }
            CharKey { label: "j"; shifted: "J"; extended: ["6"]; extendedShifted: ["6"] }
            CharKey { label: "l"; shifted: "L"; extended: ["7"]; extendedShifted: ["7"] }
            CharKey { label: "u"; shifted: "U"; extended: ["8", "û","ù","ú","ü"]; extendedShifted: ["8", "Û","Ù","Ú","Ü"] }
            CharKey { label: "y"; shifted: "Y"; extended: ["9", "ý", "¥"]; extendedShifted: ["9", "Ý", "¥"] }
            CharKey { label: ";"; shifted: ":"; extended: ["0"]; extendedShifted: ["0"]; rightSide: true; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "a"; shifted: "A"; extended: ["@", "ä", "à", "â", "ª", "á", "å", "æ"]; extendedShifted: ["@", "Ä", "À", "Â", "ª", "Á", "Å", "Æ"]; leftSide: true; }
            CharKey { label: "r"; shifted: "R"; extended: ["#"]; extendedShifted: ["#"]; }
            CharKey { label: "s"; shifted: "S"; extended: ["$", "ß"]; extendedShifted: ["$"] }
            CharKey { label: "t"; shifted: "T"; extended: ["_", "þ"]; extendedShifted: ["_", "Þ"] }
            CharKey { label: "d"; shifted: "D"; extended: ["&", "ð"]; extendedShifted: ["&", "Ð"] }
            CharKey { label: "h"; shifted: "H"; extended: ["-"]; extendedShifted: ["-"]; }
            CharKey { label: "n"; shifted: "N"; extended: ["+", "ñ"]; extendedShifted: ["+", "Ñ"] }
            CharKey { label: "e"; shifted: "E"; extended: ["(", "è", "é", "ê", "ë", "€"]; extendedShifted: ["(", "È", "É", "Ê", "Ë", "€"] }
            CharKey { label: "i"; shifted: "I"; extended: [")", "î", "ï", "ì", "í"]; extendedShifted: [")", "Î", "Ï", "Ì", "Í"] }
            CharKey { label: "o"; shifted: "O"; extended: ["ö","ô","ò","ó"]; extendedShifted: ["Ö","Ô","Ò","Ó"]; rightSide: true; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ShiftKey {}
            CharKey { label: "z"; shifted: "Z"; extended: ["*"]; extendedShifted: ["*"]; }
            CharKey { label: "x"; shifted: "X"; extended: ["\""]; extendedShifted: ["\""]; }
            CharKey { label: "c"; shifted: "C"; extended: ["'", "ç"]; extendedShifted: ["'", "Ç"] }
            CharKey { label: "v"; shifted: "V"; extended: [":"]; extendedShifted: [":"]; }
            CharKey { label: "b"; shifted: "B"; extended: [";"]; extendedShifted: [";"]; }
            CharKey { label: "k"; shifted: "K"; extended: ["!"]; extendedShifted: ["!"];}
            CharKey { label: "m"; shifted: "M"; extended: ["?"]; extendedShifted: ["?"]; }
            BackspaceKey {}
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey;                            anchors.left: parent.left; height: parent.height; }
            LanguageKey    { id: languageMenuButton;                     anchors.left: symShiftKey.right; height: parent.height; }
            CharKey        { id: slashKey;    label: "/"; shifted: "/";  anchors.left: languageMenuButton.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                               anchors.left: slashKey.right; anchors.right: urlKey.left; noMagnifier: true; height: parent.height; }
            UrlKey         { id: urlKey; label: ".com"; extended: [".co.uk", ".net", ".org", ".edu", ".gov", ".ac.uk"]; anchors.right: dotKey.left; height: parent.height; }
            CharKey        { id: dotKey;      label: "."; shifted: "."; extended: ["?", "-", "_", "!", "+", "%","#","/"]; extendedShifted: ["?", "-", "_", "!", "+", "%","#","/"]; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                               anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
