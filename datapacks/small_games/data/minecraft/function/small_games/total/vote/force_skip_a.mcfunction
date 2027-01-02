## 管理员强制跳过（你宁愿 A 组）：任意 map.op 管理员随时可执行
execute unless entity @s[tag=map.op] run return 0
execute unless score total.game_mode state matches 1 run tellraw @s [{"text":"当前不是你宁愿模式。","color":"red","bold":false}]
execute unless score total.game_mode state matches 1 run return 0
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_a
execute if score tmp.skip.can board matches 0 run tellraw @s [{"text":"你宁愿 A 组当前没有可以强制跳过的游戏。","color":"red","bold":false}]
execute if score tmp.skip.can board matches 0 run return 0
tellraw @a[tag=play.total,tag=total.sel.a,tag=!GLOBAL.SPEC] [{"text":"\n","color":"dark_gray","bold":false},{"text":"管理员 ","color":"gold","bold":false},{"selector":"@s","color":"aqua","bold":false},{"text":" 强制跳过了当前游戏：","color":"gold","bold":false},{"text":"A组 · ","color":"yellow","bold":false},{"nbt":"total_game_wur.a.name","storage":"minecraft:temp","color":"light_purple","bold":false,"interpret":true},{"text":"\n","color":"dark_gray","bold":false}]
function minecraft:small_games/total/vote/reset_a
function minecraft:small_games/total/vote/skip_a
tellraw @s [{"text":"已强制跳过你宁愿 A 组当前游戏。","color":"green","bold":false}]
