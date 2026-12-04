##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute as @s[team=bw.blue,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add blue
execute as @s[team=bw.yellow,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add yellow
execute as @s[team=bw.orange,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add orange
execute as @s[team=bw.black,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add black
execute as @s[team=bw.white,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add white
execute as @s[team=bw.pink,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add pink
execute as @s[team=bw.red,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add red
execute as @s[team=bw.green,tag=bw.play] run tag @e[distance=0..3,type=egg,sort=nearest,limit=1] add green
execute as @e[distance=0..3,type=egg,sort=nearest,limit=1] run function minecraft:bedwars/item/egg_des