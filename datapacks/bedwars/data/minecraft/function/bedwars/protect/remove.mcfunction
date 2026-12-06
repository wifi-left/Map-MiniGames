# 起床战争：保护区内出现玩家可放置方块 → 掉落成物品并清空
# 调用者：protect/spawn、protect/shop（调用前已经 positioned 到目标方块）
# 用带精准采集的镐子执行 loot mine，保证方块本体掉落而不是什么都不掉
loot spawn ~ ~ ~ mine ~ ~ ~ minecraft:diamond_pickaxe[enchantments={silk_touch:1}]
setblock ~ ~ ~ air
