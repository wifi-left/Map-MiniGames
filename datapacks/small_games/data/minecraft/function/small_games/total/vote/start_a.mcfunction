## a：发起并自动支持
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute unless score total.game_mode state matches 1 run return 0
execute unless entity @s[tag=total.sel.a] run return 0
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_a
execute unless score tmp.skip.can board matches 1 run return 0
execute if score total.skip.a.active board matches 1 run function minecraft:small_games/total/vote/remind_a
execute if score total.skip.a.active board matches 1 run return 0
function minecraft:small_games/total/vote/reset_a
scoreboard players set total.skip.a.active board 1
data remove storage minecraft:temp total_skip.a.initiator
execute at @s run function minecraft:team/lib/probe_name
execute if data storage minecraft:team_tmp probe.name run data modify storage minecraft:temp total_skip.a.initiator set from storage minecraft:team_tmp probe.name
execute unless data storage minecraft:temp total_skip.a.initiator run data modify storage minecraft:temp total_skip.a.initiator set value "玩家"
tag @s add total.skip.support
function minecraft:small_games/total/vote/count_a
function minecraft:small_games/total/vote/broadcast_a
function minecraft:small_games/total/vote/check_a
