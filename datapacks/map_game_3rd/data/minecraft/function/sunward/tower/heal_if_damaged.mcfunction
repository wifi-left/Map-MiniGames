##
## 阳光守卫战：若该装置受损则调用修复（执行者 = 装置 marker @s；治疗量 #sunward.dmg temp）
##
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
execute if score #sunward.d.hp temp < #sunward.d.maxhp temp run function minecraft:sunward/tower/heal_device
