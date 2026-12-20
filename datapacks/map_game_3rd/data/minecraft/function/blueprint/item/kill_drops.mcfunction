##
## 蓝图筑造：清除掉落在地的本游戏材料物品实体
##
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blueprint_block:1}}}}]
