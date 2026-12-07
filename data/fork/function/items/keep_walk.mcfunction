# pop the next slot from keep.queue and run $(fn) on it
# workaround since container.* isn't allowed in item replace/modify commands
data modify storage fork:data keep.slot set from storage fork:data keep.queue[0]
data remove storage fork:data keep.queue[0]
$function $(fn) with storage fork:data keep
execute if data storage fork:data keep.queue[0] run function fork:items/keep_walk with storage fork:data keep
