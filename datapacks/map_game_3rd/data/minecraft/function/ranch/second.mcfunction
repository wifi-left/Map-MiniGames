##
## 兽圈争霸：每秒逻辑（由 map_main/second 在 ranch.state 1.. 时调用）
##
execute unless score ranch.state state matches 1..100 run return 0

# 玩家每秒获得抗性提升 25（玩家互击与普通伤害不掉血；阶段二安全观战）
effect give @a[team=ranch] minecraft:resistance 2 25 true
effect give @a[team=ranch.red] minecraft:resistance 2 25 true
effect give @a[team=ranch.blue] minecraft:resistance 2 25 true

# 阶段一怪物每秒刷新抗性提升 25（免死但保留击退）
execute if score ranch.state state matches 2..3 run effect give @e[tag=ranch.mob] minecraft:resistance 2 25 true

# 先处理阶段二/阶段一，最后处理准备阶段，避免同一秒连续扣时
execute if score ranch.state state matches 4 as @a[team=ranch.red] unless items entity @s armor.chest minecraft:leather_chestplate[custom_data~{ranch_peace:1}] run function minecraft:ranch/items/give_peace_armor
execute if score ranch.state state matches 4 as @a[team=ranch.blue] unless items entity @s armor.chest minecraft:leather_chestplate[custom_data~{ranch_peace:1}] run function minecraft:ranch/items/give_peace_armor
execute if score ranch.state state matches 4 run function minecraft:ranch/second_phase2
execute if score ranch.state state matches 3 run function minecraft:ranch/second_phase1
# 准备阶段全员离场（如被跳局移至 play.total）：直接结算
execute if score ranch.state state matches 2 unless entity @a[team=ranch.red] unless entity @a[team=ranch.blue] run return run function minecraft:ranch/over/force
execute if score ranch.state state matches 2 run function minecraft:ranch/second_prep
execute if score ranch.state state matches 1 run title @a[team=ranch] actionbar {"text":"场地加载中……","color":"gray"}
execute if score ranch.state state matches 100 run title @a[team=ranch.red] actionbar {"text":"结算展示中……","color":"gray"}
execute if score ranch.state state matches 100 run title @a[team=ranch.blue] actionbar {"text":"结算展示中……","color":"gray"}
