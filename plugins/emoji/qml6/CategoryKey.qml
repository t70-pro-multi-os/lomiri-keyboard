/*
 * Copyright 2016 Canonical Ltd.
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

import QtQuick
import keys
import "emoji.js" as Emoji

CharKey {
    shifted: label
    overridePressArea: true
    width: panel.keyWidth * 0.89
    normalColor: fullScreenItem.theme.backgroundColor
    borderColor: normalColor
    pressedColor: normalColor
    keyFont.family: Emoji.fontFamily
    keyFont.pixelSize: fullScreenItem.landscape ? height / 1.8 : height / 2.5
    layer.enabled: !highlight
    layer.effect: ShaderEffect {
        fragmentShader: "qrc:/shaders/categorylayereffect.frag.qsb"
    }
}
