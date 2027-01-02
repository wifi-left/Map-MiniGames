# 加赛：同分玩家每人 1 球
scoreboard players set bowl.round board 4
scoreboard players set bowl.pass board 1
scoreboard players set bowl.turn board 1
scoreboard players set bowl.pending board 0
function minecraft:ballgame/bowls/round/reset_field
scoreboard players set bowl.total board 0
execute as @a[team=ballgame,scores={bowl.order=1..}] run scoreboard players add bowl.total board 1
tellraw @a[team=ballgame] ["\u00a76\u00a7l加赛开始！\u00a7e同分玩家每人 1 球，距目标球最近者获胜。"]
function minecraft:ballgame/bowls/round/start_turn
