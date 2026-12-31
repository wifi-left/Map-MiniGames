##
## 节日游戏：元旦·烟花大战 每 tick 逻辑
## 弩与烟花火箭自动补发；统计存活人数，只剩 1 人（或 0 人）立即结算
##
execute as @a[tag=festival.play,gamemode=adventure] run function minecraft:festival/firework/refill
scoreboard players set festival.alive board 0
execute as @a[tag=festival.play,gamemode=adventure] run scoreboard players add festival.alive board 1
execute if score festival.alive board matches ..1 run return run function minecraft:festival/over/over
