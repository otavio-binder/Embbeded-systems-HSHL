include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(LedROWProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(LedROWProject_default_default_XC8_FILE_TYPE_assemble)
add_library(LedROWProject_default_default_XC8_assemble OBJECT ${LedROWProject_default_default_XC8_FILE_TYPE_assemble})
    LedROWProject_default_default_XC8_assemble_rule(LedROWProject_default_default_XC8_assemble)
    list(APPEND LedROWProject_default_library_list "$<TARGET_OBJECTS:LedROWProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(LedROWProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(LedROWProject_default_default_XC8_assemblePreprocess OBJECT ${LedROWProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    LedROWProject_default_default_XC8_assemblePreprocess_rule(LedROWProject_default_default_XC8_assemblePreprocess)
    list(APPEND LedROWProject_default_library_list "$<TARGET_OBJECTS:LedROWProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(LedROWProject_default_default_XC8_FILE_TYPE_compile)
add_library(LedROWProject_default_default_XC8_compile OBJECT ${LedROWProject_default_default_XC8_FILE_TYPE_compile})
    LedROWProject_default_default_XC8_compile_rule(LedROWProject_default_default_XC8_compile)
    list(APPEND LedROWProject_default_library_list "$<TARGET_OBJECTS:LedROWProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedROWProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(LedROWProject_default_default_XC8_objcopy_avr OBJECT ${LedROWProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    LedROWProject_default_default_XC8_objcopy_avr_rule(LedROWProject_default_default_XC8_objcopy_avr)
    list(APPEND LedROWProject_default_library_list "$<TARGET_OBJECTS:LedROWProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedROWProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(LedROWProject_default_default_XC8_objcopy_lss OBJECT ${LedROWProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    LedROWProject_default_default_XC8_objcopy_lss_rule(LedROWProject_default_default_XC8_objcopy_lss)
    list(APPEND LedROWProject_default_library_list "$<TARGET_OBJECTS:LedROWProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(LedROWProject_default_image_UAwwClIU ${LedROWProject_default_library_list})

set_target_properties(LedROWProject_default_image_UAwwClIU PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${LedROWProject_default_output_dir}")
target_link_libraries(LedROWProject_default_image_UAwwClIU PRIVATE ${LedROWProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
LedROWProject_default_link_rule( LedROWProject_default_image_UAwwClIU)


#Add objcopy steps
LedROWProject_default_objcopy_avr_rule(LedROWProject_default_image_UAwwClIU)
LedROWProject_default_objcopy_lss_rule(LedROWProject_default_image_UAwwClIU)

