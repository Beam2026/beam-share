# windows specific target definitions
set_target_properties(sunshine PROPERTIES LINK_SEARCH_START_STATIC 1)
# BEAM (S12): the exe Beam runs is beam-share.exe, so Task Manager and Windows' firewall and GPU
# settings name Beam, and it is never mistaken for -- or stopped as -- a Sunshine the user installed.
set_target_properties(sunshine PROPERTIES OUTPUT_NAME "beam-share")
set(CMAKE_FIND_LIBRARY_SUFFIXES ".dll")
find_library(ZLIB ZLIB1)
list(APPEND SUNSHINE_EXTERNAL_LIBRARIES
        $<TARGET_OBJECTS:sunshine_rc_object>
        Windowsapp.lib
        Wtsapi32.lib
        version.lib)
