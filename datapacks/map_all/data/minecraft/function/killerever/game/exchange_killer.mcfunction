##
## 密室杀手：杀手 10 金锭 → 1 把飞刀
##
clear @s gold_ingot 10
function minecraft:killerever/game/item_knife
tellraw @s ["§a已用 10 金锭兑换：飞刀"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
