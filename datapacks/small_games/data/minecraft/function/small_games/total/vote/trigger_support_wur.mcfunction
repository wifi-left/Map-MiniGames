## 你宁愿模式：按玩家当前所属 A/B 组派发支持票
execute if entity @s[tag=total.sel.a] run function minecraft:small_games/total/vote/support_a
execute if entity @s[tag=total.sel.b] run function minecraft:small_games/total/vote/support_b
