##
## 节奏回响：清除主世界掉落的音符物品与场地掉落物
##
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:2}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:3}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:4}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:5}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:6}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:7}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{rhythm_note:8}}}}]
# 清理节奏回响场地范围内的其他掉落物（玩家误丢的非音符物品等）
execute in minecraft:overworld run kill @e[type=item,x=-465,y=-66,z=332,dx=24,dy=12,dz=18]
