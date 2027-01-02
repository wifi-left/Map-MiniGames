##
## 宝石大劫案：5 秒后单个非派对玩家回到等待区（执行者=本场玩家）
##
execute if entity @s[team=!play.total,gamemode=survival] run gamemode spectator @s
execute if entity @s[team=!play.total,gamemode=adventure] run gamemode spectator @s
execute if entity @s[team=!play.total,gamemode=!creative] run function minecraft:gemheist/join
