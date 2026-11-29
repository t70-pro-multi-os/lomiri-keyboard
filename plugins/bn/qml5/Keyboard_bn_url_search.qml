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

            CharKey { label: "ঙ"; extended: ["ং"]; shifted: "ং"; extendedShifted: ["১"]; }
            CharKey { label: "য"; extended: ["য়"]; shifted: "য"; extendedShifted: ["২"]; }
            CharKey { label: "ড"; extended: ["ঢ"]; shifted: "ঢ"; extendedShifted: ["৩"]; }
            CharKey { label: "প"; extended: ["ফ"]; shifted: "ফ"; extendedShifted: ["৪"]; }
            CharKey { label: "ট"; extended: ["ঠ"]; shifted: "ঠ"; extendedShifted: ["৫"]; }
            CharKey { label: "চ"; extended: ["ছ"]; shifted: "ছ"; extendedShifted: ["৬"]; }
            CharKey { label: "জ"; extended: ["ঝ"]; shifted: "ঝ"; extendedShifted: ["৭"]; }
            CharKey { label: "হ"; extended: ["ঞ"]; shifted: "ঞ"; extendedShifted: ["৮"]; }
            CharKey { label: "গ"; extended: ["ঘ"]; shifted: "ঘ"; extendedShifted: ["৯"]; }
            CharKey { label: "ড়"; extended: ["ঢ়"]; shifted: "ঢ়"; extendedShifted: ["০"]; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "ৃ"; extended: ["@", "ঐ"]; shifted: "ঋ"; extendedShifted: ["@"]; }
            CharKey { label: "ু"; extended: ["#", "ঊ"]; shifted: "ূ"; extendedShifted: ["#", "ঊ"] }
            CharKey { label: "ি"; extended: ["₹", "ই"]; shifted: "ী"; extendedShifted: ["₹", "ঈ"] }
            CharKey { label: "ব"; extended: ["_", "ভ"]; shifted: "ভ"; extendedShifted: ["_"]; }
            CharKey { label: "‍্"; shifted: "র্"; extended: ["&"]; extendedShifted: ["&"]; }
            CharKey { label: "া"; extended: ["-", "আ"]; shifted: "অ"; extendedShifted: ["-"]; }
            CharKey { label: "ক"; extended: ["+", "খ"]; shifted: "খ"; extendedShifted: ["+"]; }
            CharKey { label: "ত"; extended: ["(", "ৎ"]; shifted: "থ"; extendedShifted: ["("]; }
            CharKey { label: "দ"; extended: [")", "ধ"]; shifted: "ধ"; extendedShifted: [")"]; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ShiftKey {}
            CharKey { label: "ঁ"; extended: ["*", "ঃ"]; shifted: "ঃ"; extendedShifted: ["*"]; }
            CharKey { label: "ো"; extended: ["\"", "ও"]; shifted: "ৌ"; extendedShifted: ["\"", "ঔ"] ; }
            CharKey { label: "ে"; extended: ["'", "এ"]; shifted: "ৈ"; extendedShifted: ["'", "ঐ"];  }
            CharKey { label: "র"; extended: [":", "ল"]; shifted: " ্র"; extendedShifted: [":"]; }
            CharKey { label: "ন"; extended: [";", "ণ"]; shifted: "ণ"; extendedShifted: [";"]; }
            CharKey { label: "স"; extended: ["!", "ষ"]; shifted: "ষ"; extendedShifted: ["!"]; }
            CharKey { label: "ম"; extended: ["?", "শ"]; shifted: "শ"; extendedShifted: ["?"]; }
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
