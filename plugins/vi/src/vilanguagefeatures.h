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

#ifndef VILANGUAGEFEATURES_H
#define VILANGUAGEFEATURES_H

#include "abstractlanguagefeatures.h"
#include <QObject>

class ViLanguageFeatures : public QObject, public AbstractLanguageFeatures
{
    Q_OBJECT
public:
    explicit ViLanguageFeatures(QObject *parent = 0);
    virtual ~ViLanguageFeatures();

    virtual bool alwaysShowSuggestions() const override;
    virtual bool autoCapsAvailable() const override;
    virtual bool activateAutoCaps(const QString &preedit) const override;
    virtual QString appendixForReplacedPreedit(const QString &preedit) const override;
    virtual bool isSeparator(const QString &text) const override;
    virtual bool isSymbol(const QString &text) const override;
    virtual bool ignoreSimilarity() const override;
    virtual bool wordEngineAvailable() const override;
    virtual QString fullStopSequence() const override;
    virtual bool enablePreeditAtInsertion() const override;
    virtual bool showPrimaryInPreedit() const override;
};

#endif // VILANGUAGEFEATURES_H
