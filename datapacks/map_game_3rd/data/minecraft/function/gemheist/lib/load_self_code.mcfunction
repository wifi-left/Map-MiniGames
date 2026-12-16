## 执行者（玩家/交互实体）身上有 gemheist.code 分，把对应槽位配置载入 gemheist:temp current
data modify storage minecraft:temp gemheist_idx set value {idx:0}
execute store result storage minecraft:temp gemheist_idx.idx int 1 run scoreboard players get @s gemheist.code
function minecraft:gemheist/lib/load_slot with storage minecraft:temp gemheist_idx
