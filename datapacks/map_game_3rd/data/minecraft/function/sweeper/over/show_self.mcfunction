
##
## 方块扫雷：向在线参与者输出自己的名次/累计分/总用时（执行者为玩家）
##
execute unless score @s sweeper.idx matches 0.. run return 0
tag @s add sweeper.self
scoreboard players operation sweeper.find.idx board = @s sweeper.idx
scoreboard players set @s sweeper.rank 0
scoreboard players set @s sweeper.total 0
scoreboard players set @s sweeper.time 0
execute as @e[tag=sweeper.player] if score @s sweeper.idx = sweeper.find.idx board run function minecraft:sweeper/over/copy_to_self
tag @s remove sweeper.self

scoreboard players operation sweeper.disp.sec board = @s sweeper.time
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.disp.sec board /= sweeper.tmp.20 temp
scoreboard players operation sweeper.disp.rem board = @s sweeper.time
scoreboard players operation sweeper.disp.rem board %= sweeper.tmp.20 temp
scoreboard players set sweeper.tmp.5 temp 5
scoreboard players operation sweeper.disp.rem board *= sweeper.tmp.5 temp

execute if score sweeper.disp.rem board matches ..9 run tellraw @s ["\u00a7e你的成绩：\u00a76\u00a7l第 ",{"score":{"name":"@s","objective":"sweeper.rank"},"color":"gold"},{"text":"\u00a7r \u00a7e名 \u00a77| \u00a7e累计得分 \u00a76"},{"score":{"name":"@s","objective":"sweeper.total"},"color":"gold"},{"text":" \u00a77| \u00a7b总用时 "},{"score":{"name":"sweeper.disp.sec","objective":"board"},"color":"aqua"},{"text":".0","color":"aqua"},{"score":{"name":"sweeper.disp.rem","objective":"board"},"color":"aqua"},{"text":" 秒","color":"aqua"}]
execute if score sweeper.disp.rem board matches 10.. run tellraw @s ["\u00a7e你的成绩：\u00a76\u00a7l第 ",{"score":{"name":"@s","objective":"sweeper.rank"},"color":"gold"},{"text":"\u00a7r \u00a7e名 \u00a77| \u00a7e累计得分 \u00a76"},{"score":{"name":"@s","objective":"sweeper.total"},"color":"gold"},{"text":" \u00a77| \u00a7b总用时 "},{"score":{"name":"sweeper.disp.sec","objective":"board"},"color":"aqua"},{"text":".","color":"aqua"},{"score":{"name":"sweeper.disp.rem","objective":"board"},"color":"aqua"},{"text":" 秒","color":"aqua"}]
