# Where CoreModel installs, and how its modules are added.

# The Swift resource directory's name for the system: `linux`.
if(NOT SWIFT_SYSTEM_NAME)
  string(TOLOWER "${CMAKE_SYSTEM_NAME}" SWIFT_SYSTEM_NAME)
endif()

# The directory of the resource directory that holds modules for the
# target's architecture. When cross compiling, set this (or
# CMAKE_SYSTEM_PROCESSOR) to the target's.
if(NOT SWIFT_SYSTEM_ARCH)
  set(SWIFT_SYSTEM_ARCH "${CMAKE_SYSTEM_PROCESSOR}")
endif()

set(COREMODEL_INSTALL_LIBDIR "lib/swift/${SWIFT_SYSTEM_NAME}" CACHE STRING
  "Where libraries install, under the prefix")
set(COREMODEL_INSTALL_SWIFTMODULEDIR "${COREMODEL_INSTALL_LIBDIR}/${SWIFT_SYSTEM_ARCH}" CACHE STRING
  "Where Swift modules install, under the prefix")

# Adds one of CoreModel's Swift libraries, named for its module, from the
# Swift sources in Sources/<name>.
#
#   coremodel_add_library(<name>)
function(coremodel_add_library name)
  file(GLOB_RECURSE sources CONFIGURE_DEPENDS
    ${PROJECT_SOURCE_DIR}/Sources/${name}/*.swift)
  add_library(${name} ${sources})

  set_target_properties(${name} PROPERTIES
    INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})

  install(TARGETS ${name}
    ARCHIVE DESTINATION ${COREMODEL_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${COREMODEL_INSTALL_LIBDIR}
    RUNTIME DESTINATION bin)
  install(FILES
      ${CMAKE_Swift_MODULE_DIRECTORY}/${name}.swiftmodule
      ${CMAKE_Swift_MODULE_DIRECTORY}/${name}.swiftdoc
    DESTINATION ${COREMODEL_INSTALL_SWIFTMODULEDIR}
    OPTIONAL)
endfunction()
