##
## 抢尾巴：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:tail_tag/try_reset
function minecraft:tail_tag/setup
function minecraft:tail_tag/cleanup/world
function minecraft:tail_tag/reset_board

# 清理本游戏队伍残留临时状态（保留 start 打上的 tail_tag.play）
tag @a[team=tail_tag] remove tail_tag.has
tag @a[team=tail_tag] remove tail_tag.prot
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose
tag @a[team=tail_tag] remove tail_tag.tmp.atk
tag @a[team=tail_tag] remove tail_tag.rank.cur
tag @a[team=tail_tag] remove tail_tag.disp.done
tag @a[team=tail_tag] remove tail_tag.disp.pick
tag @a remove tail_tag.win
tag @a remove tail_tag.tobecalc
scoreboard players reset @a[team=tail_tag] number
scoreboard players reset @a[team=tail_tag] state
scoreboard players reset @a[team=tail_tag] board
advancement revoke @a only tail_tag/hit_atk
advancement revoke @a only tail_tag/hit_vic

# 统计参与本场的玩家并初始化；无人则中止
scoreboard players set tail_tag.pcount board 0
execute as @a[tag=tail_tag.play] run function minecraft:tail_tag/reset/prepare_player
execute if score tail_tag.pcount board matches ..0 run return run function minecraft:tail_tag/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=tail_tag,tag=!tail_tag.play] 27 28 -314 0 90

# 初始化共享状态
scoreboard players set tail_tag.time board 0
scoreboard players operation tail_tag.phase board = tail_tag.cfg.prep_seconds board
scoreboard players set tail_tag.state state 2

title @a[team=tail_tag] title {"bold":true,"color":"aqua","text":"抢尾巴"}
title @a[team=tail_tag] subtitle [{"score":{"name":"tail_tag.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[tag=tail_tag.play] ["\n ",{"bold":true,"color":"aqua","text":"抢尾巴"},"§6：左键攻击持尾玩家即可抢走尾巴，被抢者获得 2 秒保护；持尾每秒 +1 分，限时结束时按持有时间排名！\n"]
