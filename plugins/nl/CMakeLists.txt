set(PLUGIN_NAME nl)
set(PLUGIN_TARGET ${PLUGIN_NAME}plugin)
set(PLUGIN_NGRAM_DATABASE_FILE database_${PLUGIN_NAME}.db)

add_subdirectory(src)
add_subdirectory(qml6)
