##
## 密室杀手：杀手 10 金锭 → 1 把飞刀
## 背包内已有 2 把飞刀时不再兑换
##
scoreboard players set killer.tmp.weapon temp 0
execute store result score killer.tmp.weapon temp run clear @s paper[custom_data~{killer_item:"knife"}] 0
execute if score killer.tmp.weapon temp matches 2.. run return 0

clear @s gold_ingot 10
function minecraft:killerever/game/item_knife
tellraw @s ["§a已用 10 金锭兑换：飞刀"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
