##
## 赛车：道具点每 tick 状态（执行者=道具展示点 @s）
## 冷却 15 秒（300 tick）后恢复显示；按赛车位置拾取，hotbar 满不拾取且道具点保留
##
execute if score @s car.pt matches 1 run data modify entity @s transformation.scale set value [0.55f,0.55f,0.55f]
execute if score @s car.pt matches 1.. run scoreboard players remove @s car.pt 1
execute if score @s car.pt matches 1.. run return 0
scoreboard players set car.tmp.ptband temp 0
execute if entity @s[tag=car.band.1] run scoreboard players set car.tmp.ptband temp 1
execute if entity @s[tag=car.band.2] run scoreboard players set car.tmp.ptband temp 2
execute if entity @s[tag=car.band.3] run scoreboard players set car.tmp.ptband temp 3
execute if entity @s[tag=car.band.4] run scoreboard players set car.tmp.ptband temp 4
execute if entity @s[tag=car.band.5] run scoreboard players set car.tmp.ptband temp 5
execute at @s as @a[team=car.play,gamemode=adventure,tag=!car.picked,distance=..2.0,sort=nearest,limit=1] if function minecraft:car_race/points/can_pick run function minecraft:car_race/points/pickup
