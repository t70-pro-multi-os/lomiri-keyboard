/*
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

#include "vilanguagefeatures.h"

ViLanguageFeatures::ViLanguageFeatures(QObject *parent) :
    QObject(parent)
{
}

ViLanguageFeatures::~ViLanguageFeatures()
{
}

bool ViLanguageFeatures::alwaysShowSuggestions() const
{
    return false;
}

bool ViLanguageFeatures::autoCapsAvailable() const
{
    return true;
}

bool ViLanguageFeatures::activateAutoCaps(const QString &preedit) const
{
    if (preedit.isEmpty()) {
        return true;
    }
    QChar lastChar = preedit.at(preedit.length() - 1);
    return (lastChar == '.' || lastChar == '?' || lastChar == '!');
}

QString ViLanguageFeatures::appendixForReplacedPreedit(const QString &preedit) const
{
    if (isSeparator(preedit.right(1)) && contentType() != Maliit::EmailContentType && contentType() != Maliit::UrlContentType) {
        return QString(" ");
    }
    return QString(" ");
}

bool ViLanguageFeatures::isSeparator(const QString &text) const
{
    static const QString separators = QString::fromUtf8(".,!?:;\r\n");
    if (text.isEmpty()) return false;
    return separators.contains(text.right(1));
}

bool ViLanguageFeatures::isSymbol(const QString &text) const
{
    static const QString symbols = QString::fromUtf8("*#+=()@~/\\$%" );
    if (text.isEmpty()) return false;
    return symbols.contains(text.right(1));
}

bool ViLanguageFeatures::ignoreSimilarity() const
{
    return false;
}

bool ViLanguageFeatures::wordEngineAvailable() const
{
    return true;
}

QString ViLanguageFeatures::fullStopSequence() const
{
    return QString(". ");
}

bool ViLanguageFeatures::enablePreeditAtInsertion() const 
{
    return false;
}

bool ViLanguageFeatures::showPrimaryInPreedit() const
{
    return false;
}
