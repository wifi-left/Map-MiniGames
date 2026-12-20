##
## 蓝图筑造：输出一名上榜档案（执行者为档案 marker）
## 完成用时按 tick 换算为 秒.十分秒
##
scoreboard players operation blueprint.disp.s10 board = @s blueprint.time
scoreboard players set blueprint.tmp.2 temp 2
scoreboard players operation blueprint.disp.s10 board /= blueprint.tmp.2 temp
scoreboard players set blueprint.tmp.10 temp 10
scoreboard players operation blueprint.disp.sec board = blueprint.disp.s10 board
scoreboard players operation blueprint.disp.sec board /= blueprint.tmp.10 temp
scoreboard players operation blueprint.disp.tenth board = blueprint.disp.s10 board
scoreboard players operation blueprint.disp.tenth board %= blueprint.tmp.10 temp

execute if score @s blueprint.done matches 1.. if score blueprint.disp.tenth board matches 0 run tellraw @a[team=blueprint] ["§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"blueprint.disp.sec","objective":"board"},"color":"aqua"},".0 秒"]
execute if score @s blueprint.done matches 1.. if score blueprint.disp.tenth board matches 1.. run tellraw @a[team=blueprint] ["§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"blueprint.disp.sec","objective":"board"},"color":"aqua"},".",{"score":{"name":"blueprint.disp.tenth","objective":"board"},"color":"aqua"}," 秒"]
execute if score @s blueprint.done matches ..0 run tellraw @a[team=blueprint] ["§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 --"]
