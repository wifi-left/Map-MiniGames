##
## 假方块：第二阶段 —— 到达目标点之后，伪装成脚下的方块
## 以假方块（block_display）为 @s 执行
##
data modify block 0 2 0 Items set value []
# 空气/不可见方块不允许伪装（#hideseek 通过 #bwplace 包含 replaceable）
execute at @s align xyz if block ~ ~-1 ~ air run return run kill @s
execute at @s align xyz if block ~ ~-1 ~ cave_air run return run kill @s
execute at @s align xyz if block ~ ~-1 ~ void_air run return run kill @s
execute at @s align xyz if block ~ ~-1 ~ light run return run kill @s
execute at @s align xyz if block ~ ~-1 ~ structure_void run return run kill @s
execute at @s align xyz unless block ~ ~-1 ~ #hideseek run return run kill @s
execute at @s align xyz if block ~ ~-1 ~ #hideseek run loot replace block 0 2 0 container.0 mine ~ ~-0.3 ~ shears[enchantments={"minecraft:silk_touch":1}]
# 拿不到物品的方块（水/岩浆等）同样不生成
execute unless data block 0 2 0 Items[0] run return run kill @s
execute if data block 0 2 0 Items[0] run data modify entity @s block_state set from block 0 2 0 Items[0].id
