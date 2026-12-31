##
## 节日游戏：对局中每名存活玩家的动作栏 HUD（执行者 = 玩家）
## 春节：剩余时间 / 个人分数；元旦：存活人数 / 个人生命 / 剩余时间
##
execute if score festival.mode board matches 0 run title @s actionbar [{"text":"剩余 ","color":"yellow"},{"score":{"name":"festival.time","objective":"board"},"color":"red"},{"text":"s  |  ","color":"gray"},{"text":"我的分数 ","color":"yellow"},{"score":{"name":"@s","objective":"number"},"color":"aqua"}]
execute if score festival.mode board matches 1 run function minecraft:festival/hud_firework
