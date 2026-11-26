include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(LedBarProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(LedBarProject_default_default_XC8_FILE_TYPE_assemble)
add_library(LedBarProject_default_default_XC8_assemble OBJECT ${LedBarProject_default_default_XC8_FILE_TYPE_assemble})
    LedBarProject_default_default_XC8_assemble_rule(LedBarProject_default_default_XC8_assemble)
    list(APPEND LedBarProject_default_library_list "$<TARGET_OBJECTS:LedBarProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(LedBarProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(LedBarProject_default_default_XC8_assemblePreprocess OBJECT ${LedBarProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    LedBarProject_default_default_XC8_assemblePreprocess_rule(LedBarProject_default_default_XC8_assemblePreprocess)
    list(APPEND LedBarProject_default_library_list "$<TARGET_OBJECTS:LedBarProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(LedBarProject_default_default_XC8_FILE_TYPE_compile)
add_library(LedBarProject_default_default_XC8_compile OBJECT ${LedBarProject_default_default_XC8_FILE_TYPE_compile})
    LedBarProject_default_default_XC8_compile_rule(LedBarProject_default_default_XC8_compile)
    list(APPEND LedBarProject_default_library_list "$<TARGET_OBJECTS:LedBarProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedBarProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(LedBarProject_default_default_XC8_objcopy_avr OBJECT ${LedBarProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    LedBarProject_default_default_XC8_objcopy_avr_rule(LedBarProject_default_default_XC8_objcopy_avr)
    list(APPEND LedBarProject_default_library_list "$<TARGET_OBJECTS:LedBarProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedBarProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(LedBarProject_default_default_XC8_objcopy_lss OBJECT ${LedBarProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    LedBarProject_default_default_XC8_objcopy_lss_rule(LedBarProject_default_default_XC8_objcopy_lss)
    list(APPEND LedBarProject_default_library_list "$<TARGET_OBJECTS:LedBarProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(LedBarProject_default_image_n0HOc2Sn ${LedBarProject_default_library_list})

set_target_properties(LedBarProject_default_image_n0HOc2Sn PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${LedBarProject_default_output_dir}")
target_link_libraries(LedBarProject_default_image_n0HOc2Sn PRIVATE ${LedBarProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
LedBarProject_default_link_rule( LedBarProject_default_image_n0HOc2Sn)


#Add objcopy steps
LedBarProject_default_objcopy_avr_rule(LedBarProject_default_image_n0HOc2Sn)
LedBarProject_default_objcopy_lss_rule(LedBarProject_default_image_n0HOc2Sn)

