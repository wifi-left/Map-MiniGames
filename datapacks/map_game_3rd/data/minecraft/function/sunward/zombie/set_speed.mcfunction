##
## 阳光守卫战：按僵尸类型恢复基础速度（执行者 = 僵尸 @s）
##
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute store result score #sunward.d.zspd temp run data get entity @s data.sunward.zspd
execute if score #sunward.d.ztype temp matches 1 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.1 board
execute if score #sunward.d.ztype temp matches 2 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.2 board
execute if score #sunward.d.ztype temp matches 3 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.3 board
execute if score #sunward.d.ztype temp matches 4 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.4 board
execute if score #sunward.d.ztype temp matches 5 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.5 board
execute if score #sunward.d.ztype temp matches 6 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.6 board
execute if score #sunward.d.ztype temp matches 7 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.7 board
execute if score #sunward.d.ztype temp matches 8 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.8 board
execute if score #sunward.d.ztype temp matches 9 run scoreboard players operation #sunward.d.zspd temp = sunward.zcfg.spd.9 board
execute store result entity @s data.sunward.zspd int 1 run scoreboard players get #sunward.d.zspd temp
