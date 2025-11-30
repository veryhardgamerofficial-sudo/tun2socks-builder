cmake_minimum_required(VERSION 3.10)
project(badvpn-android)

set(BUILD_NOTHING_BY_DEFAULT ON)

add_subdirectory(base)
add_subdirectory(flow)
add_subdirectory(lwip)
add_subdirectory(flowextra)

add_subdirectory(tun2socks)
add_subdirectory(udpgw_client)
