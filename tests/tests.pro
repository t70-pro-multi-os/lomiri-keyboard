TEMPLATE = subdirs
SUBDIRS = \
    qmltests \
    testlayout \
    unittests \

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
