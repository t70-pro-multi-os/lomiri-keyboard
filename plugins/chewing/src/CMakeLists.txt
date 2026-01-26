file(GLOB PLUGIN_SOURCES *.cpp *.h)
set(PLUGIN_SOURCES
    ${PLUGIN_SOURCES}
    ${CMAKE_SOURCE_DIR}/src/lib/logic/abstractlanguageplugin.h
    ${CMAKE_SOURCE_DIR}/src/lib/logic/abstractlanguageplugin.cpp
)

pkg_check_modules(CHEWING REQUIRED IMPORTED_TARGET chewing)

qt_add_plugin(${PLUGIN_TARGET} SHARED
    ${PLUGIN_SOURCES}
)

target_include_directories(${PLUGIN_TARGET} PRIVATE
    ${CMAKE_SOURCE_DIR}/src/lib/logic
)

target_link_libraries(${PLUGIN_TARGET} PRIVATE
    Qt::Core
    PkgConfig::MALIIT6_PLUGINS
    PkgConfig::CHEWING
)

install(TARGETS ${PLUGIN_TARGET}
    LIBRARY DESTINATION "${LOMIRI_KEYBOARD_PLUGIN_DIR}/${PLUGIN_NAME}"
)
