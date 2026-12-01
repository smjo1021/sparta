if(PKG_PRECICE)
  # ######### BEGIN TARGET_SPARTA_PKG_PRECICE ##########

  file(
    GLOB SPARTA_PKG_PRECICE_SRC_FILES
    LIST_DIRECTORIES false
    CONFIGURE_DEPENDS *.cpp *.hpp *.h)

  include(${SPARTA_CMAKE_COMMON_DIR}/set/style_file_glob.cmake)

  add_library(${TARGET_SPARTA_PKG_PRECICE} STATIC ${SPARTA_PKG_PRECICE_SRC_FILES})
  set_target_properties(${TARGET_SPARTA_PKG_PRECICE} PROPERTIES LINKER_LANGUAGE CXX)

  # preCICE >= 3 requires C++17; only this package is compiled with it.
  # fix_precice.h includes no preCICE header, so the core library keeps its standard.
  target_compile_features(${TARGET_SPARTA_PKG_PRECICE} PRIVATE cxx_std_17)

  # Get MPI header files
  target_link_libraries(${TARGET_SPARTA_PKG_PRECICE} LINK_PRIVATE
                        ${TARGET_SPARTA_BUILD_MPI})

  # Get Kokkos header files
  target_link_libraries(${TARGET_SPARTA_PKG_PRECICE} LINK_PRIVATE
                        ${TARGET_SPARTA_BUILD_KOKKOS})

  # Get preCICE header files and library
  target_link_libraries(${TARGET_SPARTA_PKG_PRECICE} LINK_PUBLIC
                        ${TARGET_SPARTA_BUILD_PRECICE})

  # Make include public so that targets which link against this can find the
  # includes
  target_include_directories(${TARGET_SPARTA_PKG_PRECICE}
                             PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

  # Add include dependencies for building TARGET_SPARTA_PKG_PRECICE
  target_include_directories(${TARGET_SPARTA_PKG_PRECICE}
                             PRIVATE ${SPA_INCLUDE_DIRS})

  install(TARGETS ${TARGET_SPARTA_PKG_PRECICE}
          DESTINATION lib/sparta/${SPARTA_MACHINE}/pkgs)
  # ######### END   TARGET_SPARTA_PKG_PRECICE ##########
endif()
