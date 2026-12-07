# keep_one, also applying $(modifier) to the kept stack
$data modify storage fork:data keep set value {item:"$(item)",modifier:"$(modifier)",fn:"fork:items/keep_slot_refill"}
function fork:items/keep_start
$execute if score #keep_found fork_data matches 0 run $(cb)
