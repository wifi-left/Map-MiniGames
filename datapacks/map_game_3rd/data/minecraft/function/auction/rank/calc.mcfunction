##
## 盲盒拍卖会：按金币数量排名（并列同名次），展示前 5 名
##
scoreboard players set auction.rank.pos board 1
tag @a[tag=auction.play] remove auction.ranked
tag @a[tag=auction.play] remove auction.rank.new
tellraw @a[team=auction] ["\n\n§6§l════ 最终排名（前 5 名） ════\n"]
function minecraft:auction/rank/step
tellraw @a[team=auction] ["\n§7（仅展示前 5 名；你的名次与金币见下方）\n\n"]
execute as @a[tag=auction.play] run function minecraft:auction/rank/self_msg
