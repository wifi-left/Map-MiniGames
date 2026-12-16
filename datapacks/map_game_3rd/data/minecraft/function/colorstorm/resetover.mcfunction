title @a[team=colorstorm] title {bold:true,color:"aqua",text:"色彩风暴"}
title @a[team=colorstorm] subtitle {text:"游戏即将开始！"}

tellraw @a[team=colorstorm] ["\n ",{bold:true,color:"aqua",text:"色彩风暴"},"\u00a76：用雪球把地板染成你的颜色！5 分钟后染色面积最大的队伍获胜！\n"]
gamemode adventure @a[gamemode=spectator,team=colorstorm,tag=!GLOBAL.SPEC]

execute in minecraft:overworld run tp @a[gamemode=spectator,team=colorstorm] 27 32 -259 -90 0

scoreboard players set colorstorm.player_count board 0
execute as @a[team=colorstorm,gamemode=adventure] run scoreboard players add colorstorm.player_count board 1
tag @a[team=colorstorm,gamemode=adventure] remove colorstorm.red
tag @a[team=colorstorm,gamemode=adventure] remove colorstorm.blue
tag @a[team=colorstorm,gamemode=adventure] remove colorstorm.yellow
tag @a[team=colorstorm,gamemode=adventure] remove colorstorm.green

## 2人2队、3人3队、4人及以上4队（尽量均匀，全部玩家可玩）
execute if score colorstorm.player_count board matches 4.. run function utils:team/distribute_cmd {players:"@a[team=colorstorm,gamemode=adventure]",cmds:["function colorstorm/team/red","function colorstorm/team/blue","function colorstorm/team/yellow","function colorstorm/team/green"]}
execute if score colorstorm.player_count board matches 4.. run scoreboard players set colorstorm.teams board 4
execute if score colorstorm.player_count board matches 3 run function utils:team/distribute_cmd {players:"@a[team=colorstorm,gamemode=adventure]",cmds:["function colorstorm/team/red","function colorstorm/team/blue","function colorstorm/team/yellow"]}
execute if score colorstorm.player_count board matches 3 run scoreboard players set colorstorm.teams board 3
execute if score colorstorm.player_count board matches 2 run function utils:team/distribute_cmd {players:"@a[team=colorstorm,gamemode=adventure]",cmds:["function colorstorm/team/red","function colorstorm/team/blue"]}
execute if score colorstorm.player_count board matches 2 run scoreboard players set colorstorm.teams board 2
execute if score colorstorm.player_count board matches ..1 run tag @a[team=colorstorm,gamemode=adventure] add colorstorm.red
execute if score colorstorm.player_count board matches ..1 run scoreboard players set colorstorm.teams board 1

execute in minecraft:overworld run tp @a[gamemode=adventure,team=colorstorm] 27 8 -259
execute in minecraft:overworld as @a[gamemode=adventure,team=colorstorm] run spreadplayers 27 -259 0 18 under 18 false @s
execute in minecraft:overworld run spawnpoint @a[gamemode=adventure,team=colorstorm] 27 8 -259

execute as @a[gamemode=adventure,team=colorstorm] run clear @s
execute as @a[gamemode=adventure,team=colorstorm] run function player:full_health

team modify colorstorm friendlyFire false
scoreboard players set colorstorm.state state 2
scoreboard players set colorstorm.time board 120
scoreboard players set colorstorm.display_cd board 0
function minecraft:colorstorm/display
