##
## 执行者 = 赃物追踪 marker（@s）；持有者已离场/掉线，把赃物退回原主队原槽位（或同队任意空槽位）
##
data modify storage minecraft:temp gemheist_idx set value {idx:0}
execute store result storage minecraft:temp gemheist_idx.idx int 1 run scoreboard players get @s gemheist.code
function minecraft:gemheist/lib/load_slot with storage minecraft:temp gemheist_idx
execute if data storage gemheist:temp current run function minecraft:gemheist/vault/return_stolen with storage gemheist:temp current
scoreboard players reset @s gemheist.code
kill @s
