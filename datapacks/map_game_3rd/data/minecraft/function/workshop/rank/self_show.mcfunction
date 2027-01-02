##
## 工坊大师：向在线玩家输出自己的名次/积分/完成数/用时（执行者为玩家）
##
execute unless entity @s[team=workshop] run return 0
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/rank/self_show_bingo
scoreboard players set @s workshop.rank 0
scoreboard players set workshop.find.idx board -1
scoreboard players operation workshop.find.idx board = @s workshop.idx
scoreboard players set workshop.find.ok board 0
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] if score @s workshop.idx = workshop.find.idx board run scoreboard players set workshop.find.ok board 1
execute if score workshop.find.ok board matches 0 run return run tellraw @s ["§7你尚未上场，正在等待下一波。"]
tag @s add workshop.selftag
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] if score @s workshop.idx = workshop.find.idx board run function workshop/rank/copy_to_self
tag @s remove workshop.selftag
execute unless score @s workshop.rank matches 1.. run return run tellraw @s ["§7暂无成绩。"]

scoreboard players operation workshop.disp.s10 board = @s workshop.time
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.disp.s10 board /= workshop.tmp.2 temp
scoreboard players set workshop.tmp.10 temp 10
scoreboard players operation workshop.disp.sec board = workshop.disp.s10 board
scoreboard players operation workshop.disp.sec board /= workshop.tmp.10 temp
scoreboard players operation workshop.disp.tenth board = workshop.disp.s10 board
scoreboard players operation workshop.disp.tenth board %= workshop.tmp.10 temp

execute if score @s workshop.done matches 1.. if score workshop.disp.tenth board matches 0 run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"gold"},"§r §e名 §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"workshop.disp.sec","objective":"board"},"color":"aqua"},".0 秒"]
execute if score @s workshop.done matches 1.. if score workshop.disp.tenth board matches 1.. run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"gold"},"§r §e名 §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 ",{"score":{"name":"workshop.disp.sec","objective":"board"},"color":"aqua"},".",{"score":{"name":"workshop.disp.tenth","objective":"board"},"color":"aqua"}," 秒"]
execute if score @s workshop.done matches ..0 run tellraw @s ["§e你的成绩：§6§l第 ",{"score":{"name":"@s","objective":"workshop.rank"},"color":"gold"},"§r §e名 §7| §e积分 §6",{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"}," §7| §e完成数 §6",{"score":{"name":"@s","objective":"workshop.done"},"color":"gold"}," §7| §b用时 --"]
