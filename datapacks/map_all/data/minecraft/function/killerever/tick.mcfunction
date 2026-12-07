##
## 密室杀手：tick 逻辑
##
# 死亡区兜底
execute positioned -232 -60 -308 as @a[team=play.killer,distance=0..2,gamemode=adventure] at @s run function minecraft:killerever/died

# 环境伤害：触碰即淘汰（岩浆 / 硫磺尖刺尖端 / 滴水石锥尖端，仅游戏进行中）
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~ ~ lava run function minecraft:killerever/died
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~-1 ~ sulfur_spike[thickness=tip,vertical_direction=up] run function minecraft:killerever/died
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s if block ~ ~-1 ~ minecraft:pointed_dripstone[thickness=tip,vertical_direction=up] run function minecraft:killerever/died

# 老地图的隐形靴子已改到 second.mcfunction 里统一每秒补发（两张地图通用）

# 飞刀（arrow）飞行 + 粒子轨迹
execute as @e[type=arrow,tag=killer.knife.fly] at @s run function minecraft:killerever/item/knife_arrow_tick

# 锁定掉落拾取
execute as @e[type=item,tag=killer.gun.drop] at @s run function minecraft:killerever/item/gun_drop_tick
execute as @e[type=item,tag=killer.knife.drop] at @s run function minecraft:killerever/item/knife_drop_tick

# 禁止主动丢弃：只限制刀/枪/指南针/换位这类道具；金锭允许丢弃
execute as @e[type=item,tag=!killer.locked] at @s if data entity @s Thrower if data entity @s Item.components."minecraft:custom_data".killer_item run function minecraft:killerever/game/no_drop
