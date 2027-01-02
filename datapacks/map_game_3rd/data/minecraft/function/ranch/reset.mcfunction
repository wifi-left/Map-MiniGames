##
## 兽圈争霸：重置本局状态、实体与玩家（静态场地，不做方块快照）
##
schedule clear minecraft:ranch/try_reset
## 每局开局兜底刷新一次共享配置（防止 reload 未执行到 setup）
function minecraft:ranch/setup

## 清理残留怪物、怪物队伍归属、掉落物与投射物
function minecraft:ranch/cleanup/all_entities

## 清理玩家残留标签与计分（上场参与者仍为 team=ranch 冒险模式玩家）
tag @a[team=ranch] remove ranch.dead
tag @a[team=ranch] remove ranch.protect
scoreboard players reset @a[team=ranch] ranch.t
advancement revoke @a[team=ranch] only ranch/player_hurt_by_mob_heavy
advancement revoke @a[team=ranch] only ranch/player_hurt_by_mob_light
clear @a[team=ranch] *[custom_data~{ranch_weapon:1}]
clear @a[team=ranch] *[custom_data~{ranch_peace:1}]
clear @a[team=ranch] *[custom_data~{ranch_stealth:1}]

## 运行时共享计分板重置
scoreboard players set ranch.time board 0
scoreboard players set ranch.phase board 0
scoreboard players set ranch.captured.red board 0
scoreboard players set ranch.captured.blue board 0
scoreboard players set ranch.alive.red board 0
scoreboard players set ranch.alive.blue board 0
scoreboard players set ranch.spawn.t board 0
scoreboard players set ranch.provoke.t board 0
scoreboard players set ranch.player_count board 0
scoreboard players set ranch.win.red board 0
scoreboard players set ranch.win.blue board 0
scoreboard players set ranch.win.draw board 0

## 队伍属性（不创建/删除队伍）
team modify ranch friendlyFire false
team modify ranch collisionRule never
team modify ranch.red friendlyFire false
team modify ranch.red collisionRule never
team modify ranch.blue friendlyFire false
team modify ranch.blue collisionRule never

function minecraft:ranch/resetover
