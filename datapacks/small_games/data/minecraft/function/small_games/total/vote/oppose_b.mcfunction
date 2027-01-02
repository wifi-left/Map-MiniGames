## b：有人反对 → 重置本次投票并广播提示
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute unless score total.game_mode state matches 1 run return 0
execute unless entity @s[tag=total.sel.b] run return 0
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_b
execute unless score tmp.skip.can board matches 1 run return 0
execute unless score total.skip.b.active board matches 1 run tellraw @s [{"text":"当前没有进行中的跳过投票。","color":"gray","bold":false}]
execute unless score total.skip.b.active board matches 1 run return 0
execute if entity @s[tag=total.skip.support] run tellraw @s [{"text":"你已经支持过本次跳过投票，不能反对。","color":"gray","bold":false}]
execute if entity @s[tag=total.skip.support] run return 0
function minecraft:small_games/total/vote/reset_b
tellraw @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC] [{"text":"\n","color":"dark_gray","bold":false},{"text":"有人拒绝了请求。","color":"red","bold":false},{"text":" 本次跳过投票已重置，可以重新发起。","color":"gray","bold":false},{"text":"\n","color":"dark_gray","bold":false}]
