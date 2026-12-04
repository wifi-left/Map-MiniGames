##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute as @s at @s store result score @s bw.tmp.ir run clear @s iron_ingot 0
execute as @s at @s store result score @s bw.tmp.gd run clear @s gold_ingot 0
execute as @s at @s store result score @s bw.tmp.em run clear @s emerald 0
execute as @s at @s store result score @s bw.tmp.dm run clear @s diamond 0

tellraw @s[tag=bw.jump] ["§c你已经购买过这个东西了！"]
playsound minecraft:entity.enderman.teleport player @s[tag=bw.jump] ~ ~ ~ 1 0 1
execute if score @s[tag=!bw.jump] bw.tmp.dm matches 8.. run clear @s diamond 8
execute unless score @s[tag=!bw.jump] bw.tmp.dm matches 8.. run tellraw @s ["§c你的资源不够买这个东西！"]
execute unless score @s[tag=!bw.jump] bw.tmp.dm matches 8.. run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score @s[tag=!bw.jump,team=bw.green] bw.tmp.dm matches 8.. run tellraw @a[team=bw.green] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.green] bw.tmp.dm matches 8.. run tag @a[team=bw.green] add bw.jump

execute if score @s[tag=!bw.jump,team=bw.red] bw.tmp.dm matches 8.. run tellraw @a[team=bw.red] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.red] bw.tmp.dm matches 8.. run tag @a[team=bw.red] add bw.jump

execute if score @s[tag=!bw.jump,team=bw.blue] bw.tmp.dm matches 8.. run tellraw @a[team=bw.blue] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.blue] bw.tmp.dm matches 8.. run tag @a[team=bw.blue] add bw.jump

execute if score @s[tag=!bw.jump,team=bw.yellow] bw.tmp.dm matches 8.. run tellraw @a[team=bw.yellow] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.orange] bw.tmp.dm matches 8.. run tellraw @a[team=bw.orange] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.black] bw.tmp.dm matches 8.. run tellraw @a[team=bw.black] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.white] bw.tmp.dm matches 8.. run tellraw @a[team=bw.white] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.pink] bw.tmp.dm matches 8.. run tellraw @a[team=bw.pink] [{"selector":"@s"},"§a购买了§6团队跳跃加成"]
execute if score @s[tag=!bw.jump,team=bw.yellow] bw.tmp.dm matches 8.. run tag @a[team=bw.yellow] add bw.jump
execute if score @s[tag=!bw.jump,team=bw.orange] bw.tmp.dm matches 8.. run tag @a[team=bw.orange] add bw.jump
execute if score @s[tag=!bw.jump,team=bw.black] bw.tmp.dm matches 8.. run tag @a[team=bw.black] add bw.jump
execute if score @s[tag=!bw.jump,team=bw.white] bw.tmp.dm matches 8.. run tag @a[team=bw.white] add bw.jump
execute if score @s[tag=!bw.jump,team=bw.pink] bw.tmp.dm matches 8.. run tag @a[team=bw.pink] add bw.jump

