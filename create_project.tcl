# EGO1 Board Test Project Creation Script
# 自动生成的TCL脚本

# 设置项目路径
set project_dir "D:/workspace/DL-BoardTest/project"
set project_name "ego1_board_test"
set src_dir "D:\workspace\DL-BoardTest\src"
set constraints_dir "D:\workspace\DL-BoardTest\constraints"

# 创建项目
create_project $project_name $project_dir -part xc7a35tcsg324-1 -force

# 设置项目属性
set_property target_language Verilog [current_project]

# 添加源文件
add_files -norecurse [glob -nocomplain $src_dir/*.v]

# 添加约束文件
add_files -fileset constrs_1 -norecurse [glob -nocomplain $constraints_dir/*.xdc]

# 设置顶层模块
set_property top top [current_fileset]

# 更新编译顺序
update_compile_order -fileset sources_1

puts "=========================================="
puts "项目创建完成！"
puts "请点击 'Run Synthesis' 开始综合"
puts "=========================================="
