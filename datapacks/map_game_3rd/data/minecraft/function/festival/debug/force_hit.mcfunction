##
## 节日游戏：调试强制命中扣 5 血/淘汰（执行者为玩家，元旦对局中）
## 用法：/execute as <玩家> run function festival/debug/force_hit
##
execute unless score festival.state state matches 3 run return run tellraw @s ["§c[节日游戏调试] 仅对局进行中可强制命中。"]
execute unless score festival.mode board matches 1 run return run tellraw @s ["§c[节日游戏调试] 仅元旦·烟花大战模式可强制命中。"]
execute unless entity @s[tag=festival.play,gamemode=adventure] run return run tellraw @s ["§c[节日游戏调试] 需要对局中的存活玩家执行。"]
function minecraft:festival/firework/hit
execute unless entity @s[gamemode=spectator] run tellraw @s ["§a[节日游戏调试] 已强制命中一次（-5 血）。"]
