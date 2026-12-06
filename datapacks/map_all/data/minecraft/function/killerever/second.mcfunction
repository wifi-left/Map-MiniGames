##
## 密室杀手：每秒逻辑
##
spawnpoint @a[team=play.killer] -232 -60 -308

# 持续无敌：每秒刷新 5 秒抗性提升 25（只防伤害，不防飞刀/枪的逻辑淘汰）
effect give @a[team=play.killer,gamemode=adventure] minecraft:resistance 5 25 true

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

# 金锭生成（每 4 秒）
scoreboard players add killer.2second tick 1
execute if score killer.2second tick matches 4 run function minecraft:killerever/2second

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
