##
## 节日游戏：元旦·烟花大战 玩家 HUD（执行者 = 玩家）
## 直接读取玩家原版 Health（20 血制、每枪 -5，恒为整数点）显示个人血量
##
execute store result score festival.hp temp run data get entity @s Health
title @s actionbar [{"text":"存活 ","color":"yellow"},{"score":{"name":"festival.alive","objective":"board"},"color":"aqua"},{"text":" 人  |  ","color":"gray"},{"text":"生命 ","color":"yellow"},{"score":{"name":"festival.hp","objective":"temp"},"color":"red"},{"text":"/20  |  ","color":"gray"},{"text":"剩余 ","color":"yellow"},{"score":{"name":"festival.time","objective":"board"},"color":"red"},{"text":"s","color":"red"}]
