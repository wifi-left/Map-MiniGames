##
## 幽匿潜行：清理世界内的本游戏实体、掉落物、投射物与固定点状态
##
execute in minecraft:overworld run kill @e[tag=sculk.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{sculk_gem:1b}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{sculk_weapon:1b}}}}]
execute in minecraft:overworld run kill @e[tag=sculk.mob]
execute in minecraft:overworld run kill @e[tag=sculk.warden]
execute in minecraft:overworld run kill @e[tag=sculk.fc.impact]
execute in minecraft:overworld run kill @e[tag=sculk.fc.sound]
execute in minecraft:overworld run kill @e[tag=sculk.gem.point]
execute in minecraft:overworld run kill @e[tag=sculk.chest.point]
execute in minecraft:overworld run kill @e[type=item,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=arrow,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=spectral_arrow,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=snowball,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=egg,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=wind_charge,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run kill @e[type=fireball,x=-410,y=-48,z=186,dx=85,dy=34,dz=151]
execute in minecraft:overworld run function minecraft:sculk/cleanup/clear_chests
execute in minecraft:overworld run function minecraft:sculk/shrieker/reset_blocks
