TEMPLATE = subdirs
SUBDIRS = \
    lib \
    view \
    plugin/emojidata.pro \
    plugin \
#    benchmark \


#!notests {
#    SUBDIRS += tests
#}

view.depends = lib
plugin.depends = lib view plugin/emojidata.pro

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
