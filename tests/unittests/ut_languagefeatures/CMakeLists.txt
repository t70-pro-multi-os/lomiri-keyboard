qt_add_executable(ut_languagefeatures
    ut_languagefeatures.cpp
)

target_link_libraries(ut_languagefeatures PRIVATE
    westernsupport
    Qt::Core
    Qt::Test
)

add_test(NAME ut_languagefeatures COMMAND ut_languagefeatures)
