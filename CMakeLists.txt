cmake_minimum_required(VERSION 3.10)
project(badvpn-android)

set(BUILD_NOTHING_BY_DEFAULT ON)

# ===== include original BADVPN cmake macros =====
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/badvpn-full/cmake")
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/badvpn-full/cmake/modules")

include(BasicMacros)
include(Library)
include(Component)
include(Executable)

include_directories(
        ${CMAKE_CURRENT_SOURCE_DIR}/badvpn-full
)

# ===== ONLY build needed modules =====
add_subdirectory(badvpn-full/base)
add_subdirectory(badvpn-full/flow)
add_subdirectory(badvpn-full/lwip)
add_subdirectory(badvpn-full/flowextra)

add_subdirectory(badvpn-full/tun2socks)
add_subdirectory(badvpn-full/udpgw_client)
