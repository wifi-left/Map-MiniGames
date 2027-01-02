function minecraft:small_games/total/vote/reset_b
execute as @a[tag=total.sel.b] in overworld run function minecraft:small_games/total/wur/call_back/player
scoreboard players set total.b.hastarted board 2
execute as @a[tag=total.sel.b] in overworld run function minecraft:small_games/total/wur/call_back/spec_player
