##
## 工坊大师：输出 Bingo 模式下一名上榜队伍（执行者为档案 marker）
## 行格式：第 X 名：N 组 [悬浮查看成员]（本组成员额外带“（你的小组）”）
## 第二行：已连线显示 ✔ 已经连线 X 条，未连线显示 未连线，后接完成 N/25 格
##
# 组号 = 队伍槽位 + 1（从 1 开始）
scoreboard players operation workshop.disp.teamno board = @s workshop.slot
scoreboard players add workshop.disp.teamno board 1
scoreboard players operation workshop.row.midx board = @s workshop.idx
scoreboard players set workshop.bingo.linked board 0
execute store result score workshop.bingo.linked board run data get entity @s data.linked

# 标记当前展示的 marker，供接收者玩家上下文读取其分数与 NBT
execute as @e[tag=workshop.rowself] run tag @s remove workshop.rowself
tag @s add workshop.rowself
execute as @a[team=workshop] run function workshop/rank/row_deliver_one
tag @s remove workshop.rowself
