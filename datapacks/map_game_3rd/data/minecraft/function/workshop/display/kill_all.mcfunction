##
## 工坊大师：清理全部展示/交付实体（展示台物品+文本、交付台交互+文本）
##
execute in minecraft:overworld run kill @e[tag=workshop.display]
execute in minecraft:overworld run kill @e[type=interaction,tag=workshop.deliver]
execute in minecraft:overworld run kill @e[type=interaction,tag=workshop.view]
