scoreboard players set gemheist.state state 100
schedule function minecraft:gemheist/over/tp 5s replace

tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"宝石大劫案"},"§c游戏结束。"]
tellraw @a[tag=gemheist.play] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
execute as @a[tag=gemheist.play,gamemode=adventure] run gamemode spectator @s

## 清理场上宝石与掉落物
execute in minecraft:overworld run kill @e[tag=gemheist.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]
execute in minecraft:overworld run kill @e[type=marker,tag=gemheist.stolen.track]

## 清理玩家携带与临时状态（保留 gemheist.play 到 over/tp 处理派对/回到等待区）
tag @a[tag=gemheist.play] remove gemheist.carry
tag @a[tag=gemheist.play] remove gemheist.carry.stolen
tag @a[tag=gemheist.play] remove gemheist.channel
tag @a[tag=gemheist.play] remove gemheist.stealcd
tag @a[tag=gemheist.play] remove gemheist.dead
tag @a[tag=gemheist.play] remove gemheist.protect
scoreboard players reset @a[tag=gemheist.play] gemheist.t
scoreboard players reset @a[tag=gemheist.play] gemheist.code
item replace entity @a[tag=gemheist.play] weapon.offhand with air
item replace entity @a[tag=gemheist.play] armor.head with air
item replace entity @a[tag=gemheist.play] hotbar.7 with air
item replace entity @a[tag=gemheist.play] hotbar.8 with air
execute as @a[tag=gemheist.play] run attribute @s minecraft:attack_damage base reset
effect clear @a[tag=gemheist.play]
schedule clear minecraft:gemheist/try_reset
