vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
  OUT_SOURCE_PATH SOURCE_PATH
  REPO Wire-Network/bn256
  REF 80162d0186a6a56e6bbe3ca2fdbd1c4c826b23df
  SHA512 4d2d9dd6bc99981e6215a3ff7ee68156a9f767cfdac86bc51f47516258197369ddd0efe537e6ac1b87b12ad3ef06f8298cb3c7a495bce2f80430f0e16e2bb68f
)

set(EXTRA_OPTIONS)
if (CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64" OR CMAKE_SYSTEM_PROCESSOR STREQUAL "AMD64")
    list(APPEND EXTRA_OPTIONS -DBN256_ENABLE_BMI2=ON)
endif()

vcpkg_cmake_configure(
  SOURCE_PATH "${SOURCE_PATH}"
  OPTIONS
   -DBN256_ENABLE_TEST=OFF
   ${EXTRA_OPTIONS}
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/${PORT}" PACKAGE_NAME ${PORT})

if (EXISTS ${CURRENT_PACKAGES_DIR}/debug/include)
  file(REMOVE_RECURSE ${CURRENT_PACKAGES_DIR}/debug/include)
endif()
# if (EXISTS ${CURRENT_PACKAGES_DIR}/share/${PORT})
#   file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/share/${PORT}")
# endif()
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
