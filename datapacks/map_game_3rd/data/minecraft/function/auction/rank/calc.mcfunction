##
## 盲盒拍卖会：按金币数量排名（含离场/掉线档案 marker），展示前 5 名与自己的成绩
##
execute in minecraft:overworld as @e[tag=auction.marker] run scoreboard players set @s auction.rank 0
execute in minecraft:overworld as @e[tag=auction.marker] run tag @s remove auction.ranked
execute in minecraft:overworld as @e[tag=auction.marker] run tag @s remove auction.rank.new

tellraw @a[team=auction] ["\n\n§6§l════ 最终排名（前 5 名） ════\n"]
scoreboard players set auction.rank.pos board 1
function minecraft:auction/rank/step
tellraw @a[team=auction] ["\n§7（仅展示前 5 名；你的名次与金币见下方）\n\n"]

# 把档案 marker 中的最终名次同步回仍在场玩家（离场/掉线者仍以 marker 参与排名）
execute as @a[tag=auction.play] run function minecraft:auction/rank/sync_self
execute as @a[tag=auction.play] run function minecraft:auction/rank/self_msg
