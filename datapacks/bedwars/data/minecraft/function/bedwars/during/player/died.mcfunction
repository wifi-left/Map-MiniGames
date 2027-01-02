##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tag @s remove bw.was_killed
tag @s remove bw.died_because_out_of_world
tp @s -302 118 1710
gamemode spectator @s
clear @s
tag @s remove bw.triggeredtrap
# 追踪指南针：死亡时清掉未完成的队伍选择，避免复活后误发指南针
scoreboard players reset @s bw.track.pick

execute if score @s bw.pickaxe matches 2.. run scoreboard players remove @s bw.pickaxe 1
execute if score @s bw.axe matches 2.. run scoreboard players remove @s bw.axe 1


# 床还活着 => 可以重生（按 bd.<队> 状态判断，不依赖地图里的床方块类型）
execute if score bd.red state matches 1.. as @s[team=bw.red] run tag @s add bw.fhing
execute if score bd.blue state matches 1.. as @s[team=bw.blue] run tag @s add bw.fhing
execute if score bd.yellow state matches 1.. as @s[team=bw.yellow] run tag @s add bw.fhing
execute if score bd.green state matches 1.. as @s[team=bw.green] run tag @s add bw.fhing
execute if score bd.orange state matches 1.. as @s[team=bw.orange] run tag @s add bw.fhing
execute if score bd.black state matches 1.. as @s[team=bw.black] run tag @s add bw.fhing
execute if score bd.white state matches 1.. as @s[team=bw.white] run tag @s add bw.fhing
execute if score bd.pink state matches 1.. as @s[team=bw.pink] run tag @s add bw.fhing
# 永久床模式（mode 7）：床打不掉，淘汰只能靠「重生次数用尽」
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.red] if score bw.lives.red board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.blue] if score bw.lives.blue board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.yellow] if score bw.lives.yellow board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.orange] if score bw.lives.orange board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.black] if score bw.lives.black board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.white] if score bw.lives.white board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.pink] if score bw.lives.pink board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.green] if score bw.lives.green board matches ..0 run tag @s remove bw.fhing
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.red] run scoreboard players remove bw.lives.red board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.blue] run scoreboard players remove bw.lives.blue board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.yellow] run scoreboard players remove bw.lives.yellow board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.orange] run scoreboard players remove bw.lives.orange board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.black] run scoreboard players remove bw.lives.black board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.white] run scoreboard players remove bw.lives.white board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.pink] run scoreboard players remove bw.lives.pink board 1
execute if score bw.mode state matches 7 as @s[tag=bw.fhing,team=bw.green] run scoreboard players remove bw.lives.green board 1

execute if score bw.mode state matches 3 as @s[tag=bw.fhing] at @s run function minecraft:bedwars/special/xp_died

scoreboard players set @s[tag=bw.fhing] player.board 6

# 快速重生（团队升级）：按队伍等级缩短等待（I = 4 秒 / II = 2 秒）
execute as @s[tag=bw.fhing,team=bw.red] if score bw.respawn.red board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.red] if score bw.respawn.red board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.blue] if score bw.respawn.blue board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.blue] if score bw.respawn.blue board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.yellow] if score bw.respawn.yellow board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.orange] if score bw.respawn.orange board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.black] if score bw.respawn.black board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.white] if score bw.respawn.white board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.pink] if score bw.respawn.pink board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.yellow] if score bw.respawn.yellow board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.orange] if score bw.respawn.orange board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.black] if score bw.respawn.black board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.white] if score bw.respawn.white board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.pink] if score bw.respawn.pink board matches 2 run scoreboard players set @s player.board 2
execute as @s[tag=bw.fhing,team=bw.green] if score bw.respawn.green board matches 1 run scoreboard players set @s player.board 4
execute as @s[tag=bw.fhing,team=bw.green] if score bw.respawn.green board matches 2 run scoreboard players set @s player.board 2

tag @s[tag=bw.fhing] add bw.play

execute if score #bw.rejoin.success temp matches 1 as @s[tag=!bw.fhing,tag=bw.play] run tellraw @a[tag=bw.player] [{"selector":"@s"},"\u00a77 死了。§b§l最终击杀！"]
execute as @s[tag=!bw.fhing] at @s run tag @s remove bw.play
# execute as @s[tag=!bw.play] run tellraw @a[tag=bw.player] ["§b§l最终击杀！"]
execute as @s[tag=!bw.fhing] at @s run tellraw @s ["§c你已被淘汰！"]
execute as @s[tag=!bw.fhing] at @s run function minecraft:bedwars/during/player/out
execute as @s[tag=!bw.play] run function minecraft:bedwars/during/updateinfo/update
