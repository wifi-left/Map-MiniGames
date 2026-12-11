##
## 密室杀手：每秒逻辑
##
spawnpoint @a[team=play.killer] -232 -60 -308

# 持续无敌：每秒刷新 5 秒抗性提升 25（只防伤害，不防飞刀/枪的逻辑淘汰）
effect give @a[team=play.killer,gamemode=adventure] minecraft:resistance 5 25 true

# 全员隐形靴子：每秒检查，没有/不是本局靴子就补发（两张地图通用）
# 灵魂绑定 + 免摔伤 100 + 攻击伤害 -2 + 着火时间 -100%（attribute 不显示在 tooltip）
execute as @a[team=play.killer,gamemode=adventure] unless items entity @s armor.feet leather[custom_data~{killer:1}] run item replace entity @s armor.feet with leather[equippable={slot:"feet"},custom_data={killer:1},enchantments={binding_curse:1},unbreakable={},attribute_modifiers=[{id:"fall",type:safe_fall_distance,amount:100,operation:"add_value"},{id:"killer.boots.attack",type:attack_damage,amount:-2,operation:"add_value"},{id:"killer.boots.fire",type:burning_time,amount:-100,operation:"add_multiplied_total"}],item_model="air",tooltip_display={hide_tooltip:true}]

# 人数统计（只算冒险模式的存活玩家）
scoreboard players set play.killer.player tick 0
scoreboard players set play.killer.killer tick 0
scoreboard players set play.killer.runner tick 0
execute as @a[team=play.killer,gamemode=adventure] run scoreboard players add play.killer.player tick 1
execute as @a[team=play.killer,tag=killer.killer,gamemode=adventure] run scoreboard players add play.killer.killer tick 1
execute as @a[team=play.killer,tag=killer.runner,gamemode=adventure] run scoreboard players add play.killer.runner tick 1

## killer.state:
# 0 空闲；1 倒计时；2 游戏中；100 结束

# 胜负（只在游戏中）
execute if score killer.state state matches 2 if score play.killer.runner tick matches ..0 run function minecraft:killerever/over/killer
execute if score killer.state state matches 2 if score play.killer.killer tick matches ..0 run function minecraft:killerever/over/runner
execute if score killer.state state matches 2 if score play.killer.player tick matches ..0 run function minecraft:killerever/over/sthwrong

# 倒计时 / 限时
execute if score killer.state state matches 1 if score killer.time tick matches 1.. run function minecraft:killerever/step/wait_start
execute if score killer.state state matches 2 if score killer.time tick matches 1.. run function minecraft:killerever/step/playing

# 金锭刷新已移到 game/gold_tick（按人数动态间隔）

# 老地图：药水兑换用的炼药锅自动回满（仅旧图有这两个兑换点）
execute if score killer.map.now board matches 1 positioned -264 -48 -361 run function minecraft:killerever/special/cauldron_cooldown
execute if score killer.map.now board matches 1 positioned -238 -31 -383 run function minecraft:killerever/special/cauldron_cooldown

# 巨树度假村：卷帘门方块兜底（非运行状态清空）
execute if score killer.map.now board matches 2 run function minecraft:killerever/special/doors_repair

# 雪山村庄：寒冷机制（暖炉 / 雪地加速 / 饮品保温）
execute if score killer.map.now board matches 3 if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] at @s run function minecraft:killerever/special/cold_tick

# 手枪冷却
tag @a[team=play.killer,scores={killer.cd=1}] add killer.cd.ending
scoreboard players remove @a[team=play.killer,scores={killer.cd=1..}] killer.cd 1
# 手持手枪时每秒显示剩余冷却
execute as @a[team=play.killer,gamemode=adventure,scores={killer.cd=1..}] if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run title @s actionbar ["§c手枪冷却中：",{"score":{"name":"@s","objective":"killer.cd"}},"s"]
execute as @a[team=play.killer,gamemode=adventure,scores={killer.cd=1..}] if items entity @s weapon.offhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run title @s actionbar ["§c手枪冷却中：",{"score":{"name":"@s","objective":"killer.cd"}},"s"]
# 冷却结束：手持手枪时提示一次
execute as @a[team=play.killer,gamemode=adventure,tag=killer.cd.ending,scores={killer.cd=0}] if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run title @s actionbar ["§a手枪冷却结束"]
execute as @a[team=play.killer,gamemode=adventure,tag=killer.cd.ending,scores={killer.cd=0}] if items entity @s weapon.offhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run title @s actionbar ["§a手枪冷却结束"]
tag @a remove killer.cd.ending

# 10 金锭自动兑换
execute if score killer.state state matches 2 as @a[team=play.killer,gamemode=adventure] run function minecraft:killerever/game/exchange

# 织布机弹跳（1 号地图 Trial Chambers）
execute if score killer.map.now board matches 1 as @a[team=play.killer,gamemode=!spectator] at @s if block ~ ~-2 ~ loom run effect give @s levitation 1 15 true

# 碑谷：飞行背包（按住潜行时每秒漂浮 II 2 秒并消耗 1 点耐久）
execute if score killer.map.now board matches 4 as @a[team=play.killer,gamemode=adventure] at @s run function minecraft:killerever/special/jetpack_tick
