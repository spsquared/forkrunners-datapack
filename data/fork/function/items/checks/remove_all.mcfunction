# delete every $(item) on the player outside armor slots
$data modify storage fork:data keep_checks set value {item:"$(item)",fn:"fork:items/checks/remove_slot"}
function fork:items/checks/keep_walk_start
