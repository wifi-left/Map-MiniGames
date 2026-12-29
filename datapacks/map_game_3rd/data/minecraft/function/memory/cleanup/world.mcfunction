##
## 记忆配对：清理场地实体、盖牌方块与掉落物（静态场地，不做 clone）
##
execute in minecraft:overworld run kill @e[type=interaction,tag=memory.card]
execute in minecraft:overworld run kill @e[type=item_display,tag=memory.disp]
function minecraft:memory/board/uncover_all
execute in minecraft:overworld run kill @e[type=item,x=-459,y=-62,z=232,dx=13,dy=40,dz=20]
data remove storage memory:round items
data remove storage memory:round cur
