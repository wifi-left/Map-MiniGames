scoreboard players set gemheist.state state 0
execute in minecraft:overworld run forceload remove 608 -400 736 -272
execute in minecraft:overworld run kill @e[tag=gemheist.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]
execute in minecraft:overworld run kill @e[type=marker,tag=gemheist.stolen.track]

## 小游戏派对：触发下一局（首个命中队伍触发后会把所有 play.total 移回 play.total 队伍，后续检查自然为空）
execute if entity @a[team=gemheist.red,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute if entity @a[team=gemheist.blue,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute if entity @a[team=gemheist.yellow,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute if entity @a[team=gemheist.green,tag=play.total] run function minecraft:small_games/total/next_game_trigger

## 非派对玩家回到本游戏等待区（仅 4 个 play 队伍；已移至 play.total 的派对玩家不受影响）
execute as @a[team=gemheist.red] run function minecraft:gemheist/over/return_one
execute as @a[team=gemheist.blue] run function minecraft:gemheist/over/return_one
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/over/return_one
execute as @a[team=gemheist.green] run function minecraft:gemheist/over/return_one
team modify gemheist.wait friendlyFire false
