##
## 密室杀手：手枪命中（以中弹玩家为 @s）
##
tag @s add killer.gun.hit
# 被击杀的是杀手时，记录击杀者（killer.uid 临时分 = 开枪者 park.uuid）
execute if entity @s[tag=killer.killer] run scoreboard players operation @s killer.by = killer.uid temp
# 关键击杀：平民/侦探击杀杀手（派对计分用）
execute if entity @s[tag=killer.killer] as @a[tag=!killer.killer] if score @s park.uuid = killer.uid temp run tag @s add killer.keykill
execute if entity @s[tag=!killer.killer] as @a if score @s park.uuid = killer.uid temp unless entity @s[tag=killer.killer] run function minecraft:killerever/item/gun_penalty
function minecraft:killerever/game/eliminate
