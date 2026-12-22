advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
# 重新补充已消耗的技能物品
execute if items entity @s weapon.mainhand air run item replace entity @s weapon.mainhand with golden_apple[!food,item_name={text:"治疗波",color:"aqua"},lore=[{text:"长按右键释放：回复附近队友并清除部分负面效果（冷却 15 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.beacon.activate"},use_cooldown={seconds:15,cooldown_group:"blaze.medic_wave"},max_stack_size=1,custom_data={blaze:"job",blaze_skill:"medic_wave"}]
execute unless items entity @s weapon.mainhand air if items entity @s weapon.offhand air run item replace entity @s weapon.offhand with golden_apple[!food,item_name={text:"治疗波",color:"aqua"},lore=[{text:"长按右键释放：回复附近队友并清除部分负面效果（冷却 15 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.beacon.activate"},use_cooldown={seconds:15,cooldown_group:"blaze.medic_wave"},max_stack_size=1,custom_data={blaze:"job",blaze_skill:"medic_wave"}]
execute unless items entity @s weapon.mainhand air unless items entity @s weapon.offhand air run give @s golden_apple[!food,item_name={text:"治疗波",color:"aqua"},lore=[{text:"长按右键释放：回复附近队友并清除部分负面效果（冷却 15 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.beacon.activate"},use_cooldown={seconds:15,cooldown_group:"blaze.medic_wave"},max_stack_size=1,custom_data={blaze:"job",blaze_skill:"medic_wave"}] 1
# 治疗并清除负面效果（8 格内同队冒险模式玩家）
execute if entity @s[team=blaze.team.a] at @s run effect give @a[team=blaze.team.a,distance=..8,gamemode=adventure] instant_health 1 1 true
execute if entity @s[team=blaze.team.a] at @s run effect give @a[team=blaze.team.a,distance=..8,gamemode=adventure] regeneration 3 0 true
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] poison
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] wither
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] slowness
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] weakness
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] mining_fatigue
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] blindness
execute if entity @s[team=blaze.team.a] at @s run effect clear @a[team=blaze.team.a,distance=..8,gamemode=adventure] darkness
execute if entity @s[team=blaze.team.b] at @s run effect give @a[team=blaze.team.b,distance=..8,gamemode=adventure] instant_health 1 1 true
execute if entity @s[team=blaze.team.b] at @s run effect give @a[team=blaze.team.b,distance=..8,gamemode=adventure] regeneration 3 0 true
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] poison
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] wither
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] slowness
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] weakness
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] mining_fatigue
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] blindness
execute if entity @s[team=blaze.team.b] at @s run effect clear @a[team=blaze.team.b,distance=..8,gamemode=adventure] darkness
# 表现与提示
execute at @s run particle minecraft:heart ~ ~1.2 ~ 0.8 0.6 0.8 0.02 20 normal
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.6 0.6 0.6 0.05 15 normal
execute at @s run playsound block.beacon.activate player @a[distance=..10] ~ ~ ~ 1 1.4 1
tellraw @s ["\u00a7a治疗波已释放：回复附近队友并驱散部分负面效果。"]
