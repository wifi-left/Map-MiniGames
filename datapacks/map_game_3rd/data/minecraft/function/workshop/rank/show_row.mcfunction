##
## 工坊大师：输出一名上榜档案（执行者为档案 marker）
## 完成用时按 tick 换算为 秒.十分秒
##
scoreboard players operation workshop.disp.s10 board = @s workshop.time
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.disp.s10 board /= workshop.tmp.2 temp
scoreboard players set workshop.tmp.10 temp 10
scoreboard players operation workshop.disp.sec board = workshop.disp.s10 board
scoreboard players operation workshop.disp.sec board /= workshop.tmp.10 temp
scoreboard players operation workshop.disp.tenth board = workshop.disp.s10 board
scoreboard players operation workshop.disp.tenth board %= workshop.tmp.10 temp

execute if score @s workshop.done matches 1.. if score workshop.disp.tenth board matches 0 run tellraw @a[team=workshop] ["§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"workshop.disp.sec","objective":"board"},"color":"aqua"},".0 秒"]
execute if score @s workshop.done matches 1.. if score workshop.disp.tenth board matches 1.. run tellraw @a[team=workshop] ["§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"workshop.disp.sec","objective":"board"},"color":"aqua"},".",{"score":{"name":"workshop.disp.tenth","objective":"board"},"color":"aqua"}," 秒"]
execute if score @s workshop.done matches ..0 run tellraw @a[team=workshop] ["§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"yellow"}," §r名 §e",{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 --"]
