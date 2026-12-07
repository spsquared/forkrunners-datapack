# pop the next slot from keep.queue and run $(fn) on it
# workaround since container.* isn't allowed in item replace/modify commands
data modify storage fork:data keep_checks.slot set from storage fork:data keep_checks.queue[0]
data remove storage fork:data keep_checks.queue[0]
$function $(fn) with storage fork:data keep_checks
execute if data storage fork:data keep_checks.queue[0] run function fork:items/checks/keep_walk with storage fork:data keep_checks
