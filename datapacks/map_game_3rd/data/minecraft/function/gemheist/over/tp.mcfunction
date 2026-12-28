scoreboard players set gemheist.state state 0
execute in minecraft:overworld run forceload remove 608 -400 736 -272
execute in minecraft:overworld run kill @e[tag=gemheist.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]
execute in minecraft:overworld run kill @e[type=marker,tag=gemheist.stolen.track]

## 小游戏派对：触发下一局
execute if entity @a[tag=gemheist.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

## 非派对玩家回到本游戏等待区（派对玩家已被 next_game_trigger 转到 play.total 队伍）
execute as @a[tag=gemheist.play,team=!play.total,gamemode=survival] run gamemode spectator @s
execute as @a[tag=gemheist.play,team=!play.total,gamemode=adventure] run gamemode spectator @s
execute as @a[tag=gemheist.play,team=!play.total,gamemode=!creative] run function minecraft:gemheist/join
tag @a remove gemheist.play
team modify gemheist.wait friendlyFire false
