include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(LedProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(LedProject_default_default_XC8_FILE_TYPE_assemble)
add_library(LedProject_default_default_XC8_assemble OBJECT ${LedProject_default_default_XC8_FILE_TYPE_assemble})
    LedProject_default_default_XC8_assemble_rule(LedProject_default_default_XC8_assemble)
    list(APPEND LedProject_default_library_list "$<TARGET_OBJECTS:LedProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(LedProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(LedProject_default_default_XC8_assemblePreprocess OBJECT ${LedProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    LedProject_default_default_XC8_assemblePreprocess_rule(LedProject_default_default_XC8_assemblePreprocess)
    list(APPEND LedProject_default_library_list "$<TARGET_OBJECTS:LedProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(LedProject_default_default_XC8_FILE_TYPE_compile)
add_library(LedProject_default_default_XC8_compile OBJECT ${LedProject_default_default_XC8_FILE_TYPE_compile})
    LedProject_default_default_XC8_compile_rule(LedProject_default_default_XC8_compile)
    list(APPEND LedProject_default_library_list "$<TARGET_OBJECTS:LedProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(LedProject_default_default_XC8_objcopy_avr OBJECT ${LedProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    LedProject_default_default_XC8_objcopy_avr_rule(LedProject_default_default_XC8_objcopy_avr)
    list(APPEND LedProject_default_library_list "$<TARGET_OBJECTS:LedProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(LedProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(LedProject_default_default_XC8_objcopy_lss OBJECT ${LedProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    LedProject_default_default_XC8_objcopy_lss_rule(LedProject_default_default_XC8_objcopy_lss)
    list(APPEND LedProject_default_library_list "$<TARGET_OBJECTS:LedProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(LedProject_default_image_AQBGVcvH ${LedProject_default_library_list})

set_target_properties(LedProject_default_image_AQBGVcvH PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${LedProject_default_output_dir}")
target_link_libraries(LedProject_default_image_AQBGVcvH PRIVATE ${LedProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
LedProject_default_link_rule( LedProject_default_image_AQBGVcvH)


#Add objcopy steps
LedProject_default_objcopy_avr_rule(LedProject_default_image_AQBGVcvH)
LedProject_default_objcopy_lss_rule(LedProject_default_image_AQBGVcvH)

