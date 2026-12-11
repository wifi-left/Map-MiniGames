##
## 密室杀手：游戏结束 5 秒后回到等待区
##
gamemode adventure @a[gamemode=spectator,team=play.killer]
gamemode adventure @a[gamemode=spectator,team=wait.killer]
scoreboard players set killer.state state 0

execute if entity @a[team=play.killer,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute as @a[gamemode=adventure,team=wait.killer] run function killerever/join
execute as @a[gamemode=adventure,team=play.killer] run function killerever/join

tag @a remove killer.killer
tag @a remove killer.saver
tag @a remove killer.runner
tag @a remove killer.tobeassained

# 清理各图的 forceload（cleanup 正常已移除，这里兜底）
schedule clear minecraft:killerever/maps/cleanup
forceload remove -382 -407 -284 -309
forceload remove -281 -394 -209 -303
forceload remove -422 -581 -334 -432
forceload remove -504 -297 -386 -407
bossbar set killerever:timer players
