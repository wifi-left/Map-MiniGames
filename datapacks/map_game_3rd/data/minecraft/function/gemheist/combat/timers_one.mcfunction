##
## 宝石大劫案：更新单个在线玩家的偷取冷却/保护/重生倒计时（执行者=玩家）
##
execute if entity @s[tag=gemheist.stealcd] run scoreboard players remove @s gemheist.t 1
execute if entity @s[tag=gemheist.stealcd,scores={gemheist.t=..0}] run tag @s remove gemheist.stealcd
execute if entity @s[tag=gemheist.protect] run scoreboard players remove @s gemheist.t 1
execute if entity @s[tag=gemheist.protect,scores={gemheist.t=..0}] run tag @s remove gemheist.protect
execute if entity @s[tag=gemheist.dead] run scoreboard players remove @s gemheist.t 1
