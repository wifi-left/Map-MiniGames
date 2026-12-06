##
## 密室杀手：被飞刀（近战）攻击（以受害者 @s 执行）
##
advancement revoke @s only killerever/knife_hurt
execute unless score killer.state state matches 2 run return 0
execute unless entity @s[gamemode=adventure] run return 0
# 记录击杀者：受害者附近手持飞刀的玩家（最近的一个），近战没有直接传击杀者
tag @s add killer.melee.self
scoreboard players set killer.by.tmp temp 0
execute at @s as @a[team=play.killer,gamemode=adventure,distance=..3,sort=nearest,tag=!killer.melee.self] if items entity @s weapon.mainhand paper[custom_data~{killer_item:"knife"}] if score killer.by.tmp temp matches 0 run scoreboard players operation killer.by.tmp temp = @s park.uuid
tag @s remove killer.melee.self
execute if entity @s[tag=killer.killer] if score killer.by.tmp temp matches 1.. run scoreboard players operation @s killer.by = killer.by.tmp temp
function minecraft:killerever/game/eliminate
