## single：发起并自动支持
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute if score total.game_mode state matches 1 run return 0
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_single
execute unless score tmp.skip.can board matches 1 run return 0
execute if score total.skip.active board matches 1 run function minecraft:small_games/total/vote/remind_single
execute if score total.skip.active board matches 1 run return 0
function minecraft:small_games/total/vote/reset_single
scoreboard players set total.skip.active board 1
data remove storage minecraft:temp total_skip.single.initiator
execute at @s run function minecraft:team/lib/probe_name
execute if data storage minecraft:team_tmp probe.name run data modify storage minecraft:temp total_skip.single.initiator set from storage minecraft:team_tmp probe.name
execute unless data storage minecraft:temp total_skip.single.initiator run data modify storage minecraft:temp total_skip.single.initiator set value "玩家"
tag @s add total.skip.support
function minecraft:small_games/total/vote/count_single
function minecraft:small_games/total/vote/broadcast_single
function minecraft:small_games/total/vote/check_single
