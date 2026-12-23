# 发射后通用收尾：写回剩余 bullet 使用次数并播放旧版开火音效
# 跨维度借主世界临时容器处理物品，避免与引擎 storage gun:tmp（队伍分配）冲突
execute in overworld run item replace block 0 -64 0 container.0 from entity @s weapon.mainhand
execute in overworld store result block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".bullet int 1 run scoreboard players get gun.tmp board
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
return 1
