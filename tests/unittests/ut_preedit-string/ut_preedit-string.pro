TOP_BUILDDIR = $${OUT_PWD}/../../..
TOP_SRCDIR = ../../..

include($${TOP_SRCDIR}/config.pri)
include(../common-check.pri)

CONFIG += testcase
TARGET = ut_preedit-string
QT = core testlib gui

LIBS += $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_PLUGIN_LIB} $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_VIEW_LIB} $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_LIB}
PRE_TARGETDEPS += $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_PLUGIN_LIB} $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_VIEW_LIB} $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_LIB}

HEADERS += \
    wordengineprobe.h \

SOURCES += \
    wordengineprobe.cpp \
    ut_preedit-string.cpp \

target.path = $$INSTALL_BIN
INSTALLS += target
