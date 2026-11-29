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
import "locale_symbols.js" as Locale

Item {
    id: keyPadRoot

    state: "NORMAL"

    property var content: c1
    property string symbols: "languages/Keyboard_symbols.qml"
    property bool capsLock: false
    // The key width makes every row fit, wider keys (Shift, Backspace,
    // Enter) included, instead of the longest row's number of keys filling
    // the width: the tablet arrangement, whose rows end in wider keys.
    property bool fitRows: false
    // The digits row may go above this layout's keys (setting number-row):
    // a layout of rows of keys; one whose first row already holds the
    // digits' keys (Zhuyin) or that is no letter layout (the kana pad) says
    // false.
    property bool numberRowAllowed: typeof(content.numberOfRows) == 'undefined'
    // The split layout may split this layout's rows (the Japanese kana pad's
    // wide keys say no).
    property bool splitAllowed: true

    Column {
        id: c1
    }

    Component.onCompleted:
    {
        arrangeForTablet();
        calculateKeyWidth();
        calculateKeyHeight();
    }

    // Keys the tablet arrangement adds.
    Component { id: shiftKeyComponent; ShiftKey {} }
    Component { id: symbolsKeyComponent; SymbolShiftKey {} }
    Component { id: hideKeyComponent; HideKey {} }
    Component { id: emojiKeyComponent; EmojiKey {} }
    Component {
        id: apostropheKeyComponent
        CharKey { label: "'"; shifted: "\""; extended: ["\"", "‘", "’", "`"]; extendedShifted: ["'", "“", "”", "`"] }
    }

    // Android's keyboard arrangement for tablets (setting tablet-layout, a
    // tablet; KeyboardContainer.tabletArrangement), made from the layout's
    // own keys, so every letter layout gets it with its letters and
    // long-press symbols, whatever its script:
    //   q w e r t y u i o p ⌫
    //   a s d f g h j k l ' ⏎        (' with Latin letters only)
    //   ⇧ z x c v b n m , . ⇧        (the layout's , . or @ . or / .; the
    //                                  Shift keys where the layout has one)
    //   ?123 🌐 ☺ [space] (.com) ?123 ▼
    // Layouts with four rows of letters (Thai, Zhuyin) end the first row in
    // backspace, the second in enter, the last one as above. Right-to-left
    // scripts (Arabic, Persian, Hebrew) keep their keys' order and the
    // action keys where Android's keyboard has them, at the right. Split,
    // the halves part between t and y, g and h, b and n (the middle of each
    // row). A layout not made of rows of keys above a bottom row, the last
    // row ending in backspace, is left as it is.
    function arrangeForTablet() {
        if (!panel.tabletArrangement || !keyPadRoot.parent
                || keyPadRoot.parent.objectName !== "characterKeyPadLoader"
                || typeof(content.numberOfRows) != 'undefined')
            return;
        var rows = content.children;
        if (rows.length < 4)
            return;
        var isRow = function(r) { return typeof(r.layoutDirection) != 'undefined' && typeof(r.columns) == 'undefined'; };
        var letterRows = [];
        for (var lr = 0; lr < rows.length - 1; lr++) {
            if (!isRow(rows[lr]))
                return;
            letterRows.push(rows[lr]);
        }
        var r1 = letterRows[0], r2 = letterRows[1], r3 = letterRows[letterRows.length - 1];
        var bottom = rows[rows.length - 1];
        if (isRow(bottom))
            return;
        var backspace = r3.children[r3.children.length - 1];
        var shift = r3.children[0] && r3.children[0].action === "shift" ? r3.children[0] : null;
        if (!backspace || backspace.action !== "backspace")
            return;
        var symbols = null, language = null, enter = null, space = null, others = [], chars = [];
        for (var i = 0; i < bottom.children.length; i++) {
            var k = bottom.children[i];
            if (k.gapCenter !== undefined)
                space = k;
            else if (k.action === "symbols")
                symbols = k;
            else if (k.action === "language")
                language = k;
            else if (k.action === "return")
                enter = k;
            else if (k.label !== undefined && k.label.length === 1 && !k.action)
                chars.push(k);
            else
                others.push(k); // .com, Persian's zero-width non-joiner, ...
        }
        if (!symbols || !language || !enter || !space)
            return;

        var letters1 = r1.children.length, letters2 = r2.children.length;
        var intoRow = function(key, row) {
            key.anchors.left = undefined;
            key.anchors.right = undefined;
            key.height = Qt.binding(function() { return panel.keyHeight; });
            key.parent = row;
        };
        for (var r = 0; r < letterRows.length; r++) {
            for (var j = 0; j < letterRows[r].children.length; j++) {
                letterRows[r].children[j].leftSide = false;
                letterRows[r].children[j].rightSide = false;
            }
        }
        backspace.parent = r1;
        if (Locale.isLatin(maliit_input_method.activeLanguage))
            apostropheKeyComponent.createObject(r2);
        intoRow(enter, r2);
        for (i = 0; i < chars.length; i++)
            intoRow(chars[i], r3);
        if (shift)
            shiftKeyComponent.createObject(r3);
        var sides = function(row, left) {
            for (var n = 0; n < row.children.length; n++)
                row.children[n].splitSide = n < left ? -1 : 1;
        };
        sides(r1, Math.ceil(letters1 / 2));
        sides(r2, Math.ceil(letters2 / 2));
        sides(r3, Math.ceil(r3.children.length / 2));

        var full = function() { return bottom.height; };
        var hide = hideKeyComponent.createObject(bottom);
        hide.height = Qt.binding(full);
        hide.anchors.right = bottom.right;
        var symbols2 = symbolsKeyComponent.createObject(bottom);
        symbols2.height = Qt.binding(full);
        symbols2.anchors.right = hide.left;
        // Keys of the bottom row other than letters and marks (.com, ...)
        // stay there, in their order, between the space bar and ?123.
        for (i = others.length - 1; i >= 0; i--) {
            others[i].anchors.left = undefined;
            others[i].anchors.right = i === others.length - 1 ? symbols2.left : others[i + 1].left;
        }
        var emoji = emojiKeyComponent.createObject(bottom);
        emoji.height = Qt.binding(full);
        emoji.anchors.left = language.right;
        space.anchors.left = emoji.right;
        space.anchors.right = others.length > 0 ? others[0].left : symbols2.left;
        fitRows = true;
    }

    onWidthChanged: calculateKeyWidth()
    Connections {
        target: fullScreenItem
        function onSplitGapChanged() { calculateKeyWidth(); }
    }
    Connections {
        target: panel
        function onNumberRowShownChanged() { calculateKeyHeight(); }
    }
    onHeightChanged: calculateKeyHeight();
    onVisibleChanged:
    {
        calculateKeyWidth();
        calculateKeyHeight();
    }

    function numberOfRows() {
        if (typeof(content.numberOfRows) != 'undefined') {
            // Allow layouts to calculate this themselves if they're not using
            // a column/row layout
            return content.numberOfRows;
        }
        return content.children.length;
    }

    // we don´t use a QML layout, because we want all keys to be equally sized
    // FIXME: default QML layouts do just fine with equally sized items, but
    // this should be a custom one so this doesn't have to be calculated in QML and
    // passed through a few layers of components
    function calculateKeyWidth() {
        // If the parent doesn't exist we don't have accurate visibility, bail too
        if (!keyPadRoot.visible || !keyPadRoot.parent) {
            return;
        }
        var maxNrOfKeys = 0;
        var width = panel.width;

        if (typeof(content.maxNrOfKeys) != 'undefined') {
            maxNrOfKeys = content.maxNrOfKeys;
        } else {
            // Don't look at the final row when calculating size, as this is a special case
            for (var i = 0; i < numberOfRows() - 1; ++i) {
                if (content.children[i].children.length > maxNrOfKeys)
                    maxNrOfKeys = content.children[i].children.length;
            }
        }

        var gap = fullScreenItem.splitGap;
        if (gap > 0 && typeof(content.maxNrOfKeys) == 'undefined') {
            var splitWidth = rowsKeyWidth((panel.width - gap) / 2, true);
            if (splitWidth > 0) {
                panel.keyWidth = splitWidth;
                return;
            }
        }
        if (fitRows) {
            var fitWidth = rowsKeyWidth(panel.width, false);
            if (fitWidth > 0) {
                panel.keyWidth = fitWidth;
                return;
            }
        }

        // A split layout keeps a gap between its halves.
        var maxSpaceForKeys = (panel.width - gap) / maxNrOfKeys;

        panel.keyWidth = maxSpaceForKeys;
    }

    // The widest key with which each row fits in space, wider keys (Shift,
    // Backspace) included; split, each half of each row (split as CharKey
    // splits it) in half the space the gap leaves.
    function rowsKeyWidth(space, split) {
        var best = -1;
        for (var i = 0; i < numberOfRows() - 1; ++i) {
            var row = content.children[i];
            if (!row || !row.visible)
                continue;
            var items = [];
            for (var j = 0; j < row.children.length; j++) {
                if (row.children[j].visible)
                    items.push(row.children[j]);
            }
            var marked = false, half = 0;
            for (j = 0; j < items.length; j++) {
                if (items[j].splitSide) {
                    marked = true;
                    if (items[j].splitSide < 0)
                        half++;
                }
            }
            if (!marked)
                half = Math.ceil(items.length / 2);
            var parts = split ? [items.slice(0, half), items.slice(half)] : [items];
            for (var p = 0; p < parts.length; p++) {
                var keys = 0;
                var extra = 0;
                for (var k = 0; k < parts[p].length; k++) {
                    var item = parts[p][k];
                    if (typeof(item.leftSide) != 'undefined') {
                        // A key: panel.keyWidth (twice that at the row's
                        // ends, outside what is drawn) plus any padding.
                        var keyWidths = item.leftSide || item.rightSide ? 2 : 1;
                        keys += 1;
                        extra += item.width - keyWidths * panel.keyWidth;
                    } else if (Math.abs(item.width - panel.keyWidth) < 1) {
                        keys += 1; // a Spacer, one key wide
                    } else {
                        extra += item.width;
                    }
                }
                if (keys > 0) {
                    var width = (space - extra) / keys;
                    if (best < 0 || width < best)
                        best = width;
                }
            }
        }
        return best;
    }

    function calculateKeyHeight() {
        // If the parent doesn't exist we don't have accurate visibility, bail too
        if (!keyPadRoot.visible || !keyPadRoot.parent) {
            return;
        }
        panel.keyHeight = panel.height / (numberOfRows() + (hasNumberRow() ? 1 : 0));
    }

    // The character keys get the digits row above them (NumberRow in
    // KeyboardContainer), which takes a row's height of the keys' area.
    function hasNumberRow() {
        return panel.numberRowShown && keyPadRoot.parent && keyPadRoot.parent.objectName === "characterKeyPadLoader";
    }
}
