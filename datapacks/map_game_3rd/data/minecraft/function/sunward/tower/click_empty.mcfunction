##
## 阳光守卫战：点击空塔位（执行者 = 塔位锚点 @s）
## 防守方手持装置选择物品右键 → 读取装置类型并进入放置
##
execute unless entity @a[team=sunward,tag=sunward.clicker,tag=sunward.def] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c只有防守方可以放置装置。"]
scoreboard players set #sunward.place.type temp 0
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:1}] run scoreboard players set #sunward.place.type temp 1
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:2}] run scoreboard players set #sunward.place.type temp 2
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:3}] run scoreboard players set #sunward.place.type temp 3
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:4}] run scoreboard players set #sunward.place.type temp 4
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:5}] run scoreboard players set #sunward.place.type temp 5
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:6}] run scoreboard players set #sunward.place.type temp 6
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:7}] run scoreboard players set #sunward.place.type temp 7
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:8}] run scoreboard players set #sunward.place.type temp 8
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:9}] run scoreboard players set #sunward.place.type temp 9
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:10}] run scoreboard players set #sunward.place.type temp 10
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:11}] run scoreboard players set #sunward.place.type temp 11
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:12}] run scoreboard players set #sunward.place.type temp 12
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:13}] run scoreboard players set #sunward.place.type temp 13
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:14}] run scoreboard players set #sunward.place.type temp 14
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:15}] run scoreboard players set #sunward.place.type temp 15
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:16}] run scoreboard players set #sunward.place.type temp 16
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:17}] run scoreboard players set #sunward.place.type temp 17
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:18}] run scoreboard players set #sunward.place.type temp 18
execute unless score #sunward.place.type temp matches 1..18 run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c请手持装置选择物品再右键空塔位。"]
function minecraft:sunward/tower/place
