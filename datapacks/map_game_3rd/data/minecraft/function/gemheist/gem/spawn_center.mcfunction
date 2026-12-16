## 在半径 3 圆的 29 个整数格中随机选一个位置刷新
execute store result score random temp run random value 0..28
data modify storage minecraft:temp gemheist_idx set value {idx:0}
execute store result storage minecraft:temp gemheist_idx.idx int 1 run scoreboard players get random temp
function minecraft:gemheist/lib/pick_center with storage minecraft:temp gemheist_idx
function minecraft:gemheist/gem/summon_center with storage gemheist:temp current_center
