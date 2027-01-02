function minecraft:small_games/total/vote/reset_a
execute as @a[tag=total.sel.a] in overworld run function minecraft:small_games/total/wur/call_back/player
scoreboard players set total.a.hastarted board 2
execute as @a[tag=total.sel.a] in overworld run function minecraft:small_games/total/wur/call_back/spec_player
