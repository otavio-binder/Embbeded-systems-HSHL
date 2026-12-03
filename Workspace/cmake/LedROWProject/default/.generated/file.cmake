# The following variables contains the files used by the different stages of the build process.
set(LedROWProject_default_default_XC8_FILE_TYPE_assemble)
set_source_files_properties(${LedROWProject_default_default_XC8_FILE_TYPE_assemble} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${LedROWProject_default_default_XC8_FILE_TYPE_assemble})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(LedROWProject_default_default_XC8_FILE_TYPE_assemblePreprocess
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../FolderLED/LedProject/main.S"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../LedRawFolder/LedRawProject/main.S"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../StatusRegFolder/StatusRegProject/main.S"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../SumFolder/SumProject/main.S")
set_source_files_properties(${LedROWProject_default_default_XC8_FILE_TYPE_assemblePreprocess} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${LedROWProject_default_default_XC8_FILE_TYPE_assemblePreprocess})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(LedROWProject_default_default_XC8_FILE_TYPE_compile
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../LedBarFolder/LedBarProject/main.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../LedROWFolder/LedROWProject/main.c")
set_source_files_properties(${LedROWProject_default_default_XC8_FILE_TYPE_compile} PROPERTIES LANGUAGE C)
set(LedROWProject_default_default_XC8_FILE_TYPE_link)
set(LedROWProject_default_default_XC8_FILE_TYPE_objcopy_avr)
set(LedROWProject_default_default_XC8_FILE_TYPE_objcopy_lss)
set(LedROWProject_default_image_name "default.elf")
set(LedROWProject_default_image_base_name "default")

# The output directory of the final image.
set(LedROWProject_default_output_dir "${CMAKE_CURRENT_SOURCE_DIR}/../../../out/LedROWProject")

# The full path to the final image.
set(LedROWProject_default_full_path_to_image ${LedROWProject_default_output_dir}/${LedROWProject_default_image_name})

# Potential output file extensions
set(output_extensions
    .hex
    .hxl
    .mum
    .o
    .sdb
    .sym
    .cmf)
list(TRANSFORM output_extensions PREPEND "${LedROWProject_default_output_dir}/${LedROWProject_default_image_base_name}")
