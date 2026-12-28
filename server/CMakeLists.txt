cmake_minimum_required(VERSION 3.20)

project(APAAS_Server LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Drogon CONFIG REQUIRED)
find_package(libpqxx CONFIG REQUIRED)

add_executable(apaas_server
    src/main.cpp
    src/database/Database.cpp
)

target_include_directories(apaas_server PRIVATE
    src
)

target_link_libraries(apaas_server PRIVATE
    Drogon::Drogon

)