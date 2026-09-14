TOP_BUILDDIR = $$OUT_PWD/../../..
TOP_SRCDIR = $$PWD/../../..

include($${TOP_SRCDIR}/config.pri)

TEMPLATE        = lib
CONFIG         += plugin
QT             += widgets core

INCLUDEPATH    += \
    $${TOP_SRCDIR}/src/ \
    $${TOP_SRCDIR}/src/lib/ \
    $${TOP_SRCDIR}/src/lib/logic/ \
    $${TOP_SRCDIR}/plugins/westernsupport

HEADERS         = \
    viplugin.h \
    vilanguagefeatures.h

SOURCES         = \
    viplugin.cpp \
    vilanguagefeatures.cpp

TARGET          = $$qtLibraryTarget(viplugin)

EXAMPLE_FILES = viplugin.json

# generate database for presage:
PLUGIN_INSTALL_PATH = $${LOMIRI_KEYBOARD_PLUGIN_DIR}/vi/

lang_db_vi.commands += \
  rm -f $$PWD/database_vi.db && \
  text2ngram -n 1 -l -f sqlite -o $$PWD/database_vi.db $$PWD/Viet74K.txt && \
  text2ngram -n 2 -l -f sqlite -o $$PWD/database_vi.db $$PWD/Viet74K.txt && \
  text2ngram -n 3 -l -f sqlite -o $$PWD/database_vi.db $$PWD/Viet74K.txt
lang_db_vi.files += $$PWD/database_vi.db

lang_db_vi_install.files += $$PWD/database_vi.db
lang_db_vi_install.path = $$PLUGIN_INSTALL_PATH
lang_db_vi_install.depends = lang_db_vi

QMAKE_EXTRA_TARGETS += lang_db_vi lang_db_vi_install

target.path = $$PLUGIN_INSTALL_PATH
INSTALLS += target lang_db_vi_install

OTHER_FILES += \
    viplugin.json \
    Viet74K.txt

CONFIG += link_pkgconfig
PKGCONFIG += hunspell
LIBS += $${TOP_BUILDDIR}/plugins/plugins/libwesternsupport.a -lpresage

INCLUDEPATH += $$PWD/../../westernsupport
DEPENDPATH += $$PWD/../../westernsupport
