
##
## 方块扫雷：输出一名上榜者（执行者为档案 marker）
##
# 总用时 tick -> 秒.百分秒（1 tick = 0.05 秒）
scoreboard players operation sweeper.disp.sec board = @s sweeper.time
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.disp.sec board /= sweeper.tmp.20 temp
scoreboard players operation sweeper.disp.rem board = @s sweeper.time
scoreboard players operation sweeper.disp.rem board %= sweeper.tmp.20 temp
scoreboard players set sweeper.tmp.5 temp 5
scoreboard players operation sweeper.disp.rem board *= sweeper.tmp.5 temp

execute if score sweeper.disp.rem board matches ..9 run tellraw @a[team=sweeper] [{"text":"\u00a76\u00a7l第 "},{"score":{"name":"@s","objective":"sweeper.rank"},"color":"gold","bold":true},{"text":"\u00a7r 名 \u00a7e"},{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true},{"text":" \u00a77| \u00a7e累计得分 \u00a76"},{"score":{"name":"@s","objective":"sweeper.total"},"color":"gold"},{"text":" \u00a77| \u00a7b总用时 "},{"score":{"name":"sweeper.disp.sec","objective":"board"},"color":"aqua"},{"text":".0","color":"aqua"},{"score":{"name":"sweeper.disp.rem","objective":"board"},"color":"aqua"},{"text":" 秒","color":"aqua"}]
execute if score sweeper.disp.rem board matches 10.. run tellraw @a[team=sweeper] [{"text":"\u00a76\u00a7l第 "},{"score":{"name":"@s","objective":"sweeper.rank"},"color":"gold","bold":true},{"text":"\u00a7r 名 \u00a7e"},{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true},{"text":" \u00a77| \u00a7e累计得分 \u00a76"},{"score":{"name":"@s","objective":"sweeper.total"},"color":"gold"},{"text":" \u00a77| \u00a7b总用时 "},{"score":{"name":"sweeper.disp.sec","objective":"board"},"color":"aqua"},{"text":".","color":"aqua"},{"score":{"name":"sweeper.disp.rem","objective":"board"},"color":"aqua"},{"text":" 秒","color":"aqua"}]
