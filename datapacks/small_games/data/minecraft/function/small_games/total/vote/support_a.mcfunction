## a：支持当前跳过投票
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute unless score total.game_mode state matches 1 run return 0
execute unless entity @s[tag=total.sel.a] run return 0
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_a
execute unless score tmp.skip.can board matches 1 run return 0
execute unless score total.skip.a.active board matches 1 run tellraw @s [{"text":"当前没有进行中的跳过投票。","color":"gray","bold":false}]
execute unless score total.skip.a.active board matches 1 run return 0
execute if entity @s[tag=total.skip.support] run tellraw @s [{"text":"你已经支持过本次跳过投票。","color":"gray","bold":false}]
execute if entity @s[tag=total.skip.support] run return 0
tag @s add total.skip.support
function minecraft:small_games/total/vote/count_a
function minecraft:small_games/total/vote/broadcast_a
function minecraft:small_games/total/vote/check_a
