##
## 密室杀手：空间互换（随机两名其他存活玩家）
##
execute unless score killer.state state matches 2 run return 0

tag @a remove killer.swap.a
tag @a remove killer.swap.b
tag @a remove killer.swap.self
tag @s add killer.swap.self
execute as @a[team=play.killer,gamemode=adventure,tag=!killer.swap.self,limit=1,sort=random] run tag @s add killer.swap.a
execute as @a[team=play.killer,gamemode=adventure,tag=!killer.swap.self,tag=!killer.swap.a,limit=1,sort=random] run tag @s add killer.swap.b
execute unless entity @a[tag=killer.swap.a] run return run function minecraft:killerever/item/swap_fail
execute unless entity @a[tag=killer.swap.b] run return run function minecraft:killerever/item/swap_fail

execute as @a[tag=killer.swap.a] at @s run summon marker ~ ~ ~ {Tags:["killer.swap.pa"]}
execute as @a[tag=killer.swap.b] at @s run summon marker ~ ~ ~ {Tags:["killer.swap.pb"]}
execute as @a[tag=killer.swap.a] run tp @s @e[tag=killer.swap.pb,limit=1]
execute as @a[tag=killer.swap.b] run tp @s @e[tag=killer.swap.pa,limit=1]
kill @e[tag=killer.swap.pa]
kill @e[tag=killer.swap.pb]

tellraw @s ["§a空间互换已使用。"]
playsound entity.enderman.teleport player @a ~ ~ ~ 1 0.7 1
particle minecraft:portal ~ ~ ~ 0 0 0 1 30 normal @a
tag @a remove killer.swap.a
tag @a remove killer.swap.b
tag @s remove killer.swap.self
