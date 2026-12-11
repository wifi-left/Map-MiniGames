##
## 定点工具：给当前玩家一个用于标记地图定点的 spawn egg
## 用法：/function dev/point_egg
## 放在方块上后，下一 tick 会在聊天栏输出对齐后的方块坐标，并回收标记实体
##
give @s minecraft:pig_spawn_egg[item_name="§e定点工具",lore=["§7放在方块上，聊天栏输出对齐后的方块坐标"],entity_data={id:"minecraft:armor_stand",Tags:["dev.point"],Invulnerable:true,Invisible:true}] 1
tellraw @s ["§8[§e定点工具§8] §7已获得标记 spawn egg；放在方块上后会在聊天栏输出对齐坐标。"]