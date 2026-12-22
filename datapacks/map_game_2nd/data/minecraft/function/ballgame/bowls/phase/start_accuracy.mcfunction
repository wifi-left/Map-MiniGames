# 开局 5s 倒计时结束：清理场上并开始准度赛
function minecraft:ballgame/bowls/cleanup/entities
function minecraft:ballgame/bowls/target/spawn_marker
scoreboard players set bowl.round board 0
scoreboard players set bowl.pass board 0
scoreboard players set bowl.turn board 1
scoreboard players set bowl.pending board 0
tellraw @a[team=ballgame] ["\u00a76\u00a7l准度赛开始！\u00a7e每人 1 球，距离目标球最近者先手。"]
scoreboard players set bowl.phase board 2
function minecraft:ballgame/bowls/accuracy/start_turn
