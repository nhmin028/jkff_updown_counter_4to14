open_project -project {C:\Users\huydr\Downloads\BACKUP\BACKUP\designer\main\main_fp\main.pro}
enable_device -name {MPFS095T} -enable 1
set_programming_file -name {MPFS095T} -file {C:\Users\huydr\Downloads\BACKUP\BACKUP\designer\main\main.ppd}
set_programming_action -action {PROGRAM} -name {MPFS095T} 
run_selected_actions
save_project
close_project
