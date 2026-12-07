# keep the first stack of $(item) on the player, delete the rest, run $(cb) if there was none
$data modify storage fork:data keep_checks set value {item:"$(item)",fn:"fork:items/checks/keep_one_slot"}
function fork:items/checks/keep_walk_start
$execute if score #keep_found fork_data matches 0 run $(cb)
