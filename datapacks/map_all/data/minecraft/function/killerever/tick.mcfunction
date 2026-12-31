##
## 密室杀手：tick 逻辑
##
# 死亡区兜底
execute positioned -232 -60 -308 as @a[team=play.killer,distance=0..2,gamemode=adventure] at @s run function minecraft:killerever/died

# 环境伤害：触碰即淘汰（岩浆 / 硫磺尖刺尖端 / 滴水石锥尖端 / y<64，仅游戏进行中）
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~ ~ lava run function minecraft:killerever/died
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~-1 ~ sulfur_spike[thickness=tip,vertical_direction=up] run function minecraft:killerever/died
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~-1 ~ minecraft:pointed_dripstone[thickness=tip,vertical_direction=up] run function minecraft:killerever/died

# 碑谷：深渊保护——y<-55 缓降 I 5 秒；y<-58 拉回当前位置的 y=7 并缓降 I 5 秒
execute if score killer.map.now board matches 4 in overworld as @a[team=play.killer,gamemode=adventure] at @s if entity @s[y=-2048,dy=1993] run effect give @s slow_falling 5 0 true
execute if score killer.map.now board matches 4 in overworld as @a[team=play.killer,gamemode=adventure] at @s if entity @s[y=-2048,dy=1990] run function minecraft:killerever/maps/fall_rescue

# 4 号地图 碑谷：站在织布机上方获得漂浮
execute if score killer.map.now board matches 4 as @a[team=play.killer,gamemode=!spectator] at @s if block ~ ~-0.2 ~ loom run effect give @s levitation 1 17 true

# 老地图的隐形靴子已改到 second.mcfunction 里统一每秒补发（两张地图通用）

# 手枪冷却（tick 制：100 tick = 5 秒）与经验条显示
execute if score killer.state state matches 2 as @a[team=play.killer,scores={killer.cd=1..}] run function minecraft:killerever/item/gun_cd_tick

# 飞刀（arrow）飞行 + 粒子轨迹
execute as @e[type=arrow,tag=killer.knife.fly] at @s run function minecraft:killerever/item/knife_arrow_tick

# 锁定掉落拾取
execute as @e[type=item,tag=killer.gun.drop] at @s run function minecraft:killerever/item/gun_drop_tick
execute as @e[type=item,tag=killer.knife.drop] at @s run function minecraft:killerever/item/knife_drop_tick

# 禁止主动丢弃：只限制刀/枪/指南针/换位这类道具；金锭允许丢弃
execute as @e[type=item,tag=!killer.locked] at @s if data entity @s Thrower if data entity @s Item.components."minecraft:custom_data".killer_item run function minecraft:killerever/game/no_drop

# 巨树度假村：机关更新（卷帘门 / 断桥）
execute if score killer.map.now board matches 2 run function minecraft:killerever/special/doors_tick
execute if score killer.map.now board matches 2 run function minecraft:killerever/special/bridge_tick
