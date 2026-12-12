# Copyright 2026 Kai Pastor
# SPDX-License-Identifier: MIT
# This file is part of OpenOrienteering.

if(DEFINED SCAN_DIR)
    if(NOT EXISTS "${SCAN_DIR}")
        message(FATAL_ERROR "No such directory: ${SCAN_DIR}")
    endif()
    file(GLOB files LIST_DIRECTORIES false "${SCAN_DIR}/*")
    foreach(filepath IN LISTS files)
        file(SHA512 "${filepath}" key)
        cmake_path(GET filepath FILENAME file)
        message("match_asset(${key} \"${PREFIX}${file}\")")
    endforeach()
    message("message(FATAL_ERROR \"No asset cache match.\")")
    return()
endif()

if("${SHA512}" STREQUAL "")
    message(FATAL_ERROR "Mandatory input variable SHA512 is not set.")
elseif("${DEST}" STREQUAL "")
    message(FATAL_ERROR "Mandatory input variable DEST is not set.")
endif()

set(ASSET_CACHE_URL "https://github.com/OpenOrienteering/mapper/releases/download" CACHE STRING "Cache base URL")

macro(match_asset key file)
    if("${SHA512}" STREQUAL "${key}")
        file(DOWNLOAD "${ASSET_CACHE_URL}/${file}" "${DEST}"
            TIMEOUT 30
            STATUS status
        )
        if("${status}" STREQUAL "0")
            set(status_out "")
        else()
            set(status_out " failed: ${status}")
        endif()
        message(STATUS "match_asset(${key} \"${file}\")${status_out}")
    endif()
endmacro()

match_asset(1234 "2026-12/1234.tar.gz")

message(FATAL_ERROR "No asset cache match")
