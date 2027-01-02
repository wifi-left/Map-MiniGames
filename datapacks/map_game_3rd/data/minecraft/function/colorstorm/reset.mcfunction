## 色彩风暴：用 fill 将 51×51 白羊毛地板刷回白色（不做 clone 重置）
execute in minecraft:overworld run fill 2 7 -284 52 7 -234 minecraft:white_wool
execute in minecraft:overworld run kill @e[type=item,x=2,y=7,z=-284,dx=50,dy=22,dz=50]
execute in minecraft:overworld run kill @e[type=snowball,tag=colorstorm.snow]
execute in minecraft:overworld run kill @e[tag=colorstorm.shadow]

scoreboard players set colorstorm.area.red state 0
scoreboard players set colorstorm.area.blue state 0
scoreboard players set colorstorm.area.yellow state 0
scoreboard players set colorstorm.area.green state 0
scoreboard players set colorstorm.time board 300
scoreboard players set colorstorm.teams board 0
scoreboard players set colorstorm.display_cd board 0
scoreboard players set colorstorm.active.teams board 0
scoreboard players set colorstorm.player_count board 0
scoreboard players reset @a[team=colorstorm] number
scoreboard players set colorstorm.100 board 100
scoreboard players set colorstorm.2601 board 2601
scoreboard players set colorstorm.1000 board 1000
scoreboard players set colorstorm.10 board 10
scoreboard players set colorstorm.2 board 2
scoreboard players set colorstorm.max board 0
scoreboard players set colorstorm.pct.red board 0
scoreboard players set colorstorm.pct.blue board 0
scoreboard players set colorstorm.pct.yellow board 0
scoreboard players set colorstorm.pct.green board 0
scoreboard players set colorstorm.win.count board 0
scoreboard players set colorstorm.win.red board 0
scoreboard players set colorstorm.win.blue board 0
scoreboard players set colorstorm.win.yellow board 0
scoreboard players set colorstorm.win.green board 0

function minecraft:colorstorm/resetover
