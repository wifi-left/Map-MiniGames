## 小游戏派对：跳过投票每秒检查（处理掉线/离开/新加入导致的人数变化）
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_single
execute if score tmp.skip.can board matches 1 if score total.skip.active board matches 1 run function minecraft:small_games/total/vote/check_single
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_a
execute if score tmp.skip.can board matches 1 if score total.skip.a.active board matches 1 run function minecraft:small_games/total/vote/check_a
execute store result score tmp.skip.can board run function minecraft:small_games/total/vote/gate_b
execute if score tmp.skip.can board matches 1 if score total.skip.b.active board matches 1 run function minecraft:small_games/total/vote/check_b
