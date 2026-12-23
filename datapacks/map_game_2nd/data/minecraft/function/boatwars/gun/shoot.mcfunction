# boatwars 船炮发射适配层：保留船触发、btw.gunspeed 升级与经验消耗（xp 由 usegun 处理）
# 速度换算：旧版每 tick 移动 max(1, btw.gunspeed) 格 -> 引擎速度 = max(1, btw.gunspeed) * 20
data modify storage gun:api params set value {profile:"line",damage:1,speed:160,distance:24,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:boatwars/gun/hit",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"boat",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
execute if entity @s[team=btw.play.a] run data modify storage gun:api params.team_id set value 1
execute if entity @s[team=btw.play.b] run data modify storage gun:api params.team_id set value 2
scoreboard players set #bw.gun.speed board 1
execute store result score #bw.gun.speed board run scoreboard players get @s btw.gunspeed
execute if score #bw.gun.speed board matches ..1 run scoreboard players set #bw.gun.speed board 1
scoreboard players set #bw.gun.c20 board 40
scoreboard players operation #bw.gun.speed board *= #bw.gun.c20 board
execute store result storage gun:api params.speed int 1 run scoreboard players get #bw.gun.speed board
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
return 1
