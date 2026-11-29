/*
 * Copyright 2013 Canonical Ltd.
 * Copyright 2021 Abdullah AL Shohag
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

import QtQml 2.4
import QtQuick 2.4
import keys 1.0
import "keys"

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

            CharKey { label: "দ"; extended: ["1", "ধ"]; shifted: "ঢ"; extendedShifted: ["1"]; }
            CharKey { label: "ূ"; extended: ["2", "ঊ"]; shifted: "ঊ"; extendedShifted: ["2"]; }
            CharKey { label: "ী"; extended: ["3", "ঈ"]; shifted: "ঈ"; extendedShifted: ["3"]; }
            CharKey { label: "র"; extended: ["4", "ড়"]; shifted: "ড়"; extendedShifted: ["4", "র্"]; }
            CharKey { label: "ট"; extended: ["5", "ঠ"]; shifted: "ঠ"; extendedShifted: ["5"]; }
            CharKey { label: "এ"; extended: ["6", "ঐ"]; shifted: "ঐ"; extendedShifted: ["6", "ঞ"]; }
            CharKey { label: "ু"; extended: ["7", "উ"]; shifted: "উ"; extendedShifted: ["7", "ৎ"]; }
            CharKey { label: "ি"; extended: ["8", "ই"]; shifted: "ই"; extendedShifted: ["8"]; }
            CharKey { label: "ও"; extended: ["9", "ঔ"]; shifted: "ঔ"; extendedShifted: ["9"]; }
            CharKey { label: "প"; extended: ["0", "ফ"]; shifted: "ফ"; extendedShifted: ["0"]; }
            CharKey { label: "ে"; extended: ["ৈ"]; shifted: "ৈ"; }
            CharKey { label: "ো"; extended: ["ৌ"]; shifted: "ৌ"; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "া"; extended: ["@", "অ"]; shifted: "অ"; extendedShifted: ["@"]; }
            CharKey { label: "স"; extended: ["#", "ষ"]; shifted: "ষ"; extendedShifted: ["#"]; }
            CharKey { label: "ড"; extended: ["₹", "ঢ"]; shifted: "ঢ"; extendedShifted: ["₹"]; }
            CharKey { label: "ত"; extended: ["_", "থ"]; shifted: "থ"; extendedShifted: ["_"]; }
            CharKey { label: "গ"; extended: ["&", "ঘ"]; shifted: "ঘ"; extendedShifted: ["&"]; }
            CharKey { label: "হ"; extended: ["-", "ঃ"]; shifted: "ঃ"; extendedShifted: ["-"]; }
            CharKey { label: "জ"; extended: ["+", "ঝ"]; shifted: "ঝ"; extendedShifted: ["+"]; }
            CharKey { label: "ক"; extended: ["(", "খ"]; shifted: "খ"; extendedShifted: ["("]; }
            CharKey { label: "ল"; extended: [")", "ং"]; shifted: "ং"; extendedShifted: [")"]; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ShiftKey {}
            CharKey { label: "য়"; extended: ["*", "্য"]; shifted: "য"; extendedShifted: ["*", "্য"]; }
            CharKey { label: "শ"; extended: ["\"", "ঢ়"]; shifted: "ঢ়"; extendedShifted: ["\""]; }
            CharKey { label: "চ"; extended: ["'", "ছ"]; shifted: "ছ"; extendedShifted: ["'"]; }
            CharKey { label: "আ"; extended: [":", "ঋ"]; shifted: "ঝ"; extendedShifted: [":"]; }
            CharKey { label: "ব"; extended: [";", "ভ"]; shifted: "ভ"; extendedShifted: [";"]; }
            CharKey { label: "ন"; extended: ["!", "ণ"]; shifted: "ণ"; extendedShifted: ["!"]; }
            CharKey { label: "ম"; extended: ["?", "ঙ"]; shifted: "ঙ"; extendedShifted: ["?"]; }
            CharKey { label: "ৃ"; extended: [""]; shifted: "ৃ"; }
            CharKey { label: "্"; extended: ["ঁ"]; shifted: "্"; extendedShifted: ["ঁ"]; }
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
            UrlKey         { id: urlKey; label: ".com"; extended: [".com.bd", ".net", ".org", ".edu", ".gov", ".ac.bd", ".bd"]; anchors.right: dotKey.left; height: parent.height; }
            CharKey        { id: dotKey;      label: "।"; shifted: "."; extended: ["?", "-", "_", "!", "+", "%","#","/"]; extendedShifted: ["?", "-", "_", "!", "+", "%","#","/"]; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                               anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
