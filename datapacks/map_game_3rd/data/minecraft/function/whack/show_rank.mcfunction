##
## 打地鼠：每 15 秒公告当前排行榜前 3 名（名次 + 分数 + 玩家；同分并列）
## 参考 fishing/show_rank 的排名公告写法
##
execute unless score whack.state state matches 3 run return 0
scoreboard players operation whack.rank.timer board = whack.cfg.rank_interval board

tag @a[team=whack] remove whack.tobecalc
tag @a[team=whack] remove whack.win
tag @a[team=whack,scores={whack.cd=0..},gamemode=adventure] add whack.tobecalc
tellraw @a[team=whack] ["\n§6§l当前排行榜（前 3 名）"]

# 第一名
function minecraft:whack/rank/highest
tag @a[tag=whack.win] remove whack.tobecalc
execute as @a[tag=whack.win] run team leave @s
execute as @a[tag=whack.win] run tellraw @s ["§6第一名（你）：",{"selector":"@a[tag=whack.win]","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run tellraw @a[team=whack] ["§6第一名：",{"selector":"@s","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run team join whack @s
tag @a[tag=whack.win] remove whack.win

# 第二名
function minecraft:whack/rank/highest
tag @a[tag=whack.win] remove whack.tobecalc
execute as @a[tag=whack.win] run team leave @s
execute as @a[tag=whack.win] run tellraw @s ["§e第二名（你）：",{"selector":"@a[tag=whack.win]","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run tellraw @a[team=whack] ["§e第二名：",{"selector":"@s","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run team join whack @s
tag @a[tag=whack.win] remove whack.win

# 第三名
function minecraft:whack/rank/highest
tag @a[tag=whack.win] remove whack.tobecalc
execute as @a[tag=whack.win] run team leave @s
execute as @a[tag=whack.win] run tellraw @s ["§d第三名（你）：",{"selector":"@a[tag=whack.win]","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run tellraw @a[team=whack] ["§d第三名：",{"selector":"@s","color":"aqua"},{"text":" (","color":"green","extra":["",{"score":{"name":"whack.rank.max","objective":"board"},"color":"light_purple"},"分)"]}]
execute as @a[tag=whack.win] run team join whack @s
tag @a[tag=whack.win] remove whack.win

tag @a[team=whack] remove whack.tobecalc
