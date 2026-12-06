##
## 密室杀手：tick 逻辑
##
# 死亡区兜底
execute positioned -232 -60 -308 as @a[team=play.killer,distance=0..2,gamemode=adventure] at @s run function minecraft:killerever/died

# 老地图：所有存活玩家强制穿隐形靴子（灵魂绑定 + 免摔伤）
execute if score killer.map.now board matches 1 as @a[team=play.killer,gamemode=adventure] at @s unless items entity @s armor.feet leather_boots[custom_data~{killer:1}] run item replace entity @s armor.feet with leather_boots[custom_data={killer:1},enchantments={binding_curse:1},unbreakable={},attribute_modifiers=[{id:"fall",type:safe_fall_distance,amount:100,operation:"add_value"}],item_model="air",tooltip_display={hide_tooltip:true}]

# 飞刀（arrow）飞行 + 粒子轨迹
execute as @e[type=arrow,tag=killer.knife.fly] at @s run function minecraft:killerever/item/knife_arrow_tick

# 锁定掉落拾取
execute as @e[type=item,tag=killer.gun.drop] at @s run function minecraft:killerever/item/gun_drop_tick
execute as @e[type=item,tag=killer.knife.drop] at @s run function minecraft:killerever/item/knife_drop_tick

# 禁止主动丢弃：只限制刀/枪/指南针/换位这类道具；金锭允许丢弃
execute as @e[type=item,tag=!killer.locked] at @s if data entity @s Thrower if data entity @s Item.components."minecraft:custom_data".killer_item run function minecraft:killerever/game/no_drop
