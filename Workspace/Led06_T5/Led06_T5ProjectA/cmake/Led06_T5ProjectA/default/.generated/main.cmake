include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(Led06_T5ProjectA_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(Led06_T5ProjectA_default_default_XC8_FILE_TYPE_assemble)
add_library(Led06_T5ProjectA_default_default_XC8_assemble OBJECT ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_assemble})
    Led06_T5ProjectA_default_default_XC8_assemble_rule(Led06_T5ProjectA_default_default_XC8_assemble)
    list(APPEND Led06_T5ProjectA_default_library_list "$<TARGET_OBJECTS:Led06_T5ProjectA_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(Led06_T5ProjectA_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(Led06_T5ProjectA_default_default_XC8_assemblePreprocess OBJECT ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_assemblePreprocess})
    Led06_T5ProjectA_default_default_XC8_assemblePreprocess_rule(Led06_T5ProjectA_default_default_XC8_assemblePreprocess)
    list(APPEND Led06_T5ProjectA_default_library_list "$<TARGET_OBJECTS:Led06_T5ProjectA_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(Led06_T5ProjectA_default_default_XC8_FILE_TYPE_compile)
add_library(Led06_T5ProjectA_default_default_XC8_compile OBJECT ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_compile})
    Led06_T5ProjectA_default_default_XC8_compile_rule(Led06_T5ProjectA_default_default_XC8_compile)
    list(APPEND Led06_T5ProjectA_default_library_list "$<TARGET_OBJECTS:Led06_T5ProjectA_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(Led06_T5ProjectA_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(Led06_T5ProjectA_default_default_XC8_objcopy_avr OBJECT ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_objcopy_avr})
    Led06_T5ProjectA_default_default_XC8_objcopy_avr_rule(Led06_T5ProjectA_default_default_XC8_objcopy_avr)
    list(APPEND Led06_T5ProjectA_default_library_list "$<TARGET_OBJECTS:Led06_T5ProjectA_default_default_XC8_objcopy_avr>")

endif()

# Handle files with suffix elf, for group default-XC8
if(Led06_T5ProjectA_default_default_XC8_FILE_TYPE_objcopy_lss)
add_library(Led06_T5ProjectA_default_default_XC8_objcopy_lss OBJECT ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_objcopy_lss})
    Led06_T5ProjectA_default_default_XC8_objcopy_lss_rule(Led06_T5ProjectA_default_default_XC8_objcopy_lss)
    list(APPEND Led06_T5ProjectA_default_library_list "$<TARGET_OBJECTS:Led06_T5ProjectA_default_default_XC8_objcopy_lss>")

endif()


# Main target for this project
add_executable(Led06_T5ProjectA_default_image_6Ky67__t ${Led06_T5ProjectA_default_library_list})

set_target_properties(Led06_T5ProjectA_default_image_6Ky67__t PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${Led06_T5ProjectA_default_output_dir}")
target_link_libraries(Led06_T5ProjectA_default_image_6Ky67__t PRIVATE ${Led06_T5ProjectA_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
Led06_T5ProjectA_default_link_rule( Led06_T5ProjectA_default_image_6Ky67__t)


#Add objcopy steps
Led06_T5ProjectA_default_objcopy_avr_rule(Led06_T5ProjectA_default_image_6Ky67__t)
Led06_T5ProjectA_default_objcopy_lss_rule(Led06_T5ProjectA_default_image_6Ky67__t)

