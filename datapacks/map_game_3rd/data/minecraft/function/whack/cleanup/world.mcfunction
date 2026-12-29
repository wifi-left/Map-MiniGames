##
## 打地鼠：清理场地目标实体、洞口状态与掉落物（静态场地，不做 clone）
##
execute in minecraft:overworld run kill @e[type=interaction,tag=whack.target]
execute in minecraft:overworld run kill @e[type=item_display,tag=whack.disp]
function minecraft:whack/slot/clear_all
execute in minecraft:overworld run kill @e[type=item,x=-472,y=-64,z=184,dx=40,dy=24,dz=40]
