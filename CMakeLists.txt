# Builds CoreModel as shared Swift libraries for a system image (Buildroot and
# the like), where Swift modules live in the compiler's resource directory and
# programs link them like the system's own libraries.
#
# SwiftPM (Package.swift) stays the way to develop and test CoreModel.

cmake_minimum_required(VERSION 3.22...4.2)

if(POLICY CMP0157)
  # Swift's new build model: modules are emitted on their own, in parallel.
  cmake_policy(SET CMP0157 NEW)
endif()

project(CoreModel
  LANGUAGES Swift)

option(BUILD_SHARED_LIBS "Build shared libraries" ON)

set(CMAKE_Swift_LANGUAGE_VERSION 6)

set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_Swift_MODULE_DIRECTORY ${CMAKE_BINARY_DIR}/swift)

list(APPEND CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/cmake/modules)
include(CoreModelSupport)

add_subdirectory(Sources)
