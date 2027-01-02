##
## 蓝图筑造：向在线玩家输出自己的名次/完成数/用时（执行者为玩家）
##
# 仅已完成正式上场（存在非 pending 档案）的当前队伍玩家计入成绩
execute unless entity @s[team=blueprint] run return 0
scoreboard players set @s blueprint.rank 0
scoreboard players set blueprint.find.idx board -1
scoreboard players operation blueprint.find.idx board = @s blueprint.idx
scoreboard players set blueprint.find.ok board 0
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] if score @s blueprint.idx = blueprint.find.idx board run scoreboard players set blueprint.find.ok board 1
execute if score blueprint.find.ok board matches 0 run return run tellraw @s ["§7你尚未上场，正在等待下一波。"]
tag @s add blueprint.selftag
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] if score @s blueprint.idx = blueprint.find.idx board run function blueprint/rank/copy_to_self
tag @s remove blueprint.selftag
execute unless score @s blueprint.rank matches 1.. run return run tellraw @s ["§7暂无成绩。"]

scoreboard players operation blueprint.disp.s10 board = @s blueprint.time
scoreboard players set blueprint.tmp.2 temp 2
scoreboard players operation blueprint.disp.s10 board /= blueprint.tmp.2 temp
scoreboard players set blueprint.tmp.10 temp 10
scoreboard players operation blueprint.disp.sec board = blueprint.disp.s10 board
scoreboard players operation blueprint.disp.sec board /= blueprint.tmp.10 temp
scoreboard players operation blueprint.disp.tenth board = blueprint.disp.s10 board
scoreboard players operation blueprint.disp.tenth board %= blueprint.tmp.10 temp

execute if score @s blueprint.done matches 1.. if score blueprint.disp.tenth board matches 0 run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"gold"},"§r §e名 §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"blueprint.disp.sec","objective":"board"},"color":"aqua"},".0 秒"]
execute if score @s blueprint.done matches 1.. if score blueprint.disp.tenth board matches 1.. run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"gold"},"§r §e名 §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"blueprint.disp.sec","objective":"board"},"color":"aqua"},".",{"score":{"name":"blueprint.disp.tenth","objective":"board"},"color":"aqua"}," 秒"]
execute if score @s blueprint.done matches ..0 run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"blueprint.rank"},"color":"gold"},"§r §e名 §7| §e完成数 §6",{"score":{"name":"@s","objective":"blueprint.done"},"color":"gold"}," §7| §b用时 --"]
