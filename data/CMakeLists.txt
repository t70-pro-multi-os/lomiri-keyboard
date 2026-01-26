pkg_check_modules(GIO QUIET REQUIRED gio-2.0)
pkg_get_variable(GIO_SCHEMAS_DIR gio-2.0 schemasdir)

file(GLOB SCHEMAS schemas/*.gschema.xml)
install(FILES ${SCHEMAS}
    DESTINATION "${GIO_SCHEMAS_DIR}"
)

install(DIRECTORY styles
    DESTINATION "${LOMIRI_KEYBOARD_DATA_DIR}"
)
