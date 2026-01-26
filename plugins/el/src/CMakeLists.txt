file(GLOB PLUGIN_SOURCES *.cpp *.h)

qt_add_plugin(${PLUGIN_TARGET} SHARED
    ${PLUGIN_SOURCES}
)

target_include_directories(${PLUGIN_TARGET} PRIVATE
    ../../westernsupport
)

target_link_libraries(${PLUGIN_TARGET} PRIVATE
    westernsupport
    Qt::Core
)

add_ngram_database(${PLUGIN_NGRAM_DATABASE_FILE} ${PLUGIN_NGRAM_DATABASE_FILE} grazia_deledda-christos_alexandridis.txt)

install(TARGETS ${PLUGIN_TARGET}
    LIBRARY DESTINATION "${LOMIRI_KEYBOARD_PLUGIN_DIR}/${PLUGIN_NAME}"
)

install(FILES ${PLUGIN_NGRAM_DATABASE_FILE}
    DESTINATION "${LOMIRI_KEYBOARD_PLUGIN_DIR}/${PLUGIN_NAME}"
)
