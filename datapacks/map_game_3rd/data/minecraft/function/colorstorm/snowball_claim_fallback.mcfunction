## 执行者 = 离雪球最近的本局玩家，位置 = 雪球位置；按玩家颜色给雪球上色
execute if score @s number matches 0 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.red
execute if score @s number matches 1 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.blue
execute if score @s number matches 2 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.yellow
execute if score @s number matches 3 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.green
