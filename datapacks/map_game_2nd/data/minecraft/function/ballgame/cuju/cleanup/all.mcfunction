# 蹴鞠：整场/开局清理（实体、球门、玩家状态、forceload）
function minecraft:ballgame/cuju/cleanup/round
# 结束/清理时恢复队伍默认不友伤
team modify ballgame friendlyFire false
execute in overworld run kill @e[type=iron_golem,tag=cuju.goal]
execute in overworld run forceload remove 971 -225 999 -121
tag @a remove cuju.player
tag @a remove cuju.pass.target
scoreboard players set cuju.countdown board 0
scoreboard players set cuju.tackle board 0
scoreboard players set cuju.lastteam board 0
scoreboard players set cuju.passed board 0