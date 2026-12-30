##
## 工坊大师：Bingo 模式下统计严格优于当前档案的其他档案数量（执行者为其他档案 marker）
## 规则：有连线 > 无连线；双方都有连线只比首次连线用时（短者严格更优；完全相等直接并列，不看后续格数/积分）
## 仅双方未连线时才比：完成格数多者 → 总积分高者 → 最后一格用时短者；仍同并列（1,2,2,4）
##
execute if entity @s[tag=workshop.currank] run return 0

# bcmp.a / bcmp.b 始终保存双方“是否连线”标记（1/0），下方所有 matches 1 守卫都读它，绝不在守卫前覆盖它
scoreboard players set workshop.bcmp.a board 0
scoreboard players set workshop.bcmp.b board 0
execute store result score workshop.bcmp.a board run data get entity @s data.linked
execute as @e[tag=workshop.currank,limit=1] store result score workshop.bcmp.b board run data get entity @s data.linked

# 是否连线优先：已连线严格优于未连线
execute if score workshop.bcmp.a board > workshop.bcmp.b board run return run scoreboard players add workshop.rank.cnt board 1
execute if score workshop.bcmp.a board < workshop.bcmp.b board run return 0

# 双方都有连线：只比首次连线用时（bcmp.c 存候选用时，bcmp.d 存对比方用时，不覆盖 bcmp.a 连线标志）
scoreboard players set workshop.bcmp.c board 0
scoreboard players set workshop.bcmp.d board 0
execute if score workshop.bcmp.a board matches 1 run scoreboard players operation workshop.bcmp.c board = @s workshop.time
execute if score workshop.bcmp.a board matches 1 run scoreboard players operation workshop.bcmp.d board = @e[tag=workshop.currank,limit=1] workshop.time
execute if score workshop.bcmp.a board matches 1 if score workshop.bcmp.c board < workshop.bcmp.d board run return run scoreboard players add workshop.rank.cnt board 1
execute if score workshop.bcmp.a board matches 1 if score workshop.bcmp.c board > workshop.bcmp.d board run return 0
# 双方已连线且用时完全相同 → 直接并列返回（后续操作不影响连线排名）
execute if score workshop.bcmp.a board matches 1 run return 0

# 以下仅双方均未连线（bcmp.a == 0 且 bcmp.b == 0）才会到达：完成格数多者靠前
scoreboard players operation workshop.bcmp.a board = @s workshop.done
scoreboard players operation workshop.bcmp.b board = @e[tag=workshop.currank,limit=1] workshop.done
execute if score workshop.bcmp.a board > workshop.bcmp.b board run return run scoreboard players add workshop.rank.cnt board 1
execute if score workshop.bcmp.a board < workshop.bcmp.b board run return 0

# 同格数比总积分（难度加权）高者靠前
scoreboard players operation workshop.bcmp.a board = @s workshop.score
scoreboard players operation workshop.bcmp.b board = @e[tag=workshop.currank,limit=1] workshop.score
execute if score workshop.bcmp.a board > workshop.bcmp.b board run return run scoreboard players add workshop.rank.cnt board 1
execute if score workshop.bcmp.a board < workshop.bcmp.b board run return 0

# 同分比完成最后一格的用时短者靠前（双方至少点亮过 1 格才比较；lasttime 缺失按 0）
scoreboard players set workshop.bcmp.a board 0
scoreboard players set workshop.bcmp.b board 0
execute store result score workshop.bcmp.a board run data get entity @s data.lasttime
execute as @e[tag=workshop.currank,limit=1] store result score workshop.bcmp.b board run data get entity @s data.lasttime
execute if score @s workshop.done matches 1.. if score @e[tag=workshop.currank,limit=1] workshop.done matches 1.. if score workshop.bcmp.a board < workshop.bcmp.b board run scoreboard players add workshop.rank.cnt board 1
return 0
