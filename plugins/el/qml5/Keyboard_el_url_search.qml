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

            CharKey { label: ";"; shifted: ":"; extended: ["1"]; extendedShifted: ["1"]; }
            CharKey { label: "ς"; shifted: "Σ"; extended: ["2"]; extendedShifted: ["2"]; }
            CharKey { label: "ε"; shifted: "Ε"; extended: ["3", "έ", "€"]; extendedShifted: ["3", "Έ", "€"] }
            CharKey { label: "ρ"; shifted: "Ρ"; extended: ["4"]; extendedShifted: ["4"]; }
            CharKey { label: "τ"; shifted: "Τ"; extended: ["5"]; extendedShifted: ["5"]; }
            CharKey { label: "υ"; shifted: "Υ"; extended: ["6", "ύ", "ϋ", "ΰ"]; extendedShifted: ["6", "Ύ", "Ϋ"] }
            CharKey { label: "θ"; shifted: "Θ"; extended: ["7"]; extendedShifted: ["7"]; }
            CharKey { label: "ι"; shifted: "Ι"; extended: ["8", "ί", "ϊ", "ΐ"]; extendedShifted: ["8", "Ί", "Ϊ"] }
            CharKey { label: "ο"; shifted: "Ο"; extended: ["9", "ό"]; extendedShifted: ["9", "Ό"] }
            CharKey { label: "π"; shifted: "Π"; extended: ["0"]; extendedShifted: ["0"]; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            CharKey { label: "α"; shifted: "Α"; extended: ["@", "ά"]; extendedShifted: ["@", "Ά"] }
            CharKey { label: "σ"; shifted: "Σ"; extended: ["#", "$"]; extendedShifted: ["#", "$"] }
            CharKey { label: "δ"; shifted: "Δ"; extended: ["€"]; extendedShifted: ["€"]; }
            CharKey { label: "φ"; shifted: "Φ"; extended: ["_"]; extendedShifted: ["_"]; }
            CharKey { label: "γ"; shifted: "Γ"; extended: ["&"]; extendedShifted: ["&"]; }
            CharKey { label: "η"; shifted: "Η"; extended: ["-", "ή"]; extendedShifted: ["-", "Ή"] }
            CharKey { label: "ξ"; shifted: "Ξ"; extended: ["+"]; extendedShifted: ["+"]; }
            CharKey { label: "κ"; shifted: "Κ"; extended: ["("]; extendedShifted: ["("]; }
            CharKey { label: "λ"; shifted: "Λ"; extended: [")"]; extendedShifted: [")"]; }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ShiftKey {}
            CharKey { label: "ζ"; shifted: "Ζ"; extended: ["*"]; extendedShifted: ["*"]; }
            CharKey { label: "χ"; shifted: "Χ"; extended: ["\""]; extendedShifted: ["\""]; }
            CharKey { label: "ψ"; shifted: "Ψ"; extended: ["'"]; extendedShifted: ["'"]; }
            CharKey { label: "ω"; shifted: "Ω"; extended: [":", "ώ"]; extendedShifted: [":", "Ώ"] }
            CharKey { label: "β"; shifted: "Β"; extended: [";"]; extendedShifted: [";"]; }
            CharKey { label: "ν"; shifted: "Ν"; extended: ["!"]; extendedShifted: ["!"]; }
            CharKey { label: "μ"; shifted: "Μ"; extended: ["?"]; extendedShifted: ["?"]; }
            BackspaceKey {}
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey;                            anchors.left: parent.left; height: parent.height; }
            LanguageKey    { id: languageMenuButton;                     anchors.left: symShiftKey.right; height: parent.height; }
            CharKey        { id: slashKey; label: "/"; shifted: "/";     anchors.left: languageMenuButton.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                               anchors.left: slashKey.right; anchors.right: urlKey.left; noMagnifier: true; height: parent.height; }
            UrlKey         { id: urlKey; label: ".gr"; extended: [".com", ".com.gr", ".edu.gr", ".net.gr", ".org.gr", ".gov.gr"]; anchors.right: dotKey.left; height: parent.height; }
            CharKey        { id: dotKey;      label: "."; shifted: "."; extended: ["?", "-", "_", "!", "+", "%","#","/"]; extendedShifted: ["?", "-", "_", "!", "+", "%","#","/"]; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                               anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
