##
## 密室杀手：掉一把死者的枪（以死者为 @s，递归处理多把）
##
clear @s carrot_on_a_stick[custom_data~{killer_item:"gun"}] 1
execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.gun.drop","killer.gun.newdrop"],PickupDelay:32767,Item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"gun"},"minecraft:custom_model_data":{floats:[27f]}}}}
scoreboard players operation @e[tag=killer.gun.newdrop,limit=1] park.uuid = @s park.uuid
tag @e[tag=killer.gun.newdrop] remove killer.gun.newdrop
scoreboard players remove killer.tmp.guns temp 1
execute if score killer.tmp.guns temp matches 1.. run function minecraft:killerever/game/drop_one_gun
