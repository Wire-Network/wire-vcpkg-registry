vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO Wire-Network/berkeley-softfloat-3
    REF eddfbd0be1ca36ad84e8989a54a659b315533427
    SHA512 5336ec696737da26209e6ce54fddb44dc9a2bb817d96deb2ec34e237799880ec3dcd081b85af4c117d471328e3d0c4c06777b6aecc3e15e4dae83579fc524ae2
)

vcpkg_cmake_configure(
    SOURCE_PATH ${SOURCE_PATH}
    GENERATOR "Unix Makefiles"
    OPTIONS
        -DBUILD_TESTING=OFF
)

vcpkg_cmake_install()

if(IS_DIRECTORY "${CURRENT_PACKAGES_DIR}/debug/include")
    file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
endif()

vcpkg_cmake_config_fixup(CONFIG_PATH "share/${PORT}" PACKAGE_NAME ${PORT})

vcpkg_copy_pdbs()

file(INSTALL "${SOURCE_PATH}/COPYING.txt" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
