##
## 幽匿潜行：刷新单个物资箱（执行者为物资点标记，位置在箱子上）
##
data merge block ~ ~ ~ {Items:[],LootTable:"sculk:supply"}
tag @s remove sculk.chest.cooling
scoreboard players set @s board 0
