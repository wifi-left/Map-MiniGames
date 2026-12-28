##
## 阳光守卫战：刷新僵尸头顶血量显示（执行者 = 僵尸 @s）
##
execute store result storage sunward:tmp zombie_name.hp int 1 run data get entity @s data.sunward.hp
execute store result storage sunward:tmp zombie_name.maxhp int 1 run data get entity @s data.sunward.maxhp
function minecraft:sunward/macro/zombie_name with storage sunward:tmp zombie_name
