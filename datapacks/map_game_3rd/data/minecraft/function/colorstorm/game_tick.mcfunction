## tick 兜底：先识别并给场内未挂影子的雪球上色/挂影子（解决近距离雪球很快命中导致漏判）
execute in overworld as @e[type=snowball,tag=!colorstorm.snow.attached,x=2,y=7,z=-284,dx=50,dy=22,dz=50] at @s run function minecraft:colorstorm/snowball_claim

## 雪球影子标记：雪球消失时影子落在命中点，由 shadow_land 结算染色
tag @e[tag=colorstorm.shadow] remove colorstorm.shadow.riding
execute as @e[type=snowball,tag=colorstorm.snow] on passengers run tag @s add colorstorm.shadow.riding
execute as @e[tag=colorstorm.shadow] at @s run function minecraft:colorstorm/shadow_tick

## 主手雪球用完后自动补满一组（并带 0.6s 使用冷却组件）
execute as @a[gamemode=adventure,team=colorstorm,tag=colorstorm.red] at @s unless items entity @s minecraft:player_inventory minecraft:snowball run item replace entity @s weapon.mainhand with minecraft:snowball[use_cooldown={seconds:0.2,cooldown_group:"colorstorm:snowball"},item_model="red_wool"] 16
execute as @a[gamemode=adventure,team=colorstorm,tag=colorstorm.yellow] at @s unless items entity @s minecraft:player_inventory minecraft:snowball run item replace entity @s weapon.mainhand with minecraft:snowball[use_cooldown={seconds:0.2,cooldown_group:"colorstorm:snowball"},item_model="yellow_wool"] 16
execute as @a[gamemode=adventure,team=colorstorm,tag=colorstorm.green] at @s unless items entity @s minecraft:player_inventory minecraft:snowball run item replace entity @s weapon.mainhand with minecraft:snowball[use_cooldown={seconds:0.2,cooldown_group:"colorstorm:snowball"},item_model="lime_wool"] 16
execute as @a[gamemode=adventure,team=colorstorm,tag=colorstorm.blue] at @s unless items entity @s minecraft:player_inventory minecraft:snowball run item replace entity @s weapon.mainhand with minecraft:snowball[use_cooldown={seconds:0.2,cooldown_group:"colorstorm:snowball"},item_model="blue_wool"] 16

execute as @a[gamemode=adventure,team=colorstorm] at @s run kill @e[type=item,distance=..4]