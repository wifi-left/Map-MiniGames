##
## 密室杀手：平民/侦探 10 金锭 → 1 把枪
##
clear @s gold_ingot 10
function minecraft:killerever/game/item_gun
tellraw @s ["§a已用 10 金锭兑换：手枪"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
