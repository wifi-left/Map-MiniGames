##
## 工坊大师：把装箱好的第 workshop.group.s 组（q 暂存组号）分配到第一波槽位或后续等待队列
##
execute if score workshop.group.s board >= workshop.group.k board run return 0

# 前 16 组直接进入第一波对应槽位
execute if score workshop.group.s board matches ..15 run function workshop/group/assign_wave_one

# 第 17 组及以后进入整队等待队列（不重置 q 为个人序号，保留同组同 q）
execute if score workshop.group.s board matches 16.. run function workshop/group/queue_group_one

scoreboard players add workshop.group.s board 1
return run function workshop/group/assign_groups
