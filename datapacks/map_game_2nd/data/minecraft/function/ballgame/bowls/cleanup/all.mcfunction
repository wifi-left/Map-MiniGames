# 整场/调试清理：实体、掉落物、玩家状态、forceload 与全局临时分数
function minecraft:ballgame/bowls/cleanup/entities
function minecraft:ballgame/bowls/cleanup/players
execute in overworld run forceload remove 665 -238 701 -155
scoreboard players set bowl.phase board 0
scoreboard players set bowl.timer board 0
scoreboard players set bowl.round board 0
scoreboard players set bowl.pass board 0
scoreboard players set bowl.turn board 0
scoreboard players set bowl.total board 0
scoreboard players set bowl.pending board 0
scoreboard players set bowl.next_pid board 0
