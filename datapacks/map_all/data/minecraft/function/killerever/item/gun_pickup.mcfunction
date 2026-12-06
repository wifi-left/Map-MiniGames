##
## 密室杀手：捡起枪（以拾取者为 @s）
##
function minecraft:killerever/game/item_gun
scoreboard players set killer.picked temp 1
tellraw @s ["§a你捡起了一把手枪。"]
playsound entity.item.pickup player @s ~ ~ ~ 1 1 1
