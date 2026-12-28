##
## 赛车：清理全部本游戏队伍玩家的物品、效果、标签、计分与进度
##
clear @a[team=car.play]
effect clear @a[team=car.play]
item replace entity @a[team=car.play] hotbar.8 with air
tag @a[team=car.play] remove car.finish
tag @a[team=car.play] remove car.ranked
tag @a[team=car.play] remove car.rank.pick
tag @a[team=car.play] remove car.in.finish
tag @a[team=car.play] remove car.riding
tag @a[team=car.play] remove car.attached
tag @a[team=car.play] remove car.picked
tag @a[team=car.play] remove car.band.1
tag @a[team=car.play] remove car.band.2
tag @a[team=car.play] remove car.band.3
tag @a[team=car.play] remove car.band.4
tag @a[team=car.play] remove car.band.5
tag @a[team=car.play] remove car.slow.50
tag @a[team=car.play] remove car.slow.40
scoreboard players reset @a[team=car.play] car.cp
scoreboard players reset @a[team=car.play] car.finish
scoreboard players reset @a[team=car.play] car.rank
scoreboard players reset @a[team=car.play] car.boost
scoreboard players reset @a[team=car.play] car.shield
scoreboard players reset @a[team=car.play] car.slow
scoreboard players reset @a[team=car.play] car.uid
scoreboard players reset @a[team=car.play] car.speed
scoreboard players reset @a[team=car.play] number
advancement revoke @a[team=car.play] only minecraft:car_race/use_return
advancement revoke @a[team=car.play] only minecraft:car_race/use_boost
advancement revoke @a[team=car.play] only minecraft:car_race/use_shield
advancement revoke @a[team=car.play] only minecraft:car_race/use_trap
advancement revoke @a[team=car.play] only minecraft:car_race/use_homing
advancement revoke @a[team=car.play] only minecraft:car_race/use_smoke
