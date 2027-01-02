##
## 节奏回响：放置玩家、建立档案并按配置（rhythm.cfg.prepare）开始准备倒计时
##
# 统计上场玩家（参与者为队伍中冒险模式玩家）
scoreboard players set rhythm.pcount board 0
execute as @a[team=rhythm,gamemode=adventure] run scoreboard players add rhythm.pcount board 1
execute if score rhythm.pcount board matches ..0 run return run function minecraft:rhythm/abort

# 上场玩家保持冒险模式，清物品/效果、满血，并传送到游戏位置
execute as @a[team=rhythm,gamemode=adventure] run function player:clear_effect_and_item
execute as @a[team=rhythm,gamemode=adventure] run function player:full_health
execute in minecraft:overworld run tp @a[team=rhythm,gamemode=adventure] -452 -60 340 0 0
execute in minecraft:overworld run spawnpoint @a[team=rhythm,gamemode=adventure] -452 -60 340 0 0
execute in minecraft:overworld run tp @a[team=rhythm,gamemode=spectator] -452 -60 340 0 0

# 初始化玩家标签与计分
tag @a[team=rhythm,gamemode=adventure] add rhythm.alive
tag @a[team=rhythm,gamemode=adventure] remove rhythm.out
tag @a[team=rhythm,gamemode=adventure] remove rhythm.failed
tag @a[team=rhythm,gamemode=adventure] remove rhythm.finished
tag @a[team=rhythm,gamemode=adventure] remove rhythm.passed
tag @a[team=rhythm,gamemode=adventure] remove rhythm.ranked
tag @a[team=rhythm,gamemode=adventure] remove rhythm.rank.new
scoreboard players set @a[team=rhythm,gamemode=adventure] rhythm.reached 1
scoreboard players set @a[team=rhythm,gamemode=adventure] rhythm.progress 0
scoreboard players set @a[team=rhythm,gamemode=adventure] rhythm.finish 0
scoreboard players set @a[team=rhythm,gamemode=adventure] rhythm.rank 0
scoreboard players reset @a[team=rhythm,gamemode=adventure] rhythm.expect
scoreboard players reset @a[team=rhythm,gamemode=adventure] rhythm.idx

# 建立玩家档案（下标 0..人数-1；assign_idx 写入档案后会抓取玩家名写入 name 字段）
data modify storage rhythm:state players set value []
scoreboard players set rhythm.alloc board 0
function minecraft:rhythm/state/expand_players
function minecraft:rhythm/state/assign_all

# 初始化序列状态与准备倒计时
data modify storage rhythm:state seq set value []
scoreboard players set rhythm.round_no board 0
scoreboard players set rhythm.len board 0
scoreboard players set rhythm.playidx board 0
scoreboard players set rhythm.next board 0
scoreboard players set rhythm.state state 2
scoreboard players operation rhythm.phase board = rhythm.cfg.prepare board

# 将准备倒计时换算为秒（向上取整）用于动态提示
scoreboard players operation rhythm.hud.sec board = rhythm.cfg.prepare board
scoreboard players add rhythm.hud.sec board 19
scoreboard players set rhythm.tmp.20 temp 20
scoreboard players operation rhythm.hud.sec board /= rhythm.tmp.20 temp

title @a[team=rhythm] clear
title @a[team=rhythm] title {bold:true,color:"gold",text:"节奏回响"}
title @a[team=rhythm] subtitle [{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"yellow"},{"text":" 秒后开始游戏！","color":"yellow"}]
execute as @a[team=rhythm,gamemode=adventure] run tellraw @s ["§e全体就位！",{"score":{"name":"rhythm.hud.sec","objective":"board"}},"§e 秒后开始第 1 轮，请记住随后播放的回响序列。"]
execute as @a[team=rhythm,gamemode=adventure] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
