scoreboard players set gemheist.state state 100
schedule function minecraft:gemheist/over/tp 5s replace

tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"宝石大劫案"},"§c游戏结束。"]
tellraw @a[team=gemheist.red] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
tellraw @a[team=gemheist.blue] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
tellraw @a[team=gemheist.yellow] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
tellraw @a[team=gemheist.green] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
execute as @a[team=gemheist.red,gamemode=adventure] run gamemode spectator @s
execute as @a[team=gemheist.blue,gamemode=adventure] run gamemode spectator @s
execute as @a[team=gemheist.yellow,gamemode=adventure] run gamemode spectator @s
execute as @a[team=gemheist.green,gamemode=adventure] run gamemode spectator @s

## 清理场上宝石与掉落物
execute in minecraft:overworld run kill @e[tag=gemheist.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]
execute in minecraft:overworld run kill @e[type=marker,tag=gemheist.stolen.track]

## 清理玩家携带与临时状态（仅 4 个 play 队伍中的玩家，不触碰已移至 play.total 的玩家）
execute as @a[team=gemheist.red] run function minecraft:gemheist/over/cleanup_one
execute as @a[team=gemheist.blue] run function minecraft:gemheist/over/cleanup_one
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/over/cleanup_one
execute as @a[team=gemheist.green] run function minecraft:gemheist/over/cleanup_one
schedule clear minecraft:gemheist/try_reset
