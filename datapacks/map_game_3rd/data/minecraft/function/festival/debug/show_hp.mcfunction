##
## 节日游戏：调试显示自己当前原版 Health（执行者 = 玩家）
##
execute store result score festival.hp temp run data get entity @s Health
tellraw @s ["§6[节日游戏调试] §7你的当前生命（原版 Health 点）：",{"score":{"name":"festival.hp","objective":"temp"}},"/20"]
