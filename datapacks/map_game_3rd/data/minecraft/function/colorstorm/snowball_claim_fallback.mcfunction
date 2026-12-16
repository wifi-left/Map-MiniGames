## 执行者 = 离雪球最近的本局玩家，位置 = 雪球位置；按玩家颜色给雪球上色
execute if entity @s[tag=colorstorm.red] run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.red
execute if entity @s[tag=colorstorm.blue] run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.blue
execute if entity @s[tag=colorstorm.yellow] run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.yellow
execute if entity @s[tag=colorstorm.green] run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.green
