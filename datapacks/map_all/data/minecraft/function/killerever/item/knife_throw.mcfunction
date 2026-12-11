##
## 密室杀手：丢出飞刀（右键）
## 用 arrow 作为飞刀实体：item 显示为剑，Motion 朝视线方向
##
execute unless score killer.state state matches 2 run return 0

# 原点方向的单位向量（marker Pos）
execute as @s at @s rotated as @s positioned 0.0 0.0 0.0 run summon marker ^ ^ ^2 {Tags:["killer.knife.dir"]}
# 在眼睛高度生成 arrow；item 决定外观/被捡起时的物品
execute positioned ~ ~1.6 ~ run summon arrow ~ ~ ~ {Tags:["killer.knife.fly"],item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"knife"},"minecraft:custom_model_data":{floats:[29f]},"minecraft:item_model":"minecraft:carrot_on_a_stick"}},NoGravity:1b,pickup:0b,damage:0.0d}
data modify entity @e[tag=killer.knife.fly,limit=1] Owner set from entity @s UUID
data modify entity @e[tag=killer.knife.fly,limit=1] Rotation set from entity @s Rotation
execute as @e[tag=killer.knife.fly,limit=1] run data modify entity @s Motion set from entity @e[tag=killer.knife.dir,limit=1] Pos
scoreboard players operation @e[tag=killer.knife.fly,limit=1] park.uuid = @s park.uuid
scoreboard players set @e[tag=killer.knife.fly,limit=1] PSTJ 24
kill @e[tag=killer.knife.dir]
playsound entity.arrow.shoot player @s ~ ~ ~ 1 1.2 1
