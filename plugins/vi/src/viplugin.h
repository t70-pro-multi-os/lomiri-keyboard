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

#ifndef VIPLUGIN_H
#define VIPLUGIN_H

#include <QObject>
#include "languageplugininterface.h"
#include "westernlanguagesplugin.h"
#include "vilanguagefeatures.h"

class ViPlugin : public WesternLanguagesPlugin
{
    Q_OBJECT
    Q_INTERFACES(LanguagePluginInterface)
    Q_PLUGIN_METADATA(IID "org.qt-project.Qt.Examples.ViPlugin" FILE "viplugin.json")

public:
    explicit ViPlugin(QObject* parent = 0)
        : WesternLanguagesPlugin(parent)
        , m_viLanguageFeatures(new ViLanguageFeatures(this))
    {
    }

    virtual ~ViPlugin()
    {
    }

    virtual AbstractLanguageFeatures* languageFeature() override
    {
        return m_viLanguageFeatures;
    }

private:
    ViLanguageFeatures* m_viLanguageFeatures;
};

#endif // VIPLUGIN_H
