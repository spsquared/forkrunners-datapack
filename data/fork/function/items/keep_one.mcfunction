# keep the first stack of $(item) on the player, delete the rest, run $(cb) if there was none
$data modify storage fork:data keep set value {item:"$(item)",fn:"fork:items/keep_slot"}
function fork:items/keep_start
$execute if score #keep_found fork_data matches 0 run $(cb)
