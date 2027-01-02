# 开始下一轮（第 1~3 轮，每人 2 球）
scoreboard players add bowl.round board 1
scoreboard players set bowl.pass board 1
scoreboard players set bowl.turn board 1
scoreboard players set bowl.pending board 0
function minecraft:ballgame/bowls/round/reset_field
scoreboard players set bowl.total board 0
execute as @a[team=ballgame,scores={bowl.order=1..}] run scoreboard players add bowl.total board 1
tellraw @a[team=ballgame] ["\u00a76\u00a7l第 ",{"score":{"name":"bowl.round","objective":"board"},"color":"gold"},"\u00a76\u00a7l 轮开始！\u00a7e每人 2 球，先进行第 1 次击球。"]
function minecraft:ballgame/bowls/round/start_turn
