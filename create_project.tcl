# EGO1 Board Test Project Creation Script
# 自动创建Vivado项目

# Set paths
set project_dir "D:/workspace/DL-BoardTest/project"
set project_name "ego1_board_test"
set src_dir "D:/workspace/DL-BoardTest/src"
set xdc_dir "D:/workspace/DL-BoardTest/constraints"

# Create project
create_project $project_name $project_dir -part xc7a35tcsg324-1 -force

# Set project properties
set_property target_language Verilog [current_project]

# Add source files
add_files -norecurse [list \
    "$src_dir/top.v" \
    "$src_dir/clk_div.v" \
    "$src_dir/led_test.v" \
    "$src_dir/btn_test.v" \
    "$src_dir/sw_test.v" \
    "$src_dir/seg_test.v" \
]

# Add constraint file
add_files -fileset constrs_1 -norecurse "$xdc_dir/ego1.xdc"

# Set top module
set_property top top [current_fileset]

# Update compile order
update_compile_order -fileset sources_1

puts "=========================================="
puts "Project created successfully!"
puts "Click 'Run Synthesis' to start"
puts "=========================================="
