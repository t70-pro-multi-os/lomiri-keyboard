CONFIG += ordered
TEMPLATE = subdirs
SUBDIRS = \
    src \
    qml5

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
