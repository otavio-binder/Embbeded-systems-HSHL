include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(SumProject_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(SumProject_default_default_XC8_FILE_TYPE_assemble)
add_library(SumProject_default_default_XC8_assemble OBJECT ${SumProject_default_default_XC8_FILE_TYPE_assemble})
    SumProject_default_default_XC8_assemble_rule(SumProject_default_default_XC8_assemble)
    list(APPEND SumProject_default_library_list "$<TARGET_OBJECTS:SumProject_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(SumProject_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(SumProject_default_default_XC8_assemblePreprocess OBJECT ${SumProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
    SumProject_default_default_XC8_assemblePreprocess_rule(SumProject_default_default_XC8_assemblePreprocess)
    list(APPEND SumProject_default_library_list "$<TARGET_OBJECTS:SumProject_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(SumProject_default_default_XC8_FILE_TYPE_compile)
add_library(SumProject_default_default_XC8_compile OBJECT ${SumProject_default_default_XC8_FILE_TYPE_compile})
    SumProject_default_default_XC8_compile_rule(SumProject_default_default_XC8_compile)
    list(APPEND SumProject_default_library_list "$<TARGET_OBJECTS:SumProject_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(SumProject_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(SumProject_default_default_XC8_objcopy_avr OBJECT ${SumProject_default_default_XC8_FILE_TYPE_objcopy_avr})
    SumProject_default_default_XC8_objcopy_avr_rule(SumProject_default_default_XC8_objcopy_avr)
    list(APPEND SumProject_default_library_list "$<TARGET_OBJECTS:SumProject_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(SumProject_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(SumProject_default_default_XC8_objcopy_lss OBJECT ${SumProject_default_default_XC8_FILE_TYPE_objcopy_lss})
    SumProject_default_default_XC8_objcopy_lss_rule(SumProject_default_default_XC8_objcopy_lss)
    list(APPEND SumProject_default_library_list "$<TARGET_OBJECTS:SumProject_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(SumProject_default_image_rmmUILWi ${SumProject_default_library_list})

set_target_properties(SumProject_default_image_rmmUILWi PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${SumProject_default_output_dir}")
target_link_libraries(SumProject_default_image_rmmUILWi PRIVATE ${SumProject_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
SumProject_default_link_rule( SumProject_default_image_rmmUILWi)


#Add objcopy steps
SumProject_default_objcopy_avr_rule(SumProject_default_image_rmmUILWi)
SumProject_default_objcopy_lss_rule(SumProject_default_image_rmmUILWi)

