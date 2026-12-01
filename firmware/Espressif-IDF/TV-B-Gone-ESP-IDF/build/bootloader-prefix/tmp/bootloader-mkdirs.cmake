# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/Users/mitch/.espressif/v6.1/esp-idf/components/bootloader/subproject")
  file(MAKE_DIRECTORY "/Users/mitch/.espressif/v6.1/esp-idf/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader"
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix"
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/tmp"
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/src/bootloader-stamp"
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/src"
  "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/Users/mitch/Downloads/Projects/TV-B-Gone kit/V2/Firmware/Firmware/TV-B-Gone-kit_V2-main-IDF_fork_r5/firmware/Espressif-IDF/TV-B-Gone-ESP-IDF/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
