# keep_one, also applying $(modifier) to the kept stack
$data modify storage fork:data keep_checks set value {item:"$(item)",modifier:"$(modifier)",fn:"fork:items/checks/keep_one_and_modify_slot"}
function fork:items/checks/keep_walk_start
$execute if score #keep_found fork_data matches 0 run $(cb)
