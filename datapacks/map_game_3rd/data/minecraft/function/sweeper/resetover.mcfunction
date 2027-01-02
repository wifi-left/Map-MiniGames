
##
## 方块扫雷：建立玩家档案、生成首回合雷区并开始 5 秒准备倒计时
##
scoreboard players set sweeper.pcount board 0
execute as @a[team=sweeper,gamemode=adventure] run scoreboard players add sweeper.pcount board 1
execute if score sweeper.pcount board matches ..0 run return run function minecraft:sweeper/abort

# 全员传送到观战位置；参与者先以冒险模式完成初始化与建档，随后统一转旁观观看准备
execute in minecraft:overworld run tp @a[team=sweeper] -452 -61 275 0 0
execute as @a[team=sweeper,gamemode=adventure] run function player:clear_effect_and_item
# 发放说明书
execute as @a[team=sweeper,gamemode=adventure] run function minecraft:sweeper/guide/give
execute as @a[team=sweeper,gamemode=adventure] run function player:full_health

# 建立玩家档案（每个参与者一个 marker，保存名字/累计分/总用时/剩余回合数/轮转顺序；同时给玩家写入 sweeper.idx 作为参与者标记）
scoreboard players set sweeper.alloc board 0
execute in minecraft:overworld as @a[team=sweeper,gamemode=adventure] run function minecraft:sweeper/state/create_marker
# 全员就位（旁观模式观看准备）
execute in minecraft:overworld run gamemode spectator @a[team=sweeper]
execute in minecraft:overworld run function minecraft:sweeper/turn/assign_order

# 生成首回合雷区与准备倒计时
function minecraft:sweeper/gen/round
scoreboard players set sweeper.state state 2
scoreboard players operation sweeper.phase board = sweeper.cfg.prep_ticks board

title @a[team=sweeper] clear
title @a[team=sweeper] title {bold:true,color:"gold",text:"方块扫雷"}
title @a[team=sweeper] subtitle [{"text":"5 秒后开始！","color":"yellow"}]
tellraw @a[team=sweeper] ["\n \u00a76\u00a7l方块扫雷 \u00a77| \u00a7e揭开全部安全格，小心地雷！\n \u00a77当前档位：\u00a7e",{"score":{"name":"sweeper.size","objective":"board"}},"×",{"score":{"name":"sweeper.size","objective":"board"}}," \u00a77雷数 \u00a7c",{"score":{"name":"sweeper.mines","objective":"board"}}," \u00a77限时 \u00a7b",{"score":{"name":"sweeper.limit","objective":"board"}}," 秒 \u00a77| 每人 \u00a7e",{"score":{"name":"sweeper.rounds","objective":"board"}}," 回合\n"]
execute as @a[team=sweeper,scores={sweeper.idx=0..}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
