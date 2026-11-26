include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(LedRawProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(LedRawProject_default_default_XC8_FILE_TYPE_assemble)
add_library(LedRawProject_default_default_XC8_assemble OBJECT ${LedRawProject_default_default_XC8_FILE_TYPE_assemble})
    LedRawProject_default_default_XC8_assemble_rule(LedRawProject_default_default_XC8_assemble)
    list(APPEND LedRawProject_default_library_list "$<TARGET_OBJECTS:LedRawProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(LedRawProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(LedRawProject_default_default_XC8_assemblePreprocess OBJECT ${LedRawProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    LedRawProject_default_default_XC8_assemblePreprocess_rule(LedRawProject_default_default_XC8_assemblePreprocess)
    list(APPEND LedRawProject_default_library_list "$<TARGET_OBJECTS:LedRawProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(LedRawProject_default_default_XC8_FILE_TYPE_compile)
add_library(LedRawProject_default_default_XC8_compile OBJECT ${LedRawProject_default_default_XC8_FILE_TYPE_compile})
    LedRawProject_default_default_XC8_compile_rule(LedRawProject_default_default_XC8_compile)
    list(APPEND LedRawProject_default_library_list "$<TARGET_OBJECTS:LedRawProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedRawProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(LedRawProject_default_default_XC8_objcopy_avr OBJECT ${LedRawProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    LedRawProject_default_default_XC8_objcopy_avr_rule(LedRawProject_default_default_XC8_objcopy_avr)
    list(APPEND LedRawProject_default_library_list "$<TARGET_OBJECTS:LedRawProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedRawProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(LedRawProject_default_default_XC8_objcopy_lss OBJECT ${LedRawProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    LedRawProject_default_default_XC8_objcopy_lss_rule(LedRawProject_default_default_XC8_objcopy_lss)
    list(APPEND LedRawProject_default_library_list "$<TARGET_OBJECTS:LedRawProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(LedRawProject_default_image_S1yNQIne ${LedRawProject_default_library_list})

set_target_properties(LedRawProject_default_image_S1yNQIne PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${LedRawProject_default_output_dir}")
target_link_libraries(LedRawProject_default_image_S1yNQIne PRIVATE ${LedRawProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
LedRawProject_default_link_rule( LedRawProject_default_image_S1yNQIne)


#Add objcopy steps
LedRawProject_default_objcopy_avr_rule(LedRawProject_default_image_S1yNQIne)
LedRawProject_default_objcopy_lss_rule(LedRawProject_default_image_S1yNQIne)

