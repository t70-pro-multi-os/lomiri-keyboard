TEMPLATE = aux
TARGET = emojidata.h

emoji_data.target = emojidata.xml
emoji_data.commands = guile --no-auto-compile ../../tools/gen-emoji.scm
QMAKE_EXTRA_TARGETS += emoji_data
QMAKE_CLEAN += emojidata.xml

emoji_autogen.target = emojidata.h
emoji_autogen.commands = xml2ag emojidata.xml
emoji_autogen.depends = emoji_data
QMAKE_EXTRA_TARGETS += emoji_autogen
QMAKE_CLEAN += emojidata.h
