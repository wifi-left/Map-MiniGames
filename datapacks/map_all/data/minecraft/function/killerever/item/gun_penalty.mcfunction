##
## 密室杀手：枪杀错人的惩罚（以开枪者为 @s）
##
clear @s carrot_on_a_stick[custom_data~{killer_item:"gun"}] 1
execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.gun.drop","killer.gun.newdrop"],PickupDelay:32767,Item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"gun"},"minecraft:custom_model_data":{floats:[27f]}}}}
scoreboard players operation @e[tag=killer.gun.newdrop,limit=1] park.uuid = @s park.uuid
tag @e[tag=killer.gun.newdrop] remove killer.gun.newdrop
tellraw @s ["§c你杀错了人，枪已掉在地上，并陷入失明与缓慢。"]
effect give @s minecraft:blindness 8 0 true
effect give @s minecraft:slowness 8 1 true
playsound block.anvil.land player @s ~ ~ ~ 1 0.8 0
