## 检查 b 组投票：有投票进行中时更新人数、补发新加入者面板、判定全员支持
execute unless score total.skip.b.active board matches 1 run return 0
function minecraft:small_games/total/vote/count_b
execute if entity @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC,tag=!total.skip.panel] run function minecraft:small_games/total/vote/broadcast_b
execute if score total.skip.b.total board matches ..0 run function minecraft:small_games/total/vote/reset_b
execute if score total.skip.b.total board matches ..0 run return 0
execute if score total.skip.b.support board = total.skip.b.total board run function minecraft:small_games/total/vote/pass_b
