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

Item {
    id: keyPadRoot

    state: "NORMAL"

    property var content: c1
    property string symbols: "languages/Keyboard_symbols.qml"
    property bool capsLock: false

    Column {
        id: c1
    }

    Component.onCompleted:
    {
        calculateKeyWidth();
        calculateKeyHeight();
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
            var splitWidth = splitKeyWidth((panel.width - gap) / 2);
            if (splitWidth > 0) {
                panel.keyWidth = splitWidth;
                return;
            }
        }

        // A split layout keeps a gap between its halves.
        var maxSpaceForKeys = (panel.width - gap) / maxNrOfKeys;

        panel.keyWidth = maxSpaceForKeys;
    }

    // Split layout: the widest key with which each half of each row (split
    // as CharKey splits it, the first half rounded up) fits in halfSpace,
    // wider keys (Shift, Backspace) included.
    function splitKeyWidth(halfSpace) {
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
            var half = Math.ceil(items.length / 2);
            var parts = [items.slice(0, half), items.slice(half)];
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
                    var width = (halfSpace - extra) / keys;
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
