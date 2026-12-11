##
## 密室杀手：平民/侦探 10 金锭 → 1 把枪
## 背包内已有 2 把手枪时不再兑换
##
scoreboard players set killer.tmp.weapon temp 0
execute store result score killer.tmp.weapon temp run clear @s carrot_on_a_stick[custom_data~{killer_item:"gun"}] 0
execute if score killer.tmp.weapon temp matches 2.. run return 0

clear @s gold_ingot 10
function minecraft:killerever/game/item_gun
tellraw @s ["§a已用 10 金锭兑换：手枪"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
