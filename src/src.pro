TEMPLATE = subdirs
SUBDIRS = \
    lib \
    view \
    plugin \
    imports \
#    benchmark \


#!notests {
#    SUBDIRS += tests
#}

view.depends = lib
plugin.depends = lib view

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
