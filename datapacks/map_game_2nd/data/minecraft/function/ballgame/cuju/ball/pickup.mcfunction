# 蹴鞠：玩家触碰自由球后获得持弓（执行者=拾球玩家，位置=球位置）
# 只允许合法参赛者、无现持球者、且球仍存在时拾取，保证全局只有一名玩家得到球
execute unless entity @s[team=ballgame,gamemode=adventure,tag=cuju.player] run return 0
execute if entity @a[tag=cuju.holder] run return 0
execute unless entity @e[type=armor_stand,tag=cuju.ball,distance=..2] run return 0
function minecraft:ballgame/cuju/ball/clear
function minecraft:ballgame/cuju/player/give_ball
tellraw @a[team=ballgame] [{"selector":"@s"}," §e拿到了自由球！"]
title @s actionbar ["§a你拿到了球！§e射中对方铁傀儡球门得分！"]
execute at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1