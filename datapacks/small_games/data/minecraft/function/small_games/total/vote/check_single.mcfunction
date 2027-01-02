## 检查 single 组投票：有投票进行中时更新人数、补发新加入者面板、判定全员支持
execute unless score total.skip.active board matches 1 run return 0
function minecraft:small_games/total/vote/count_single
execute if entity @a[tag=play.total,tag=!GLOBAL.SPEC,tag=!total.skip.panel] run function minecraft:small_games/total/vote/broadcast_single
execute if score total.skip.total board matches ..0 run function minecraft:small_games/total/vote/reset_single
execute if score total.skip.total board matches ..0 run return 0
execute if score total.skip.support board = total.skip.total board run function minecraft:small_games/total/vote/pass_single
