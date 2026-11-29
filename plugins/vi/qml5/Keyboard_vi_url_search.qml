/*
 * Copyright 2013 Canonical Ltd.
 * Copyright 2026 Tu Anh Vu <yu.development@gmail.com>
 * Copyright 2026 UBports Foundation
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

            ViCharKey { label: "q"; shifted: "Q"; extended: ["1"]; extendedShifted: ["1"]; leftSide: true }
            ViCharKey { label: "w"; shifted: "W"; extended: ["2", "ă", "ằ", "ắ", "ẳ", "ẵ", "ặ", "ơ", "ờ", "ớ", "ở", "ỡ", "ợ"]; extendedShifted: ["2", "Ă", "Ằ", "Ắ", "Ẳ", "Ẵ", "Ặ", "Ơ", "Ờ", "Ớ", "Ở", "Ỡ", "Ợ"] }
            ViCharKey { label: "e"; shifted: "E"; extended: ["3", "è", "é", "ẻ", "ẽ", "ẹ", "ê", "ề", "ế", "ể", "ễ", "ệ"]; extendedShifted: ["3", "È", "É", "Ẻ", "Ẽ", "Ẹ", "Ê", "Ề", "Ế", "Ể", "Ễ", "Ệ"] }
            ViCharKey { label: "r"; shifted: "R"; extended: ["4"]; extendedShifted: ["4"] }
            ViCharKey { label: "t"; shifted: "T"; extended: ["5"]; extendedShifted: ["5"] }
            ViCharKey { label: "y"; shifted: "Y"; extended: ["6", "ỳ", "ý", "ỷ", "ỹ", "ỵ"]; extendedShifted: ["6", "Ỳ", "Ý", "Ỷ", "Ỹ", "Ỵ"] }
            ViCharKey { label: "u"; shifted: "U"; extended: ["7", "ù", "ú", "ủ", "ũ", "ụ", "ư", "ừ", "ứ", "ử", "ữ", "ự"]; extendedShifted: ["7", "Ù", "Ú", "Ủ", "Ũ", "Ụ", "Ư", "Ừ", "Ứ", "Ử", "Ữ", "Ự"] }
            ViCharKey { label: "i"; shifted: "I"; extended: ["8", "ì", "í", "ỉ", "ĩ", "ị"]; extendedShifted: ["8", "Ì", "Í", "Ỉ", "Ĩ", "Ị"] }
            ViCharKey { label: "o"; shifted: "O"; extended: ["9", "ò", "ó", "ỏ", "õ", "ọ", "ô", "ồ", "ố", "ổ", "ỗ", "ộ"]; extendedShifted: ["9", "Ò", "Ó", "Ỏ", "Õ", "Ọ", "Ô", "Ồ", "Ố", "Ổ", "Ỗ", "Ộ"] }
            ViCharKey { label: "p"; shifted: "P"; extended: ["0"]; extendedShifted: ["0"]; rightSide: true }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ViCharKey { label: "a"; shifted: "A"; extended: ["@", "à", "á", "ả", "ã", "ạ", "â", "ầ", "ấ", "ẩ", "ẫ", "ậ"]; extendedShifted: ["@", "À", "Á", "Ả", "Ã", "Ạ", "Â", "Ầ", "Ấ", "Ẩ", "Ẫ", "Ậ"]; leftSide: true }
            ViCharKey { label: "s"; shifted: "S"; extended: ["#", "ß", "$"]; extendedShifted: ["#", "$"] }
            ViCharKey { label: "d"; shifted: "D"; extended: ["₫", "đ"]; extendedShifted: ["₫", "Đ"] }
            ViCharKey { label: "f"; shifted: "F" ; extended: ["_"]; extendedShifted: ["_"];}
            ViCharKey { label: "g"; shifted: "G" ; extended: ["&"]; extendedShifted: ["&"];}
            ViCharKey { label: "h"; shifted: "H" ; extended: ["-"]; extendedShifted: ["-"];}
            ViCharKey { label: "j"; shifted: "J" ; extended: ["+"]; extendedShifted: ["+"];}
            ViCharKey { label: "k"; shifted: "K" ; extended: ["("]; extendedShifted: ["("];}
            ViCharKey { label: "l"; shifted: "L"; extended: [")"]; extendedShifted: [")"]; rightSide: true }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter;
            spacing: 0

            ShiftKey {}
            ViCharKey { label: "z"; shifted: "Z"; extended: ["*"]; extendedShifted: ["*"]; }
            ViCharKey { label: "x"; shifted: "X"; extended: ["\""]; extendedShifted: ["\""]; }
            ViCharKey { label: "c"; shifted: "C"; extended: ["'", "ç"]; extendedShifted: ["'", "Ç"] }
            ViCharKey { label: "v"; shifted: "V"; extended: [":"]; extendedShifted: [":"]; }
            ViCharKey { label: "b"; shifted: "B"; extended: [";"]; extendedShifted: [";"]; }
            ViCharKey { label: "n"; shifted: "N"; extended: ["!", "ñ"]; extendedShifted: ["!", "Ñ"] }
            ViCharKey { label: "m"; shifted: "M"; extended: ["?"]; extendedShifted: ["?"]; }
            ViBackspaceKey {}
        }

        Item {
            anchors.left: parent.left
            anchors.right: parent.right

            height: panel.keyHeight

            SymbolShiftKey { id: symShiftKey;                            anchors.left: parent.left; height: parent.height; }
            LanguageKey    { id: languageMenuButton;                     anchors.left: symShiftKey.right; height: parent.height; }
            CharKey        { id: slashKey;    label: "/"; shifted: "/";  anchors.left: languageMenuButton.right; height: parent.height; }
            SpaceKey       { id: spaceKey;                               anchors.left: slashKey.right; anchors.right: urlKey.left; noMagnifier: true; height: parent.height; }
            UrlKey         { id: urlKey; label: ".com"; extended: [".vn", ".com.vn", ".net", ".org", ".edu", ".gov"]; anchors.right: dotKey.left; height: parent.height; }
            CharKey        { id: dotKey;      label: "."; shifted: "."; extended: ["?", "-", "_", "!", "+", "%","#","/"]; extendedShifted: ["?", "-", "_", "!", "+", "%","#","/"]; anchors.right: enterKey.left; height: parent.height; }
            ReturnKey      { id: enterKey;                               anchors.right: parent.right; height: parent.height; }
        }
    } // column
}
