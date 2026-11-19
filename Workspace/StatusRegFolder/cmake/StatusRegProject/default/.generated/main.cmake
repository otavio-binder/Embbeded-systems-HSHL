include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(StatusRegProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(StatusRegProject_default_default_XC8_FILE_TYPE_assemble)
add_library(StatusRegProject_default_default_XC8_assemble OBJECT ${StatusRegProject_default_default_XC8_FILE_TYPE_assemble})
    StatusRegProject_default_default_XC8_assemble_rule(StatusRegProject_default_default_XC8_assemble)
    list(APPEND StatusRegProject_default_library_list "$<TARGET_OBJECTS:StatusRegProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(StatusRegProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(StatusRegProject_default_default_XC8_assemblePreprocess OBJECT ${StatusRegProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    StatusRegProject_default_default_XC8_assemblePreprocess_rule(StatusRegProject_default_default_XC8_assemblePreprocess)
    list(APPEND StatusRegProject_default_library_list "$<TARGET_OBJECTS:StatusRegProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(StatusRegProject_default_default_XC8_FILE_TYPE_compile)
add_library(StatusRegProject_default_default_XC8_compile OBJECT ${StatusRegProject_default_default_XC8_FILE_TYPE_compile})
    StatusRegProject_default_default_XC8_compile_rule(StatusRegProject_default_default_XC8_compile)
    list(APPEND StatusRegProject_default_library_list "$<TARGET_OBJECTS:StatusRegProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(StatusRegProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(StatusRegProject_default_default_XC8_objcopy_avr OBJECT ${StatusRegProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    StatusRegProject_default_default_XC8_objcopy_avr_rule(StatusRegProject_default_default_XC8_objcopy_avr)
    list(APPEND StatusRegProject_default_library_list "$<TARGET_OBJECTS:StatusRegProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(StatusRegProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(StatusRegProject_default_default_XC8_objcopy_lss OBJECT ${StatusRegProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    StatusRegProject_default_default_XC8_objcopy_lss_rule(StatusRegProject_default_default_XC8_objcopy_lss)
    list(APPEND StatusRegProject_default_library_list "$<TARGET_OBJECTS:StatusRegProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(StatusRegProject_default_image_uBmSEG9o ${StatusRegProject_default_library_list})

set_target_properties(StatusRegProject_default_image_uBmSEG9o PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${StatusRegProject_default_output_dir}")
target_link_libraries(StatusRegProject_default_image_uBmSEG9o PRIVATE ${StatusRegProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
StatusRegProject_default_link_rule( StatusRegProject_default_image_uBmSEG9o)


#Add objcopy steps
StatusRegProject_default_objcopy_avr_rule(StatusRegProject_default_image_uBmSEG9o)
StatusRegProject_default_objcopy_lss_rule(StatusRegProject_default_image_uBmSEG9o)

