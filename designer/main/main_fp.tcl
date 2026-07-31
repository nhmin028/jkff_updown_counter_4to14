new_project \
         -name {main} \
         -location {C:\Users\huydr\Downloads\tesst\jkff counter bidirectional\designer\main\main_fp} \
         -mode {chain} \
         -connect_programmers {FALSE}
add_actel_device \
         -device {MPFS095T} \
         -name {MPFS095T}
enable_device \
         -name {MPFS095T} \
         -enable {TRUE}
save_project
close_project
