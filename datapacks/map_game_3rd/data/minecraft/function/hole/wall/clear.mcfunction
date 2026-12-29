##
## 洞洞墙：清理墙体全部实体（展示实体、载具盔甲架、潜影盒乘客，及历史残留）
##
execute in minecraft:overworld run kill @e[type=shulker,tag=hole.wall]
execute in minecraft:overworld run kill @e[type=armor_stand,tag=hole.wall.carrier]
execute in minecraft:overworld run kill @e[type=block_display,tag=hole.wall]
execute in minecraft:overworld run kill @e[tag=hole.wall]
