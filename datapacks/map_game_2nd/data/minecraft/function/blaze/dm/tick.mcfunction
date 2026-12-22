# 弹幕模式每 tick：自动弹幕、移动与碰撞、苦力怕追击/引信
execute as @a[tag=blaze.player,gamemode=adventure,team=blaze.team.a] at @s run function minecraft:blaze/dm/player/auto_tick
execute as @a[tag=blaze.player,gamemode=adventure,team=blaze.team.b] at @s run function minecraft:blaze/dm/player/auto_tick
execute as @e[type=item_display,tag=dm.bullet] at @s run function minecraft:blaze/dm/bullet/tick
execute as @e[type=creeper,tag=dm.creeper] at @s run function minecraft:blaze/dm/creeper/tick
