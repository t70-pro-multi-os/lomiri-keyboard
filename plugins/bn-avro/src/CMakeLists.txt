file(GLOB PLUGIN_SOURCES
    *.cpp *.h
    libengine/*.cpp libengine/*.h
)
set(PLUGIN_SOURCES
    ${PLUGIN_SOURCES}
    AvroPhonetic
    ${CMAKE_SOURCE_DIR}/src/lib/logic/abstractlanguageplugin.h
    ${CMAKE_SOURCE_DIR}/src/lib/logic/abstractlanguageplugin.cpp
)

qt_add_plugin(${PLUGIN_TARGET} SHARED
    ${PLUGIN_SOURCES}
)

target_include_directories(${PLUGIN_TARGET} PRIVATE
    libengine
    ${CMAKE_SOURCE_DIR}/src/lib/logic
)

target_link_libraries(${PLUGIN_TARGET} PRIVATE
    Qt::Core
    PkgConfig::MALIIT6_PLUGINS
)

install(TARGETS ${PLUGIN_TARGET}
    LIBRARY DESTINATION "${LOMIRI_KEYBOARD_PLUGIN_DIR}/${PLUGIN_NAME}"
)

install(DIRECTORY data
    DESTINATION "${LOMIRI_KEYBOARD_PLUGIN_DIR}/${PLUGIN_NAME}"
)
