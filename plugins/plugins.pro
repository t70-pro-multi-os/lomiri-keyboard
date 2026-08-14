TEMPLATE = subdirs
SUBDIRS = \
    westernsupport \
    ar \
    az \
    be \
    bg \
    bn \
    bn-probhat \
    bn-avro \
    bs \
    ca \
    cs \
    da \
    de \
    emoji \
    el \
    en \
    endv \
    en-colemak \
    eo \
    es \
    fa \
    fi \
    fr \
    fr-ch \
    gd \
    he \
    hr \
    hu \
    is \
    it \
    ja \
    lt \
    lv \
    mk \
    ko \
    nb \
    nl \
    pl \
    pt \
    ro \
    ru \
    th \
    tr \
    sl \
    sr \
    sv \
    uk \
    pinyin \
    chewing \
    vi \
    ka

ar.depends = westernsupport
az.depends = westernsupport
be.depends = westernsupport
bg.depends = westernsupport
bn-probhat.depends = westernsupport
bn.depends = westernsupport
bs.depends = westernsupport
ca.depends = westernsupport
cs.depends = westernsupport
da.depends = westernsupport
de.depends = westernsupport
el.depends = westernsupport
endv.file = en@dv/en@dv.pro
endv.depends = westernsupport
en-colemak.depends = westernsupport
en.depends = westernsupport
eo.depends = westernsupport
es.depends = westernsupport
fa.depends = westernsupport
fi.depends = westernsupport
fr-ch.depends = westernsupport
fr.depends = westernsupport
gd.depends = westernsupport
he.depends = westernsupport
hr.depends = westernsupport
hu.depends = westernsupport
is.depends = westernsupport
it.depends = westernsupport
ka.depends = westernsupport
ko.depends = westernsupport
lt.depends = westernsupport
lv.depends = westernsupport
mk.depends = westernsupport
nb.depends = westernsupport
nl.depends = westernsupport
pl.depends = westernsupport
pt.depends = westernsupport
ro.depends = westernsupport
ru.depends = westernsupport
sl.depends = westernsupport
sr.depends = westernsupport
sv.depends = westernsupport
tr.depends = westernsupport
uk.depends = westernsupport
vi.depends = westernsupport

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
