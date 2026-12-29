##
## 洞洞墙：检查当前行覆盖的墙格（执行者 = 存活玩家 @s）
## hole.tmp.idx = 本行左列墙格编号；若右边界跨列（ixmax > ixmin）再检查 idx+1
##
function minecraft:hole/hit_row
execute if score @s number matches 1.. run return 0
execute unless score hole.tmp.ixmax temp > hole.tmp.ixmin temp run return 0
scoreboard players add hole.tmp.idx temp 1
function minecraft:hole/hit_row
scoreboard players remove hole.tmp.idx temp 1
