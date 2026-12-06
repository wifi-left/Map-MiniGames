##
## 密室杀手：捡起飞刀（以拾取者为 @s）
##
function minecraft:killerever/game/item_knife
scoreboard players set killer.picked temp 1
tellraw @s ["§a你捡回了飞刀。"]
playsound entity.item.pickup player @s ~ ~ ~ 1 1 1
